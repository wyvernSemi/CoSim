// ------------------------------------------------------------------------------
//
//  File Name:           hal.h
//  Design Unit Name:    Co-simulation HAL header
//  Revision:            OSVVM MODELS STANDARD VERSION
//
//  Maintainer:          Simon Southwell      email:  simon.southwell@gmail.com
//  Contributor(s):
//     Simon Southwell   simon.southwell@gmail.com
//
//  Description:
//      Co-simulation HAL header
//
//  Developed by:
//        Simon Southwell
//
//  Revision History:
//    Date      Version    Description
//    12/2026   ????.??    Initial revision
//
//  This file is part of OSVVM.
//
//  Copyright (c) 2026 by [OSVVM Authors](../../AUTHORS.md)
//
//  Licensed under the Apache License, Version 2.0 (the "License");
//  you may not use this file except in compliance with the License.
//  You may obtain a copy of the License at
//
//      https://www.apache.org/licenses/LICENSE-2.0
//
//  Unless required by applicable law or agreed to in writing, software
//  distributed under the License is distributed on an "AS IS" BASIS,
//  WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
//  See the License for the specific language governing permissions and
//  limitations under the License.
//
// ------------------------------------------------------------------------------

// Select HAL header based on OSVVM defined or not
// and define and 'finish' operation

#ifdef OSVVM

# include "hal_osvvm.h"
# define FINISH(_err) VTick(10, 1, _err, SOC_OSVVM_NODE0)

#else

# include "hal_riscv.h"
# define FINISH while(1)
#endif
