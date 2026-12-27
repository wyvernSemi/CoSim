// ------------------------------------------------------------------------------
//
//  File Name:           VUserMain0.cpp
//  Design Unit Name:    Co-simulation virtual processor test program
//  Revision:            OSVVM MODELS STANDARD VERSION
//
//  Maintainer:          Simon Southwell      email:  simon.southwell@gmail.com
//  Contributor(s):
//     Simon Southwell   simon.southwell@gmail.com
//
//  Description:
//      Co-simulation test transaction source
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
//  Copyright (c) 2026 by Simon Southwell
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

#include <cstdint>
#include "hal.h"

// ------------------------------------------------------------------------------
// Main entry point for embedded program
// ------------------------------------------------------------------------------

OSVVMMAIN ()
{
  uint32_t                 rvalue;
  uint32_t                 wvalue[2] = {0x12345678, 0x3f};
  uint32_t                 value;
  int                      error = 0;

  cyclonev_periphs_t *regs = new(cyclonev_periphs_t);

  regs->gpio0->gpio_swporta_dr->SWPORTA_DR(wvalue[0]);

  regs->uart0->mcr->value(wvalue[1]);

  rvalue = regs->gpio0->gpio_swporta_dr->SWPORTA_DR();

  if (rvalue != wvalue[0])
  {
      error++;
  }

  rvalue = regs->uart0->mcr->value();

  if (rvalue != wvalue[1])
  {
      error++;
  }

  FINISH(error);
}

