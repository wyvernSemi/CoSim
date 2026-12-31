# =========================================================================
#
#  File Name:         makefile
#  Design Unit Name:  makefile
#  Revision:          OSVVM MODELS STANDARD VERSION
#
#  Maintainer:        Simon Southwell email:  simon.southwell@gmail.com
#  Contributor(s):
#     Simon Southwell      simon.southwell@gmail.com
#
#
#  Description:
#      Make file for compiling example SystemRDL memory map for OSVVM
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

ROOTNAME        = memmap

# SystemRDL file
SYSRDL          = $(ROOTNAME).rdl
CFGFILE         = $(ROOTNAME).toml

# Top level address maps
MEMMAP          = osvvm
REGTOP          = periphs

# HTML documentation
HTMLDIR         = doc
HTMLTOP         = $(HTMLDIR)/index.html
    
# C header  
CHDR            = $(MEMMAP).h
BITFIELDORDER   = ltoh

# VHDL
VHDLDIR         = vhdl
VHDL            = $(VHDLDIR)/$(REGTOP).vhd
VHDLIF          = axi4-lite

# HAL register access code
HALCOSIM        = hal_osvvm.h
HALTARGET       = hal_riscv.h
HALSCRIPT       = ../../Scripts/sysrdl_osvvm.py

# Co-simulation
COSIMNODE       = 0
COSIMDELAY      = 10
COSIMCLKPS      = 10000


#------------------------------------------------------
# BUILD RULES
#------------------------------------------------------

all: $(HTMLTOP) $(CHDR) $(VHDL) $(HALCOSIM) $(HALTARGET)

$(HTMLTOP) : $(SYSRDL)
	@peakrdl html $< -o $(HTMLDIR) --top $(MEMMAP)

$(CHDR) : $(SYSRDL)
	@peakrdl c-header $< -b $(BITFIELDORDER) --type-style hier --top $(MEMMAP) -o $@

$(VHDL) : $(SYSRDL)
	@peakrdl regblock-vhdl --peakrdl-cfg $(CFGFILE) --cpuif $(VHDLIF) --copy-utils-pkg $< -o $(VHDLDIR) --top $(REGTOP)

$(HALCOSIM) : $(SYSRDL) $(HALSCRIPT)
	@python3 $(HALSCRIPT) -r $< -o $@ -c -n $(COSIMNODE) -d $(COSIMDELAY) -C $(COSIMCLKPS)

$(HALTARGET) : $(SYSRDL) $(HALSCRIPT)
	@python3 $(HALSCRIPT) -r $< -o $@ -P $(CHDR)

clean:
	@rm -rf $(HTMLDIR) $(VHDLDIR) $(CHDR) $(HALCOSIM) $(HALTARGET)


