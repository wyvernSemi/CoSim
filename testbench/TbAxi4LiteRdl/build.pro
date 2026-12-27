#  File Name:         TbAxi4Lite.pro
#  Revision:          OSVVM MODELS STANDARD VERSION
#
#  Maintainer:        Simon Southwell  email:  simon.southwell@gmail.com
#  Contributor(s):
#     Jim Lewis      simon.southwell@gmail.com
#
#
#  Description:
#        Script to analyze Axi4LiteRd testbench  
#
#
#  Revision History:
#    Date      Version    Description
#    12/2026   ????.??    Compile Script for OSVVM
#
#
#  This file is part of OSVVM.
#  
#  Copyright (c) 2026 by [OSVVM Authors](../../AUTHORS.md) 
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
library    osvvm_sysrdl

set testdir $::osvvm::OsvvmCoSimDirectory/tests/sysrdl

# Construct auto-generated code
exec make --no-print-directory -C $testdir

# Analyze PeakRDL code
analyze    $testdir/axi4lite_intf_pkg/axi4lite_intf_pkg.vhd
analyze    $testdir/vhdl/reg_utils.vhd
analyze    $testdir/vhdl/cyclonev_periphs_pkg.vhd
analyze    $testdir/vhdl/cyclonev_periphs.vhd

# Analyse DUT stub code, containng the register block
analyze    dut_stub.vhd

# Analyze the test bench 
library    osvvm_CoSim_TbAxi4LiteRdl

analyze    TestCtrl_e.vhd
analyze    TbAxi4LiteRdl.vhd

analyze    ../TestCases/TbAb_CoSim_Rdl.vhd
