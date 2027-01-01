# =========================================================================
#
#  File Name:         enum.mk
#  Design Unit Name:  enum.mk
#  Revision:          OSVVM MODELS STANDARD VERSION
#
#  Maintainer:        Simon Southwell email:  simon.southwell@gmail.com
#  Contributor(s):
#     Simon Southwell      simon.southwell@gmail.com
#
#
#  Description:
#      Make file for auto-generating MIT transaction operation
#      C enumerated types from VHDL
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

AWKSCRIPT          = Scripts/enum.awk

ABENUMFILE         = code/addr_bus_enum.h
STREAMENUMFILE     = code/stream_enum.h
STREAMCENUMFILE    = code/stream_enum_c.h

VHDLENUMDIR        = ../Common/src
VHDLENUMABPKG      = $(VHDLENUMDIR)/AddressBusTransactionPkg.vhd
VHDLENUMSTPKG      = $(VHDLENUMDIR)/StreamTransactionPkg.vhd

ABVTYPENAME        = UnresolvedAddressBusOperationType
ABCTYPENAME        = addr_bus_trans_op
ABCUSTENTRY        = "SET_TEST_NAME = 1024"

STVTYPENAME        = StreamUnresolvedOperationType
STCTYPENAME        = stream_operation

#------------------------------------------------------
# BUILD RULES
#------------------------------------------------------

.PHONY: all clean

all : $(ABENUMFILE) $(STREAMENUMFILE) $(STREAMCENUMFILE)

$(ABENUMFILE) : $(VHDLENUMABPKG)
	@awk -f $(AWKSCRIPT)                            \
         -v vname=$(ABVTYPENAME)                    \
         -v cname=$(ABCTYPENAME)                    \
         -v custentry=$(ABCUSTENTRY)                \
         $< > $@
	@touch -d "1 minute ago" $@

$(STREAMENUMFILE) : $(VHDLENUMSTPKG)
	@awk -f $(AWKSCRIPT)                            \
         -v vname=$(STVTYPENAME)                    \
         -v cname=$(STCTYPENAME)                    \
         $< > $@
	@touch -d "1 minute ago" $@

$(STREAMCENUMFILE) : $(VHDLENUMSTPKG)
	@awk -f $(AWKSCRIPT)                            \
         -v vname=$(STVTYPENAME)                    \
         -v cname=$(STCTYPENAME)                    \
         -v prefix=STRM_                            \
         $< > $@
	@touch -d "1 minute ago" $@
 
clean:
	@rm -f $(ABENUMFILE) $(STREAMENUMFILE) $(STREAMCENUMFILE)