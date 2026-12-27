--
--  File Name:         dut_stub.vhd
--  Design Unit Name:  TbAxi4LiteRdl
--  Revision:          OSVVM MODELS STANDARD VERSION
--
--  Maintainer:        Simon Southwell  simon.southwell@gmail.com
--  Contributor(s):
--     Simon Southwell  simon.southwell@gmail.com
--
--
--  Description:
--      DUT stub for TbAxi4LiteRdl test bench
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

library ieee ;
  use ieee.std_logic_1164.all ;
  use ieee.numeric_std.all ;
  use ieee.numeric_std_unsigned.all ;

library osvvm ;
  context osvvm.OsvvmContext ;

library osvvm_Axi4 ;
  context osvvm_Axi4.Axi4LiteContext ;

library osvvm_sysrdl;
  use osvvm_sysrdl.axi4lite_intf_pkg.all ;
  use osvvm_sysrdl.cyclonev_periphs_pkg.all ;

entity dut_stub is
port (
  clk           : in    std_logic ;
  nReset        : in    std_logic ;

  AxiBus        : inout Axi4LiteRecType
) ;
end entity dut_stub ;

architecture stub of dut_stub is

  signal RegAxi4BusOut : axi4lite_slave_out_intf (
    RDATA(31 downto 0)
  ) ;

  signal RegAxi4BusIn  : axi4lite_slave_in_intf(
    AWADDR(23 downto 0),
    WDATA (31 downto 0),
    WSTRB (3 downto 0),
    ARADDR(23 downto 0)
  ) ;

  signal hw_in         : cyclonev_periphs_in_t;
  signal hw_out        : cyclonev_periphs_out_t;

  signal arst_n        : std_logic ;

begin

  -- Force register reset when nReset is not '1' ( i.e. 'X' or 'U' etc.)
  arst_n <= '1' when nReset = '1' else '0' ;

  --------------------------------------------------
  Registers_1 : entity osvvm_sysrdl.cyclonev_periphs
  --
  -- Auto-generated register block
  --------------------------------------------------
  port map (
    -- Globals
    clk         => Clk,
    arst_n      => arst_n,

    -- AXI4-Lite Subordinate Interface
    s_axil_i    => RegAxi4BusIn,
    s_axil_o    => RegAxi4BusOut,

    -- Hardware interface
    hwif_in     => hw_in,
    hwif_out    => hw_out
  ) ;

  --------------------------------------------------
  -- Process to convert between AxiBus and 
  -- axi4lite_slave_[in|out]_intf types
  --------------------------------------------------
  
  AxiBusDrive : process (all)
  begin
    RegAxi4BusIn.AWVALID                                     <= AxiBus.WriteAddress.Valid ;
    RegAxi4BusIn.AWADDR                                      <= AxiBus.WriteAddress.Addr(23 downto 0) ;
    RegAxi4BusIn.AWPROT                                      <= AxiBus.WriteAddress.Prot ;
    RegAxi4BusIn.WVALID                                      <= AxiBus.WriteData.Valid ;
    RegAxi4BusIn.WDATA                                       <= AxiBus.WriteData.Data ;
    RegAxi4BusIn.WSTRB                                       <= AxiBus.WriteData.Strb ;
    RegAxi4BusIn.BREADY                                      <= AxiBus.WriteResponse.Ready ;
    RegAxi4BusIn.ARVALID                                     <= AxiBus.ReadAddress.Valid ;
    RegAxi4BusIn.ARADDR                                      <= AxiBus.ReadAddress.Addr(23 downto 0) ;
    RegAxi4BusIn.ARPROT                                      <= AxiBus.ReadAddress.Prot ;
    RegAxi4BusIn.RREADY                                      <= AxiBus.ReadData.Ready ;
  
    AxiBus.WriteAddress.Ready                                <= RegAxi4BusOut.AWREADY ;
    AxiBus.WriteData.Ready                                   <= RegAxi4BusOut.WREADY ;
    AxiBus.WriteResponse.Valid                               <= RegAxi4BusOut.BVALID ;
    AxiBus.WriteResponse.Resp                                <= RegAxi4BusOut.BRESP ;
    AxiBus.ReadAddress.Ready                                 <= RegAxi4BusOut.ARREADY ;
    AxiBus.ReadData.Valid                                    <= RegAxi4BusOut.RVALID ;
    AxiBus.ReadData.Data                                     <= RegAxi4BusOut.RDATA ;
    AxiBus.ReadData.Resp                                     <= RegAxi4BusOut.RRESP ;
    
    -- For NVC, need to make sure to tri-state inputs
    AxiBus.WriteAddress.Valid                                <= 'Z' ;
    AxiBus.WriteAddress.Addr(31 downto 0)                    <= (others => 'Z') ;
    AxiBus.WriteAddress.Prot                                 <= (others => 'Z') ;
    AxiBus.WriteData.Valid                                   <= 'Z' ;
    AxiBus.WriteData.Data(31 downto 0)                       <= (others => 'Z') ;
    AxiBus.WriteData.Strb(3 downto 0)                        <= (others => 'Z') ;
    AxiBus.WriteResponse.Ready                               <= 'Z' ; 
    AxiBus.ReadAddress.Valid                                 <= 'Z' ;
    AxiBus.ReadAddress.Addr(31 downto 0)                     <= (others => 'Z') ;
    AxiBus.ReadAddress.Prot                                  <= (others => 'Z') ;
    AxiBus.ReadData.Ready                                    <= 'Z' ; 
  
  end process AxiBusDrive;

  --------------------------------------------------
  -- Process to stub hwif_in signals to defaults
  --------------------------------------------------  
  RegisterSignals : process (all)
  begin
    hw_in.gpio0.gpio_intstatus.INTSTATUS.next_q              <= 29X"00000000" ;
    hw_in.gpio0.gpio_raw_intstatus.RAW_INTSTATUS.next_q      <= 29X"00000000" ;
    hw_in.gpio0.gpio_ext_porta.EXT_PORTA.next_q              <= 29X"00000000" ;
    hw_in.gpio0.gpio_ls_sync.LS_SYNC.next_q                  <= '0' ;
    hw_in.gpio0.gpio_id_code.ID_CODE.next_q                  <= 32X"00000000" ;
    hw_in.gpio0.gpio_ver_id_code.VER_ID_CODE.next_q          <= 32X"00000000" ;
  
    hw_in.gpio0.gpio_config_reg2.ENCODED_ID_PWIDTH_A.next_q  <= 5X"00" ;
    hw_in.gpio0.gpio_config_reg2.ENCODED_ID_PWIDTH_B.next_q  <= 5X"00" ;
    hw_in.gpio0.gpio_config_reg2.ENCODED_ID_PWIDTH_C.next_q  <= 5X"00" ;
    hw_in.gpio0.gpio_config_reg2.ENCODED_ID_PWIDTH_D.next_q  <= 5X"00" ;
    hw_in.gpio0.gpio_config_reg1.APB_DATA_WIDTH.next_q       <= 2X"0" ;
  
    hw_in.gpio0.gpio_config_reg1.NUM_PORTS.next_q            <= 2X"0" ;
    hw_in.gpio0.gpio_config_reg1.PORTA_SINGLE_CTL.next_q     <= '0' ;
    hw_in.gpio0.gpio_config_reg1.PORTB_SINGLE_CTL.next_q     <= '0' ;
    hw_in.gpio0.gpio_config_reg1.PORTC_SINGLE_CTL.next_q     <= '0' ;
    hw_in.gpio0.gpio_config_reg1.PORTD_SINGLE_CTL.next_q     <= '0' ;
    hw_in.gpio0.gpio_config_reg1.HW_PORTA.next_q             <= '0' ;
    hw_in.gpio0.gpio_config_reg1.PORTA_INTR.next_q           <= '0' ;
    hw_in.gpio0.gpio_config_reg1.DEBOUNCE.next_q             <= '0' ;
    hw_in.gpio0.gpio_config_reg1.ADD_ENCODED_PARAMS.next_q   <= '0' ;
    hw_in.gpio0.gpio_config_reg1.GPIO_ID.next_q              <= '0' ;
    hw_in.gpio0.gpio_config_reg1.ENCODED_ID_WIDTH.next_q     <= 5X"00" ;
  
    hw_in.uart0.iir_fcr.IIR_ID.next_q                        <= 4X"0" ;
    hw_in.uart0.iir_fcr.IIR_FIFOEN.next_q                    <= 2X"0" ;
    hw_in.uart0.lsr.DR.next_q                                <= '0' ;
    hw_in.uart0.lsr.OE.next_q                                <= '0' ;
    hw_in.uart0.lsr.PE.next_q                                <= '0' ;
    hw_in.uart0.lsr.FE.next_q                                <= '0' ;
    hw_in.uart0.lsr.BI.next_q                                <= '0' ;
    hw_in.uart0.lsr.THRE.next_q                              <= '0' ;
    hw_in.uart0.lsr.TEMT.next_q                              <= '0' ;
    hw_in.uart0.lsr.RFE.next_q                               <= '0' ;
  
    hw_in.uart0.msr.DCTS.next_q                              <= '0' ;
    hw_in.uart0.msr.DDSR.next_q                              <= '0' ;
    hw_in.uart0.msr.TERI.next_q                              <= '0' ;
    hw_in.uart0.msr.DCDD.next_q                              <= '0' ;
    hw_in.uart0.msr.CTS.next_q                               <= '0' ;
    hw_in.uart0.msr.DSR.next_q                               <= '0' ;
    hw_in.uart0.msr.RI.next_q                                <= '0' ;
    hw_in.uart0.msr.DCD.next_q                               <= '0' ;
  
  end process RegisterSignals ;

end architecture stub ;