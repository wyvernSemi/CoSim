# =========================================================================
#
#  File Name:         enum.awk
#  Design Unit Name:  enum.awk
#  Revision:          OSVVM MODELS STANDARD VERSION
#
#  Maintainer:        Simon Southwell email:  simon.southwell@gmail.com
#  Contributor(s):
#     Simon Southwell      simon.southwell@gmail.com
#
#
#  Description:
#      AWK script for extracting C enum definitions from VHDL
#      equivalents
#
#  Revision History:
#    Date      Version    Description
#    12/2026   2026.12    Initial revision
#
#
#  This file is part of OSVVM.
#
#  Copyright (c) 2026 by [OSVVM Authors](../AUTHORS.md)
#
#  Licensed under the Apache License, Version 2.0 (the "License");
#  you may not use this file except in compliance with the License.
#  You may obtain a copy of the License at
#
#      https://www.apache.org/licenses/LICENSE-2.0
#
#  Unless required by applicable law or agreed to in writing, software
#  distributed under the License is distributed on an "AS IS" BASIS,
#  WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
#  See the License for the specific language governing permissions and
#  limitations under the License.
#
# =========================================================================

#
# vname, cname and prefix are variables to be defined on the command line
# (default ""). 
#
#   vname     : VHDL enumerated type to be extracted
#   cname     : C/C++ enumerated type name (without _t or _e suffix)
#   prefix    : Prefix to be added to C/C++ enumerated type entries
#   custentry : Custom entry to be appended to C/C++ enumerated type
#
# e.g awk -f enum.awk \
#         -v vname=StreamUnresolvedOperationType \
#         -v cname=stream_operation \
#         -v prefix="STRM_" \
#         -v custentry="SET_TEST_NAME = 1024" \
#          StreamTransactionPkg.vhd
#

#
# Output a C enumerated type header and define a
# match expression
#
BEGIN{
  print "typedef enum " cname "_e"
  print "{"
  regexp=".*type.*" vname ".*is.*"
}

#
# At start of enumerated type definition set flag and skip matched line
#
$0 ~ regexp{
  flag=1;
  next
}

#
# At end of enum definition, clear the flag
#
/).*;/{
  flag=0
}

#
# Match any line starting with spaces and/or tabs and then an upper case letter
#
/^[ |\t]*[A-Z].*/{

  # If flag set, print first argument with indent
  if (flag==1) {
    print "    " prefix $1
    if ($2 ~ /[ /t]*[A-Z].*/)
      print "    " prefix $2
  }
}

#
# At the end, close off enumerated type definition
#
END {
  if (custentry!="")
    print ",\n    // Custom co-sim entries\n    " custentry
  print "} " cname "_t;"
}
