--
--  File Name:           TbAb_CoSim_Rdl.vhd
--  Design Unit Name:    Architecture of TestCtrl
--  Revision:            OSVVM MODELS STANDARD VERSION
--
--  Maintainer:          Simon Southwell  email: simon.southwell@gmail.com
--  Contributor(s):
--     Simon Southwell  simon.southwell@gmail.com
--
--
--  Description:
--      Test transaction source
--
--
--  Developed by:
--        SynthWorks Design Inc.
--        VHDL Training Classes
--        http://www.SynthWorks.com
--
--  Revision History:
--    Date      Version    Description
--    12/2026   ????.??    Initial revision
--
--
--  This file is part of OSVVM.
--
--  Copyright (c) 2026 by [OSVVM Authors](../../AUTHORS.md)
--
--  Licensed under the Apache License, Version 2.0 (the "License");
--  you may not use this file except in compliance with the License.
--  You may obtain a copy of the License at
--
--      https://www.apache.org/licenses/LICENSE-2.0
--
--  Unless required by applicable law or agreed to in writing, software
--  distributed under the License is distributed on an "AS IS" BASIS,
--  WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
--  See the License for the specific language governing permissions and
--  limitations under the License.
--

architecture CoSimRdl of TestCtrl is

  constant BURST_MODE     : AddressBusFifoBurstModeType := ADDRESS_BUS_BURST_BYTE_MODE ;
  constant Node           : integer         := 0 ;
  constant CycleCountType : integer         := 0 ;

  signal   TestDone       : integer_barrier := 1 ;

begin

  ------------------------------------------------------------
  -- ControlProc
  --   Set up AlertLog and wait for end of test
  -----------------------------------------------------------

  ControlProc : process
  begin

    -- Initialization of test
    SetTestName("CoSim_Rdl") ;
    SetLogEnable(PASSED, TRUE) ;    -- Enable PASSED logs
    SetLogEnable(INFO, TRUE) ;    -- Enable INFO logs

    -- Wait for test bench initialization
    wait for 0 ns ;  wait for 0 ns ;
    TranscriptOpen ;  -- SetTestName done in SW
    SetTranscriptMirror(TRUE) ;

    if STOP_AT_TIME_ZERO then
      std.env.stop;
    end if ;

    -- Wait for Design Reset
    wait until nReset = '1' ;
    ClearAlerts ;

    -- Wait for test to finish
    WaitForBarrier(TestDone, 1 ms) ;

    TranscriptClose ;

    EndOfTestReports(TimeOut => (now >= 1 ms)) ;
    std.env.stop ;
    wait ;

  end process ControlProc ;

  ------------------------------------------------------------
  -- ManagerProc
  --   Generate transactions for AxiManager
  ------------------------------------------------------------

  ManagerProc : process

    -- CoSim variables
    variable Done           : integer := 0 ;
    variable Error          : integer := 0 ;
    variable IntReq         : integer := 0 ;
    variable NodeNum        : integer := Node ;

  begin

    -- Initialise VProc code
    CoSimInit(NodeNum);

    SetBurstMode(ManagerRec, BURST_MODE) ;

    -- Find exit of reset
    wait until nReset = '1' ;

    -- Wait a couple of cycles after reset de-asserted
    WaitForClock(ManagerRec, 2) ;

    -- Main transaction generation loop
    OperationLoop : loop

      -- Call CoSimTrans procedure to generate an MIT access from the running co-sim program
      CoSimTrans (ManagerRec, Done, Error, IntReq, NodeNum);

      -- Alert any errors flagged by the software
      AlertIf(Error /= 0, "CoSimTrans flagged an error") ;

      -- Finish when Done flagged
      exit when Done /= 0;

    end loop OperationLoop ;

    -- Wait for outputs to propagate and signal TestDone
    WaitForClock(ManagerRec, 2) ;
    WaitForBarrier(TestDone) ;

    wait ;

  end process ManagerProc ;

  ------------------------------------------------------------
  -- ProcessCycleCount
  --   Update software cycle count with CoSimUserValue
  ------------------------------------------------------------

  ProcessCycleCount : process (Clk)
    variable CycleCount     : integer := 0 ;
    variable ValueType      : integer := CycleCountType ;
    variable NodeNum        : integer := Node ;
  begin

    if Clk'event and Clk = '1' then
      CycleCount := CycleCount + 1 ;
      CoSimUserValue(ValueType, CycleCount, NodeNum) ;
    end if ;

  end process ProcessCycleCount ;

end CoSimRdl ;

Configuration TbAb_CoSim_Rdl of TbAxi4LiteRdl is
  for TestHarness
    for TestCtrl_1 : TestCtrl
      use entity work.TestCtrl(CoSimRdl) ;
    end for ;
  end for ;
end TbAb_CoSim_Rdl ;