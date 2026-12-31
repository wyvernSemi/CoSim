#  File Name:               tests.pro
#  Revision:                OSVVM MODELS STANDARD VERSION
#
#  Maintainer:              Simon Southwell      simon.southwell@gmail.com
#  Contributor(s):
#     Simon Southwell       simon.southwell@gmail.com
#
#
#  Description:
#        Script to run Axi4 Lite CoSim tests
#
#  Revision History:
#    Date      Version    Description
#    12/2026   ????.??   Initial version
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

SetSaveWaves true

MkVproc    $::osvvm::OsvvmCoSimDirectory/tests/sysrdl/app
TestName   CoSim_Rdl
simulate   TbAb_CoSim_Rdl [CoSim]

