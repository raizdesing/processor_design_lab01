--------------------------------------------------------------------------------
-- Copyright (c) 1995-2013 Xilinx, Inc.  All rights reserved.
--------------------------------------------------------------------------------
--   ____  ____
--  /   /\/   /
-- /___/  \  /    Vendor: Xilinx
-- \   \   \/     Version: P.20131013
--  \   \         Application: netgen
--  /   /         Filename: system_top_synthesis.vhd
-- /___/   /\     Timestamp: Fri Nov 13 15:13:31 2026
-- \   \  /  \ 
--  \___\/\___\
--             
-- Command	: -intstyle ise -ar Structure -tm system_top -w -dir netgen/synthesis -ofmt vhdl -sim system_top.ngc system_top_synthesis.vhd 
-- Device	: xc6slx45-3-fgg484
-- Input file	: system_top.ngc
-- Output file	: F:\Donot Delete\Raiz\lab1_activity_final\lab1\netgen\synthesis\system_top_synthesis.vhd
-- # of Entities	: 1
-- Design Name	: system_top
-- Xilinx	: C:\Xilinx\14.7\ISE_DS\ISE\
--             
-- Purpose:    
--     This VHDL netlist is a verification model and uses simulation 
--     primitives which may not represent the true implementation of the 
--     device, however the netlist is functionally correct and should not 
--     be modified. This file cannot be synthesized and should only be used 
--     with supported simulation tools.
--             
-- Reference:  
--     Command Line Tools User Guide, Chapter 23
--     Synthesis and Simulation Design Guide, Chapter 6
--             
--------------------------------------------------------------------------------


-- synthesis translate_off
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
use UNISIM.VPKG.ALL;

entity system_top is
  port (
    clk : in STD_LOGIC := 'X'; 
    rst : in STD_LOGIC := 'X'; 
    ena : in STD_LOGIC := 'X'; 
    flag_zero : out STD_LOGIC; 
    flag_sign : out STD_LOGIC; 
    flag_carry : out STD_LOGIC; 
    flag_ovf : out STD_LOGIC; 
    opcode : in STD_LOGIC_VECTOR ( 3 downto 0 ); 
    Addr1 : in STD_LOGIC_VECTOR ( 2 downto 0 ); 
    Addr2 : in STD_LOGIC_VECTOR ( 2 downto 0 ); 
    Addr3 : in STD_LOGIC_VECTOR ( 2 downto 0 ); 
    Dout : out STD_LOGIC_VECTOR ( 7 downto 0 ) 
  );
end system_top;

architecture Structure of system_top is
  component mbram_model
    port (
      clka : in STD_LOGIC := 'X'; 
      wea : in STD_LOGIC_VECTOR ( 0 downto 0 ); 
      addra : in STD_LOGIC_VECTOR ( 2 downto 0 ); 
      dina : in STD_LOGIC_VECTOR ( 7 downto 0 ); 
      douta : out STD_LOGIC_VECTOR ( 7 downto 0 ) 
    );
  end component;
  signal opcode_3_IBUF_0 : STD_LOGIC; 
  signal opcode_2_IBUF_1 : STD_LOGIC; 
  signal opcode_1_IBUF_2 : STD_LOGIC; 
  signal opcode_0_IBUF_3 : STD_LOGIC; 
  signal Addr1_2_IBUF_4 : STD_LOGIC; 
  signal Addr1_1_IBUF_5 : STD_LOGIC; 
  signal Addr1_0_IBUF_6 : STD_LOGIC; 
  signal Addr2_2_IBUF_7 : STD_LOGIC; 
  signal Addr2_1_IBUF_8 : STD_LOGIC; 
  signal Addr2_0_IBUF_9 : STD_LOGIC; 
  signal Addr3_2_IBUF_10 : STD_LOGIC; 
  signal Addr3_1_IBUF_11 : STD_LOGIC; 
  signal Addr3_0_IBUF_12 : STD_LOGIC; 
  signal clk_BUFGP_13 : STD_LOGIC; 
  signal rst_IBUF_14 : STD_LOGIC; 
  signal ena_IBUF_15 : STD_LOGIC; 
  signal s_reg_en : STD_LOGIC; 
  signal Dout_7_OBUF_21 : STD_LOGIC; 
  signal Dout_6_OBUF_22 : STD_LOGIC; 
  signal Dout_5_OBUF_23 : STD_LOGIC; 
  signal Dout_4_OBUF_24 : STD_LOGIC; 
  signal Dout_3_OBUF_25 : STD_LOGIC; 
  signal Dout_2_OBUF_26 : STD_LOGIC; 
  signal Dout_1_OBUF_27 : STD_LOGIC; 
  signal Dout_0_OBUF_28 : STD_LOGIC; 
  signal flag_zero_OBUF_29 : STD_LOGIC; 
  signal flag_carry_OBUF_30 : STD_LOGIC; 
  signal flag_ovf_OBUF_31 : STD_LOGIC; 
  signal N0 : STD_LOGIC; 
  signal N1 : STD_LOGIC; 
  signal U_CTRL_current_state_FSM_FFd3_34 : STD_LOGIC; 
  signal U_CTRL_current_state_FSM_FFd2_35 : STD_LOGIC; 
  signal U_CTRL_current_state_FSM_FFd1_36 : STD_LOGIC; 
  signal U_CTRL_ena_prev_37 : STD_LOGIC; 
  signal U_CTRL_current_state_FSM_FFd3_In_57 : STD_LOGIC; 
  signal U_CTRL_current_state_FSM_FFd2_In : STD_LOGIC; 
  signal U_CTRL_current_state_FSM_FFd1_In : STD_LOGIC; 
  signal U_DATAPATH_U_ALU_Mmux_res_v_6_60 : STD_LOGIC; 
  signal U_DATAPATH_U_ALU_Mmux_res_v_7_61 : STD_LOGIC; 
  signal U_DATAPATH_U_ALU_A_7_B_7_LessThan_3_o1 : STD_LOGIC; 
  signal U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_11_OUT_8_0_cy_6_Q : STD_LOGIC; 
  signal U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_11_OUT_8_0_cy_3_Q : STD_LOGIC; 
  signal U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_cy_7_Q_65 : STD_LOGIC; 
  signal U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_cy_6_Q_66 : STD_LOGIC; 
  signal U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_lut_6_Q_67 : STD_LOGIC; 
  signal U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_cy_5_Q_68 : STD_LOGIC; 
  signal U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_lut_5_Q_69 : STD_LOGIC; 
  signal U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_cy_4_Q_70 : STD_LOGIC; 
  signal U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_lut_4_Q_71 : STD_LOGIC; 
  signal U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_cy_3_Q_72 : STD_LOGIC; 
  signal U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_lut_3_Q_73 : STD_LOGIC; 
  signal U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_cy_2_Q_74 : STD_LOGIC; 
  signal U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_lut_2_Q_75 : STD_LOGIC; 
  signal U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_cy_1_Q_76 : STD_LOGIC; 
  signal U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_lut_1_Q_77 : STD_LOGIC; 
  signal U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_cy_0_Q_78 : STD_LOGIC; 
  signal U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_lut_0_Q_79 : STD_LOGIC; 
  signal U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_9_OUT_cy_6_Q : STD_LOGIC; 
  signal U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_9_OUT_cy_3_Q : STD_LOGIC; 
  signal U_DATAPATH_U_ALU_A_7_B_7_LessThan_3_o : STD_LOGIC; 
  signal N2 : STD_LOGIC; 
  signal U_DATAPATH_U_ALU_Mmux_res_v12 : STD_LOGIC; 
  signal U_DATAPATH_U_ALU_Mmux_res_v121_118 : STD_LOGIC; 
  signal U_DATAPATH_U_ALU_Mmux_res_v122_119 : STD_LOGIC; 
  signal U_DATAPATH_U_ALU_Mmux_res_v123_120 : STD_LOGIC; 
  signal U_DATAPATH_U_ALU_Mmux_res_v125 : STD_LOGIC; 
  signal U_DATAPATH_U_ALU_Mmux_res_v10 : STD_LOGIC; 
  signal U_DATAPATH_U_ALU_Mmux_res_v101_123 : STD_LOGIC; 
  signal U_DATAPATH_U_ALU_Mmux_res_v102_124 : STD_LOGIC; 
  signal U_DATAPATH_U_ALU_Mmux_res_v103_125 : STD_LOGIC; 
  signal U_DATAPATH_U_ALU_Mmux_res_v4 : STD_LOGIC; 
  signal U_DATAPATH_U_ALU_Mmux_res_v41_127 : STD_LOGIC; 
  signal U_DATAPATH_U_ALU_Mmux_res_v42_128 : STD_LOGIC; 
  signal U_DATAPATH_U_ALU_Mmux_res_v43_129 : STD_LOGIC; 
  signal U_DATAPATH_U_ALU_Mmux_res_v2 : STD_LOGIC; 
  signal U_DATAPATH_U_ALU_Mmux_res_v21_131 : STD_LOGIC; 
  signal U_DATAPATH_U_ALU_Mmux_res_v22_132 : STD_LOGIC; 
  signal U_DATAPATH_U_ALU_Mmux_res_v8 : STD_LOGIC; 
  signal U_DATAPATH_U_ALU_Mmux_res_v81_134 : STD_LOGIC; 
  signal U_DATAPATH_U_ALU_Mmux_res_v82_135 : STD_LOGIC; 
  signal U_DATAPATH_U_ALU_Mmux_res_v6 : STD_LOGIC; 
  signal U_DATAPATH_U_ALU_Mmux_res_v61_137 : STD_LOGIC; 
  signal U_DATAPATH_U_ALU_Mmux_res_v62_138 : STD_LOGIC; 
  signal U_DATAPATH_U_ALU_Mmux_res_v63_139 : STD_LOGIC; 
  signal U_DATAPATH_U_ALU_Mmux_res_v141 : STD_LOGIC; 
  signal U_DATAPATH_U_ALU_Mmux_res_v142_141 : STD_LOGIC; 
  signal N4 : STD_LOGIC; 
  signal N5 : STD_LOGIC; 
  signal U_DATAPATH_U_ALU_B_7_A_7_equal_5_o81_144 : STD_LOGIC; 
  signal U_DATAPATH_U_ALU_B_7_A_7_equal_5_o82_145 : STD_LOGIC; 
  signal U_DATAPATH_U_ALU_Mmux_carry_v1 : STD_LOGIC; 
  signal U_DATAPATH_U_ALU_Mmux_carry_v11_147 : STD_LOGIC; 
  signal N7 : STD_LOGIC; 
  signal N9 : STD_LOGIC; 
  signal U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_lut_7_Q : STD_LOGIC; 
  signal N11 : STD_LOGIC; 
  signal N12 : STD_LOGIC; 
  signal N14 : STD_LOGIC; 
  signal N16 : STD_LOGIC; 
  signal N17 : STD_LOGIC; 
  signal N22 : STD_LOGIC; 
  signal N24 : STD_LOGIC; 
  signal U_CTRL_Mmux_alu_op21_186 : STD_LOGIC; 
  signal U_CTRL_Mmux_alu_op11_187 : STD_LOGIC; 
  signal N26 : STD_LOGIC; 
  signal N27 : STD_LOGIC; 
  signal s_alu_op : STD_LOGIC_VECTOR ( 3 downto 0 ); 
  signal U_DATAPATH_U_REG_A_q : STD_LOGIC_VECTOR ( 7 downto 0 ); 
  signal U_DATAPATH_s_alu_out : STD_LOGIC_VECTOR ( 7 downto 0 ); 
  signal U_DATAPATH_s_ram_addr : STD_LOGIC_VECTOR ( 2 downto 0 ); 
  signal U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_cy : STD_LOGIC_VECTOR ( 7 downto 0 ); 
  signal U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_lut : STD_LOGIC_VECTOR ( 7 downto 0 ); 
  signal U_DATAPATH_U_ALU_GND_10_o_GND_10_o_sub_2_OUT : STD_LOGIC_VECTOR ( 8 downto 0 ); 
  signal U_DATAPATH_U_ALU_GND_10_o_GND_10_o_add_0_OUT : STD_LOGIC_VECTOR ( 7 downto 0 ); 
begin
  XST_GND : GND
    port map (
      G => N0
    );
  XST_VCC : VCC
    port map (
      P => N1
    );
  U_CTRL_ena_prev : FDC
    generic map(
      INIT => '0'
    )
    port map (
      C => clk_BUFGP_13,
      CLR => rst_IBUF_14,
      D => ena_IBUF_15,
      Q => U_CTRL_ena_prev_37
    );
  U_CTRL_current_state_FSM_FFd3 : FDC
    generic map(
      INIT => '0'
    )
    port map (
      C => clk_BUFGP_13,
      CLR => rst_IBUF_14,
      D => U_CTRL_current_state_FSM_FFd3_In_57,
      Q => U_CTRL_current_state_FSM_FFd3_34
    );
  U_CTRL_current_state_FSM_FFd2 : FDC
    generic map(
      INIT => '0'
    )
    port map (
      C => clk_BUFGP_13,
      CLR => rst_IBUF_14,
      D => U_CTRL_current_state_FSM_FFd2_In,
      Q => U_CTRL_current_state_FSM_FFd2_35
    );
  U_CTRL_current_state_FSM_FFd1 : FDC
    generic map(
      INIT => '0'
    )
    port map (
      C => clk_BUFGP_13,
      CLR => rst_IBUF_14,
      D => U_CTRL_current_state_FSM_FFd1_In,
      Q => U_CTRL_current_state_FSM_FFd1_36
    );
  U_DATAPATH_U_ALU_Mmux_res_v_7 : LUT5
    generic map(
      INIT => X"4C7C4F7F"
    )
    port map (
      I0 => U_DATAPATH_U_REG_A_q(1),
      I1 => s_alu_op(1),
      I2 => s_alu_op(0),
      I3 => U_DATAPATH_U_ALU_GND_10_o_GND_10_o_sub_2_OUT(0),
      I4 => U_DATAPATH_U_ALU_GND_10_o_GND_10_o_add_0_OUT(0),
      O => U_DATAPATH_U_ALU_Mmux_res_v_7_61
    );
  U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_xor_8_Q : XORCY
    port map (
      CI => U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_cy_7_Q_65,
      LI => N1,
      O => U_DATAPATH_U_ALU_GND_10_o_GND_10_o_sub_2_OUT(8)
    );
  U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_xor_7_Q : XORCY
    port map (
      CI => U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_cy_6_Q_66,
      LI => U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_lut_7_Q,
      O => U_DATAPATH_U_ALU_GND_10_o_GND_10_o_sub_2_OUT(7)
    );
  U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_cy_7_Q : MUXCY
    port map (
      CI => U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_cy_6_Q_66,
      DI => U_DATAPATH_U_REG_A_q(7),
      S => U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_lut_7_Q,
      O => U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_cy_7_Q_65
    );
  U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_xor_6_Q : XORCY
    port map (
      CI => U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_cy_5_Q_68,
      LI => U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_lut_6_Q_67,
      O => U_DATAPATH_U_ALU_GND_10_o_GND_10_o_sub_2_OUT(6)
    );
  U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_cy_6_Q : MUXCY
    port map (
      CI => U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_cy_5_Q_68,
      DI => U_DATAPATH_U_REG_A_q(6),
      S => U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_lut_6_Q_67,
      O => U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_cy_6_Q_66
    );
  U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_lut_6_Q : LUT2
    generic map(
      INIT => X"9"
    )
    port map (
      I0 => U_DATAPATH_U_REG_A_q(6),
      I1 => Dout_6_OBUF_22,
      O => U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_lut_6_Q_67
    );
  U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_xor_5_Q : XORCY
    port map (
      CI => U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_cy_4_Q_70,
      LI => U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_lut_5_Q_69,
      O => U_DATAPATH_U_ALU_GND_10_o_GND_10_o_sub_2_OUT(5)
    );
  U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_cy_5_Q : MUXCY
    port map (
      CI => U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_cy_4_Q_70,
      DI => U_DATAPATH_U_REG_A_q(5),
      S => U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_lut_5_Q_69,
      O => U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_cy_5_Q_68
    );
  U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_lut_5_Q : LUT2
    generic map(
      INIT => X"9"
    )
    port map (
      I0 => U_DATAPATH_U_REG_A_q(5),
      I1 => Dout_5_OBUF_23,
      O => U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_lut_5_Q_69
    );
  U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_xor_4_Q : XORCY
    port map (
      CI => U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_cy_3_Q_72,
      LI => U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_lut_4_Q_71,
      O => U_DATAPATH_U_ALU_GND_10_o_GND_10_o_sub_2_OUT(4)
    );
  U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_cy_4_Q : MUXCY
    port map (
      CI => U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_cy_3_Q_72,
      DI => U_DATAPATH_U_REG_A_q(4),
      S => U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_lut_4_Q_71,
      O => U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_cy_4_Q_70
    );
  U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_lut_4_Q : LUT2
    generic map(
      INIT => X"9"
    )
    port map (
      I0 => U_DATAPATH_U_REG_A_q(4),
      I1 => Dout_4_OBUF_24,
      O => U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_lut_4_Q_71
    );
  U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_xor_3_Q : XORCY
    port map (
      CI => U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_cy_2_Q_74,
      LI => U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_lut_3_Q_73,
      O => U_DATAPATH_U_ALU_GND_10_o_GND_10_o_sub_2_OUT(3)
    );
  U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_cy_3_Q : MUXCY
    port map (
      CI => U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_cy_2_Q_74,
      DI => U_DATAPATH_U_REG_A_q(3),
      S => U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_lut_3_Q_73,
      O => U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_cy_3_Q_72
    );
  U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_lut_3_Q : LUT2
    generic map(
      INIT => X"9"
    )
    port map (
      I0 => U_DATAPATH_U_REG_A_q(3),
      I1 => Dout_3_OBUF_25,
      O => U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_lut_3_Q_73
    );
  U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_xor_2_Q : XORCY
    port map (
      CI => U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_cy_1_Q_76,
      LI => U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_lut_2_Q_75,
      O => U_DATAPATH_U_ALU_GND_10_o_GND_10_o_sub_2_OUT(2)
    );
  U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_cy_2_Q : MUXCY
    port map (
      CI => U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_cy_1_Q_76,
      DI => U_DATAPATH_U_REG_A_q(2),
      S => U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_lut_2_Q_75,
      O => U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_cy_2_Q_74
    );
  U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_lut_2_Q : LUT2
    generic map(
      INIT => X"9"
    )
    port map (
      I0 => U_DATAPATH_U_REG_A_q(2),
      I1 => Dout_2_OBUF_26,
      O => U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_lut_2_Q_75
    );
  U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_xor_1_Q : XORCY
    port map (
      CI => U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_cy_0_Q_78,
      LI => U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_lut_1_Q_77,
      O => U_DATAPATH_U_ALU_GND_10_o_GND_10_o_sub_2_OUT(1)
    );
  U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_cy_1_Q : MUXCY
    port map (
      CI => U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_cy_0_Q_78,
      DI => U_DATAPATH_U_REG_A_q(1),
      S => U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_lut_1_Q_77,
      O => U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_cy_1_Q_76
    );
  U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_lut_1_Q : LUT2
    generic map(
      INIT => X"9"
    )
    port map (
      I0 => U_DATAPATH_U_REG_A_q(1),
      I1 => Dout_1_OBUF_27,
      O => U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_lut_1_Q_77
    );
  U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_xor_0_Q : XORCY
    port map (
      CI => N1,
      LI => U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_lut_0_Q_79,
      O => U_DATAPATH_U_ALU_GND_10_o_GND_10_o_sub_2_OUT(0)
    );
  U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_cy_0_Q : MUXCY
    port map (
      CI => N1,
      DI => U_DATAPATH_U_REG_A_q(0),
      S => U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_lut_0_Q_79,
      O => U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_cy_0_Q_78
    );
  U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_lut_0_Q : LUT2
    generic map(
      INIT => X"9"
    )
    port map (
      I0 => U_DATAPATH_U_REG_A_q(0),
      I1 => Dout_0_OBUF_28,
      O => U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_lut_0_Q_79
    );
  U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_xor_7_Q : XORCY
    port map (
      CI => U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_cy(6),
      LI => U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_lut(7),
      O => U_DATAPATH_U_ALU_GND_10_o_GND_10_o_add_0_OUT(7)
    );
  U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_cy_7_Q : MUXCY
    port map (
      CI => U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_cy(6),
      DI => U_DATAPATH_U_REG_A_q(7),
      S => U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_lut(7),
      O => U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_cy(7)
    );
  U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_lut_7_Q : LUT2
    generic map(
      INIT => X"6"
    )
    port map (
      I0 => U_DATAPATH_U_REG_A_q(7),
      I1 => Dout_7_OBUF_21,
      O => U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_lut(7)
    );
  U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_xor_6_Q : XORCY
    port map (
      CI => U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_cy(5),
      LI => U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_lut(6),
      O => U_DATAPATH_U_ALU_GND_10_o_GND_10_o_add_0_OUT(6)
    );
  U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_cy_6_Q : MUXCY
    port map (
      CI => U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_cy(5),
      DI => U_DATAPATH_U_REG_A_q(6),
      S => U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_lut(6),
      O => U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_cy(6)
    );
  U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_lut_6_Q : LUT2
    generic map(
      INIT => X"6"
    )
    port map (
      I0 => U_DATAPATH_U_REG_A_q(6),
      I1 => Dout_6_OBUF_22,
      O => U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_lut(6)
    );
  U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_xor_5_Q : XORCY
    port map (
      CI => U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_cy(4),
      LI => U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_lut(5),
      O => U_DATAPATH_U_ALU_GND_10_o_GND_10_o_add_0_OUT(5)
    );
  U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_cy_5_Q : MUXCY
    port map (
      CI => U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_cy(4),
      DI => U_DATAPATH_U_REG_A_q(5),
      S => U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_lut(5),
      O => U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_cy(5)
    );
  U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_lut_5_Q : LUT2
    generic map(
      INIT => X"6"
    )
    port map (
      I0 => U_DATAPATH_U_REG_A_q(5),
      I1 => Dout_5_OBUF_23,
      O => U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_lut(5)
    );
  U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_xor_4_Q : XORCY
    port map (
      CI => U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_cy(3),
      LI => U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_lut(4),
      O => U_DATAPATH_U_ALU_GND_10_o_GND_10_o_add_0_OUT(4)
    );
  U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_cy_4_Q : MUXCY
    port map (
      CI => U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_cy(3),
      DI => U_DATAPATH_U_REG_A_q(4),
      S => U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_lut(4),
      O => U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_cy(4)
    );
  U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_lut_4_Q : LUT2
    generic map(
      INIT => X"6"
    )
    port map (
      I0 => U_DATAPATH_U_REG_A_q(4),
      I1 => Dout_4_OBUF_24,
      O => U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_lut(4)
    );
  U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_xor_3_Q : XORCY
    port map (
      CI => U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_cy(2),
      LI => U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_lut(3),
      O => U_DATAPATH_U_ALU_GND_10_o_GND_10_o_add_0_OUT(3)
    );
  U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_cy_3_Q : MUXCY
    port map (
      CI => U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_cy(2),
      DI => U_DATAPATH_U_REG_A_q(3),
      S => U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_lut(3),
      O => U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_cy(3)
    );
  U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_lut_3_Q : LUT2
    generic map(
      INIT => X"6"
    )
    port map (
      I0 => U_DATAPATH_U_REG_A_q(3),
      I1 => Dout_3_OBUF_25,
      O => U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_lut(3)
    );
  U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_xor_2_Q : XORCY
    port map (
      CI => U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_cy(1),
      LI => U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_lut(2),
      O => U_DATAPATH_U_ALU_GND_10_o_GND_10_o_add_0_OUT(2)
    );
  U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_cy_2_Q : MUXCY
    port map (
      CI => U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_cy(1),
      DI => U_DATAPATH_U_REG_A_q(2),
      S => U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_lut(2),
      O => U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_cy(2)
    );
  U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_lut_2_Q : LUT2
    generic map(
      INIT => X"6"
    )
    port map (
      I0 => U_DATAPATH_U_REG_A_q(2),
      I1 => Dout_2_OBUF_26,
      O => U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_lut(2)
    );
  U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_xor_1_Q : XORCY
    port map (
      CI => U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_cy(0),
      LI => U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_lut(1),
      O => U_DATAPATH_U_ALU_GND_10_o_GND_10_o_add_0_OUT(1)
    );
  U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_cy_1_Q : MUXCY
    port map (
      CI => U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_cy(0),
      DI => U_DATAPATH_U_REG_A_q(1),
      S => U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_lut(1),
      O => U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_cy(1)
    );
  U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_lut_1_Q : LUT2
    generic map(
      INIT => X"6"
    )
    port map (
      I0 => U_DATAPATH_U_REG_A_q(1),
      I1 => Dout_1_OBUF_27,
      O => U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_lut(1)
    );
  U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_xor_0_Q : XORCY
    port map (
      CI => N0,
      LI => U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_lut(0),
      O => U_DATAPATH_U_ALU_GND_10_o_GND_10_o_add_0_OUT(0)
    );
  U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_cy_0_Q : MUXCY
    port map (
      CI => N0,
      DI => U_DATAPATH_U_REG_A_q(0),
      S => U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_lut(0),
      O => U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_cy(0)
    );
  U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_lut_0_Q : LUT2
    generic map(
      INIT => X"6"
    )
    port map (
      I0 => U_DATAPATH_U_REG_A_q(0),
      I1 => Dout_0_OBUF_28,
      O => U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_lut(0)
    );
  U_DATAPATH_U_REG_A_q_7 : FDCE
    port map (
      C => clk_BUFGP_13,
      CE => s_reg_en,
      CLR => rst_IBUF_14,
      D => Dout_7_OBUF_21,
      Q => U_DATAPATH_U_REG_A_q(7)
    );
  U_DATAPATH_U_REG_A_q_6 : FDCE
    port map (
      C => clk_BUFGP_13,
      CE => s_reg_en,
      CLR => rst_IBUF_14,
      D => Dout_6_OBUF_22,
      Q => U_DATAPATH_U_REG_A_q(6)
    );
  U_DATAPATH_U_REG_A_q_5 : FDCE
    port map (
      C => clk_BUFGP_13,
      CE => s_reg_en,
      CLR => rst_IBUF_14,
      D => Dout_5_OBUF_23,
      Q => U_DATAPATH_U_REG_A_q(5)
    );
  U_DATAPATH_U_REG_A_q_4 : FDCE
    port map (
      C => clk_BUFGP_13,
      CE => s_reg_en,
      CLR => rst_IBUF_14,
      D => Dout_4_OBUF_24,
      Q => U_DATAPATH_U_REG_A_q(4)
    );
  U_DATAPATH_U_REG_A_q_3 : FDCE
    port map (
      C => clk_BUFGP_13,
      CE => s_reg_en,
      CLR => rst_IBUF_14,
      D => Dout_3_OBUF_25,
      Q => U_DATAPATH_U_REG_A_q(3)
    );
  U_DATAPATH_U_REG_A_q_2 : FDCE
    port map (
      C => clk_BUFGP_13,
      CE => s_reg_en,
      CLR => rst_IBUF_14,
      D => Dout_2_OBUF_26,
      Q => U_DATAPATH_U_REG_A_q(2)
    );
  U_DATAPATH_U_REG_A_q_1 : FDCE
    port map (
      C => clk_BUFGP_13,
      CE => s_reg_en,
      CLR => rst_IBUF_14,
      D => Dout_1_OBUF_27,
      Q => U_DATAPATH_U_REG_A_q(1)
    );
  U_DATAPATH_U_REG_A_q_0 : FDCE
    port map (
      C => clk_BUFGP_13,
      CE => s_reg_en,
      CLR => rst_IBUF_14,
      D => Dout_0_OBUF_28,
      Q => U_DATAPATH_U_REG_A_q(0)
    );
  U_CTRL_current_state_reg_en1 : LUT2
    generic map(
      INIT => X"4"
    )
    port map (
      I0 => U_CTRL_current_state_FSM_FFd3_34,
      I1 => U_CTRL_current_state_FSM_FFd2_35,
      O => s_reg_en
    );
  U_CTRL_current_state_FSM_FFd1_In1 : LUT6
    generic map(
      INIT => X"AAAAAAAA02222020"
    )
    port map (
      I0 => U_CTRL_current_state_FSM_FFd2_35,
      I1 => opcode_2_IBUF_1,
      I2 => opcode_3_IBUF_0,
      I3 => opcode_0_IBUF_3,
      I4 => opcode_1_IBUF_2,
      I5 => U_CTRL_current_state_FSM_FFd3_34,
      O => U_CTRL_current_state_FSM_FFd1_In
    );
  U_DATAPATH_U_MUX_Mmux_addr_out11 : LUT6
    generic map(
      INIT => X"FBEEEAAA51444000"
    )
    port map (
      I0 => U_CTRL_current_state_FSM_FFd1_36,
      I1 => U_CTRL_current_state_FSM_FFd2_35,
      I2 => Addr2_0_IBUF_9,
      I3 => U_CTRL_current_state_FSM_FFd3_34,
      I4 => Addr1_0_IBUF_6,
      I5 => Addr3_0_IBUF_12,
      O => U_DATAPATH_s_ram_addr(0)
    );
  U_DATAPATH_U_MUX_Mmux_addr_out21 : LUT6
    generic map(
      INIT => X"FBEEEAAA51444000"
    )
    port map (
      I0 => U_CTRL_current_state_FSM_FFd1_36,
      I1 => U_CTRL_current_state_FSM_FFd2_35,
      I2 => Addr2_1_IBUF_8,
      I3 => U_CTRL_current_state_FSM_FFd3_34,
      I4 => Addr1_1_IBUF_5,
      I5 => Addr3_1_IBUF_11,
      O => U_DATAPATH_s_ram_addr(1)
    );
  U_DATAPATH_U_MUX_Mmux_addr_out31 : LUT6
    generic map(
      INIT => X"FBEEEAAA51444000"
    )
    port map (
      I0 => U_CTRL_current_state_FSM_FFd1_36,
      I1 => U_CTRL_current_state_FSM_FFd2_35,
      I2 => Addr2_2_IBUF_7,
      I3 => U_CTRL_current_state_FSM_FFd3_34,
      I4 => Addr1_2_IBUF_4,
      I5 => Addr3_2_IBUF_10,
      O => U_DATAPATH_s_ram_addr(2)
    );
  U_CTRL_current_state_FSM_FFd2_In1 : LUT5
    generic map(
      INIT => X"26222626"
    )
    port map (
      I0 => U_CTRL_current_state_FSM_FFd3_34,
      I1 => U_CTRL_current_state_FSM_FFd2_35,
      I2 => opcode_3_IBUF_0,
      I3 => opcode_2_IBUF_1,
      I4 => opcode_1_IBUF_2,
      O => U_CTRL_current_state_FSM_FFd2_In
    );
  U_CTRL_Mmux_alu_op41 : LUT3
    generic map(
      INIT => X"AB"
    )
    port map (
      I0 => opcode_3_IBUF_0,
      I1 => U_CTRL_current_state_FSM_FFd2_35,
      I2 => U_CTRL_current_state_FSM_FFd1_36,
      O => s_alu_op(3)
    );
  U_CTRL_Mmux_alu_op31 : LUT3
    generic map(
      INIT => X"AB"
    )
    port map (
      I0 => opcode_2_IBUF_1,
      I1 => U_CTRL_current_state_FSM_FFd2_35,
      I2 => U_CTRL_current_state_FSM_FFd1_36,
      O => s_alu_op(2)
    );
  U_CTRL_Mmux_alu_op21 : LUT3
    generic map(
      INIT => X"AB"
    )
    port map (
      I0 => opcode_1_IBUF_2,
      I1 => U_CTRL_current_state_FSM_FFd2_35,
      I2 => U_CTRL_current_state_FSM_FFd1_36,
      O => s_alu_op(1)
    );
  U_CTRL_Mmux_alu_op11 : LUT3
    generic map(
      INIT => X"AB"
    )
    port map (
      I0 => opcode_0_IBUF_3,
      I1 => U_CTRL_current_state_FSM_FFd2_35,
      I2 => U_CTRL_current_state_FSM_FFd1_36,
      O => s_alu_op(0)
    );
  U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_11_OUT_8_0_cy_6_11 : LUT4
    generic map(
      INIT => X"FFFE"
    )
    port map (
      I0 => U_DATAPATH_U_REG_A_q(6),
      I1 => U_DATAPATH_U_REG_A_q(4),
      I2 => U_DATAPATH_U_REG_A_q(5),
      I3 => U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_11_OUT_8_0_cy_3_Q,
      O => U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_11_OUT_8_0_cy_6_Q
    );
  U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_9_OUT_cy_6_11 : LUT4
    generic map(
      INIT => X"8000"
    )
    port map (
      I0 => U_DATAPATH_U_REG_A_q(6),
      I1 => U_DATAPATH_U_REG_A_q(5),
      I2 => U_DATAPATH_U_REG_A_q(4),
      I3 => U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_9_OUT_cy_3_Q,
      O => U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_9_OUT_cy_6_Q
    );
  U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_11_OUT_8_0_cy_3_11 : LUT4
    generic map(
      INIT => X"FFFE"
    )
    port map (
      I0 => U_DATAPATH_U_REG_A_q(2),
      I1 => U_DATAPATH_U_REG_A_q(1),
      I2 => U_DATAPATH_U_REG_A_q(0),
      I3 => U_DATAPATH_U_REG_A_q(3),
      O => U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_11_OUT_8_0_cy_3_Q
    );
  U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_9_OUT_cy_3_11 : LUT4
    generic map(
      INIT => X"8000"
    )
    port map (
      I0 => U_DATAPATH_U_REG_A_q(3),
      I1 => U_DATAPATH_U_REG_A_q(2),
      I2 => U_DATAPATH_U_REG_A_q(1),
      I3 => U_DATAPATH_U_REG_A_q(0),
      O => U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_9_OUT_cy_3_Q
    );
  U_DATAPATH_U_ALU_A_7_B_7_LessThan_3_o3 : LUT6
    generic map(
      INIT => X"008088C8CCECEEFE"
    )
    port map (
      I0 => U_DATAPATH_U_REG_A_q(1),
      I1 => U_DATAPATH_U_REG_A_q(2),
      I2 => U_DATAPATH_U_REG_A_q(0),
      I3 => Dout_0_OBUF_28,
      I4 => Dout_1_OBUF_27,
      I5 => Dout_2_OBUF_26,
      O => U_DATAPATH_U_ALU_A_7_B_7_LessThan_3_o1
    );
  U_CTRL_current_state_FSM_FFd3_In_SW0 : LUT3
    generic map(
      INIT => X"F4"
    )
    port map (
      I0 => opcode_2_IBUF_1,
      I1 => opcode_1_IBUF_2,
      I2 => opcode_3_IBUF_0,
      O => N2
    );
  U_CTRL_current_state_FSM_FFd3_In : LUT6
    generic map(
      INIT => X"0001000050515050"
    )
    port map (
      I0 => U_CTRL_current_state_FSM_FFd3_34,
      I1 => U_CTRL_ena_prev_37,
      I2 => U_CTRL_current_state_FSM_FFd2_35,
      I3 => U_CTRL_current_state_FSM_FFd1_36,
      I4 => ena_IBUF_15,
      I5 => N2,
      O => U_CTRL_current_state_FSM_FFd3_In_57
    );
  U_DATAPATH_U_ALU_Mmux_res_v122 : LUT6
    generic map(
      INIT => X"00000000AA895555"
    )
    port map (
      I0 => U_DATAPATH_U_REG_A_q(6),
      I1 => U_DATAPATH_U_REG_A_q(4),
      I2 => U_DATAPATH_U_REG_A_q(5),
      I3 => U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_11_OUT_8_0_cy_3_Q,
      I4 => s_alu_op(1),
      I5 => U_CTRL_Mmux_alu_op11_187,
      O => U_DATAPATH_U_ALU_Mmux_res_v121_118
    );
  U_DATAPATH_U_ALU_Mmux_res_v123 : LUT6
    generic map(
      INIT => X"00006AAA00004000"
    )
    port map (
      I0 => U_DATAPATH_U_REG_A_q(6),
      I1 => U_DATAPATH_U_REG_A_q(4),
      I2 => U_DATAPATH_U_REG_A_q(5),
      I3 => U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_9_OUT_cy_3_Q,
      I4 => U_CTRL_Mmux_alu_op21_186,
      I5 => U_CTRL_Mmux_alu_op11_187,
      O => U_DATAPATH_U_ALU_Mmux_res_v122_119
    );
  U_DATAPATH_U_ALU_Mmux_res_v126 : LUT6
    generic map(
      INIT => X"FFCCAAAACC00F0F0"
    )
    port map (
      I0 => U_DATAPATH_U_REG_A_q(7),
      I1 => U_DATAPATH_U_REG_A_q(6),
      I2 => U_DATAPATH_U_REG_A_q(5),
      I3 => Dout_6_OBUF_22,
      I4 => s_alu_op(2),
      I5 => s_alu_op(0),
      O => U_DATAPATH_U_ALU_Mmux_res_v125
    );
  U_DATAPATH_U_ALU_Mmux_res_v101 : LUT6
    generic map(
      INIT => X"00E0000000800000"
    )
    port map (
      I0 => U_DATAPATH_U_REG_A_q(5),
      I1 => Dout_5_OBUF_23,
      I2 => s_alu_op(2),
      I3 => s_alu_op(3),
      I4 => s_alu_op(1),
      I5 => s_alu_op(0),
      O => U_DATAPATH_U_ALU_Mmux_res_v10
    );
  U_DATAPATH_U_ALU_Mmux_res_v103 : LUT6
    generic map(
      INIT => X"3B300B0038300800"
    )
    port map (
      I0 => U_DATAPATH_U_REG_A_q(6),
      I1 => s_alu_op(1),
      I2 => s_alu_op(3),
      I3 => s_alu_op(0),
      I4 => U_DATAPATH_U_ALU_Mmux_res_v101_123,
      I5 => U_DATAPATH_U_ALU_GND_10_o_GND_10_o_sub_2_OUT(5),
      O => U_DATAPATH_U_ALU_Mmux_res_v102_124
    );
  U_DATAPATH_U_ALU_Mmux_res_v104 : LUT6
    generic map(
      INIT => X"88F583F588A083A0"
    )
    port map (
      I0 => s_alu_op(1),
      I1 => U_DATAPATH_U_REG_A_q(5),
      I2 => U_DATAPATH_U_REG_A_q(4),
      I3 => s_alu_op(3),
      I4 => U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_11_OUT_8_0_cy_3_Q,
      I5 => U_DATAPATH_U_ALU_GND_10_o_GND_10_o_add_0_OUT(5),
      O => U_DATAPATH_U_ALU_Mmux_res_v103_125
    );
  U_DATAPATH_U_ALU_Mmux_res_v105 : LUT5
    generic map(
      INIT => X"F5F5F1F0"
    )
    port map (
      I0 => s_alu_op(2),
      I1 => s_alu_op(0),
      I2 => U_DATAPATH_U_ALU_Mmux_res_v10,
      I3 => U_DATAPATH_U_ALU_Mmux_res_v103_125,
      I4 => U_DATAPATH_U_ALU_Mmux_res_v102_124,
      O => U_DATAPATH_s_alu_out(5)
    );
  U_DATAPATH_U_ALU_Mmux_res_v41 : LUT6
    generic map(
      INIT => X"00E0000000800000"
    )
    port map (
      I0 => U_DATAPATH_U_REG_A_q(2),
      I1 => Dout_2_OBUF_26,
      I2 => s_alu_op(2),
      I3 => s_alu_op(3),
      I4 => s_alu_op(1),
      I5 => s_alu_op(0),
      O => U_DATAPATH_U_ALU_Mmux_res_v4
    );
  U_DATAPATH_U_ALU_Mmux_res_v43 : LUT6
    generic map(
      INIT => X"0CAF0C000CA00C00"
    )
    port map (
      I0 => U_DATAPATH_U_REG_A_q(3),
      I1 => U_DATAPATH_U_ALU_Mmux_res_v41_127,
      I2 => s_alu_op(1),
      I3 => s_alu_op(3),
      I4 => s_alu_op(0),
      I5 => U_DATAPATH_U_ALU_GND_10_o_GND_10_o_sub_2_OUT(2),
      O => U_DATAPATH_U_ALU_Mmux_res_v42_128
    );
  U_DATAPATH_U_ALU_Mmux_res_v44 : LUT6
    generic map(
      INIT => X"88F583F588A083A0"
    )
    port map (
      I0 => s_alu_op(1),
      I1 => U_DATAPATH_U_REG_A_q(2),
      I2 => U_DATAPATH_U_REG_A_q(1),
      I3 => s_alu_op(3),
      I4 => U_DATAPATH_U_REG_A_q(0),
      I5 => U_DATAPATH_U_ALU_GND_10_o_GND_10_o_add_0_OUT(2),
      O => U_DATAPATH_U_ALU_Mmux_res_v43_129
    );
  U_DATAPATH_U_ALU_Mmux_res_v45 : LUT5
    generic map(
      INIT => X"F5F5F1F0"
    )
    port map (
      I0 => s_alu_op(2),
      I1 => s_alu_op(0),
      I2 => U_DATAPATH_U_ALU_Mmux_res_v4,
      I3 => U_DATAPATH_U_ALU_Mmux_res_v43_129,
      I4 => U_DATAPATH_U_ALU_Mmux_res_v42_128,
      O => U_DATAPATH_s_alu_out(2)
    );
  U_DATAPATH_U_ALU_Mmux_res_v21 : LUT6
    generic map(
      INIT => X"FFCCAAAACC00F0F0"
    )
    port map (
      I0 => U_DATAPATH_U_REG_A_q(2),
      I1 => U_DATAPATH_U_REG_A_q(1),
      I2 => U_DATAPATH_U_REG_A_q(0),
      I3 => Dout_1_OBUF_27,
      I4 => s_alu_op(2),
      I5 => s_alu_op(0),
      O => U_DATAPATH_U_ALU_Mmux_res_v2
    );
  U_DATAPATH_U_ALU_Mmux_res_v22 : LUT5
    generic map(
      INIT => X"00009810"
    )
    port map (
      I0 => U_DATAPATH_U_REG_A_q(1),
      I1 => U_DATAPATH_U_REG_A_q(0),
      I2 => s_alu_op(3),
      I3 => s_alu_op(1),
      I4 => s_alu_op(0),
      O => U_DATAPATH_U_ALU_Mmux_res_v21_131
    );
  U_DATAPATH_U_ALU_Mmux_res_v23 : LUT6
    generic map(
      INIT => X"6F4F6F40604F6040"
    )
    port map (
      I0 => U_DATAPATH_U_REG_A_q(1),
      I1 => U_DATAPATH_U_REG_A_q(0),
      I2 => s_alu_op(3),
      I3 => s_alu_op(0),
      I4 => U_DATAPATH_U_ALU_GND_10_o_GND_10_o_add_0_OUT(1),
      I5 => U_DATAPATH_U_ALU_GND_10_o_GND_10_o_sub_2_OUT(1),
      O => U_DATAPATH_U_ALU_Mmux_res_v22_132
    );
  U_DATAPATH_U_ALU_Mmux_res_v24 : LUT6
    generic map(
      INIT => X"5D551D115D550C00"
    )
    port map (
      I0 => s_alu_op(2),
      I1 => s_alu_op(1),
      I2 => s_alu_op(3),
      I3 => U_DATAPATH_U_ALU_Mmux_res_v2,
      I4 => U_DATAPATH_U_ALU_Mmux_res_v21_131,
      I5 => U_DATAPATH_U_ALU_Mmux_res_v22_132,
      O => U_DATAPATH_s_alu_out(1)
    );
  U_DATAPATH_U_ALU_Mmux_res_v81 : LUT6
    generic map(
      INIT => X"00E0000000800000"
    )
    port map (
      I0 => U_DATAPATH_U_REG_A_q(4),
      I1 => Dout_4_OBUF_24,
      I2 => s_alu_op(2),
      I3 => s_alu_op(3),
      I4 => s_alu_op(1),
      I5 => s_alu_op(0),
      O => U_DATAPATH_U_ALU_Mmux_res_v8
    );
  U_DATAPATH_U_ALU_Mmux_res_v82 : LUT6
    generic map(
      INIT => X"00006600A5005500"
    )
    port map (
      I0 => U_DATAPATH_U_REG_A_q(4),
      I1 => U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_9_OUT_cy_3_Q,
      I2 => U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_11_OUT_8_0_cy_3_Q,
      I3 => s_alu_op(3),
      I4 => s_alu_op(1),
      I5 => s_alu_op(0),
      O => U_DATAPATH_U_ALU_Mmux_res_v81_134
    );
  U_DATAPATH_U_ALU_Mmux_res_v83 : LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
    port map (
      I0 => U_DATAPATH_U_REG_A_q(3),
      I1 => U_DATAPATH_U_REG_A_q(5),
      I2 => s_alu_op(1),
      I3 => s_alu_op(0),
      I4 => U_DATAPATH_U_ALU_GND_10_o_GND_10_o_add_0_OUT(4),
      I5 => U_DATAPATH_U_ALU_GND_10_o_GND_10_o_sub_2_OUT(4),
      O => U_DATAPATH_U_ALU_Mmux_res_v82_135
    );
  U_DATAPATH_U_ALU_Mmux_res_v84 : LUT5
    generic map(
      INIT => X"F5F1F5F0"
    )
    port map (
      I0 => s_alu_op(2),
      I1 => s_alu_op(3),
      I2 => U_DATAPATH_U_ALU_Mmux_res_v8,
      I3 => U_DATAPATH_U_ALU_Mmux_res_v81_134,
      I4 => U_DATAPATH_U_ALU_Mmux_res_v82_135,
      O => U_DATAPATH_s_alu_out(4)
    );
  U_DATAPATH_U_ALU_Mmux_res_v61 : LUT6
    generic map(
      INIT => X"00006AAAAAA15555"
    )
    port map (
      I0 => U_DATAPATH_U_REG_A_q(3),
      I1 => U_DATAPATH_U_REG_A_q(2),
      I2 => U_DATAPATH_U_REG_A_q(1),
      I3 => U_DATAPATH_U_REG_A_q(0),
      I4 => s_alu_op(1),
      I5 => s_alu_op(0),
      O => U_DATAPATH_U_ALU_Mmux_res_v6
    );
  U_DATAPATH_U_ALU_Mmux_res_v62 : LUT6
    generic map(
      INIT => X"FFFF400040004000"
    )
    port map (
      I0 => s_alu_op(0),
      I1 => U_DATAPATH_U_REG_A_q(2),
      I2 => U_DATAPATH_U_REG_A_q(3),
      I3 => s_alu_op(1),
      I4 => s_alu_op(3),
      I5 => U_DATAPATH_U_ALU_Mmux_res_v6,
      O => U_DATAPATH_U_ALU_Mmux_res_v61_137
    );
  U_DATAPATH_U_ALU_Mmux_res_v64 : LUT6
    generic map(
      INIT => X"FFAAF0F0AA00CCCC"
    )
    port map (
      I0 => U_DATAPATH_U_REG_A_q(3),
      I1 => U_DATAPATH_U_REG_A_q(2),
      I2 => U_DATAPATH_U_REG_A_q(4),
      I3 => Dout_3_OBUF_25,
      I4 => s_alu_op(2),
      I5 => s_alu_op(0),
      O => U_DATAPATH_U_ALU_Mmux_res_v63_139
    );
  U_DATAPATH_U_ALU_Mmux_res_v65 : LUT6
    generic map(
      INIT => X"5D555D550D010C00"
    )
    port map (
      I0 => s_alu_op(2),
      I1 => s_alu_op(1),
      I2 => s_alu_op(3),
      I3 => U_DATAPATH_U_ALU_Mmux_res_v63_139,
      I4 => U_DATAPATH_U_ALU_Mmux_res_v62_138,
      I5 => U_DATAPATH_U_ALU_Mmux_res_v61_137,
      O => U_DATAPATH_s_alu_out(3)
    );
  U_DATAPATH_U_ALU_Mmux_res_v143 : LUT5
    generic map(
      INIT => X"19491343"
    )
    port map (
      I0 => U_CTRL_Mmux_alu_op21_186,
      I1 => U_DATAPATH_U_REG_A_q(7),
      I2 => U_CTRL_Mmux_alu_op11_187,
      I3 => U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_9_OUT_cy_6_Q,
      I4 => U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_11_OUT_8_0_cy_6_Q,
      O => U_DATAPATH_U_ALU_Mmux_res_v142_141
    );
  U_DATAPATH_U_ALU_A_7_B_7_LessThan_3_o1_SW0 : LUT4
    generic map(
      INIT => X"08CE"
    )
    port map (
      I0 => U_DATAPATH_U_REG_A_q(3),
      I1 => U_DATAPATH_U_REG_A_q(4),
      I2 => Dout_3_OBUF_25,
      I3 => Dout_4_OBUF_24,
      O => N4
    );
  U_DATAPATH_U_ALU_A_7_B_7_LessThan_3_o1_SW1 : LUT4
    generic map(
      INIT => X"8CEF"
    )
    port map (
      I0 => U_DATAPATH_U_REG_A_q(3),
      I1 => U_DATAPATH_U_REG_A_q(4),
      I2 => Dout_3_OBUF_25,
      I3 => Dout_4_OBUF_24,
      O => N5
    );
  U_DATAPATH_U_ALU_B_7_A_7_equal_5_o81 : LUT6
    generic map(
      INIT => X"8008400420021001"
    )
    port map (
      I0 => U_DATAPATH_U_REG_A_q(6),
      I1 => U_DATAPATH_U_REG_A_q(4),
      I2 => U_DATAPATH_U_REG_A_q(5),
      I3 => Dout_5_OBUF_23,
      I4 => Dout_6_OBUF_22,
      I5 => Dout_4_OBUF_24,
      O => U_DATAPATH_U_ALU_B_7_A_7_equal_5_o81_144
    );
  U_DATAPATH_U_ALU_B_7_A_7_equal_5_o82 : LUT6
    generic map(
      INIT => X"8020080240100401"
    )
    port map (
      I0 => U_DATAPATH_U_REG_A_q(3),
      I1 => U_DATAPATH_U_REG_A_q(1),
      I2 => U_DATAPATH_U_REG_A_q(2),
      I3 => Dout_1_OBUF_27,
      I4 => Dout_2_OBUF_26,
      I5 => Dout_3_OBUF_25,
      O => U_DATAPATH_U_ALU_B_7_A_7_equal_5_o82_145
    );
  U_DATAPATH_U_ALU_Mmux_carry_v11 : LUT6
    generic map(
      INIT => X"2000200800000008"
    )
    port map (
      I0 => s_alu_op(3),
      I1 => s_alu_op(1),
      I2 => s_alu_op(0),
      I3 => U_DATAPATH_U_REG_A_q(7),
      I4 => U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_11_OUT_8_0_cy_6_Q,
      I5 => U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_9_OUT_cy_6_Q,
      O => U_DATAPATH_U_ALU_Mmux_carry_v1
    );
  U_DATAPATH_U_ALU_Mmux_carry_v12 : LUT6
    generic map(
      INIT => X"FD75B931EC64A820"
    )
    port map (
      I0 => s_alu_op(0),
      I1 => s_alu_op(1),
      I2 => U_DATAPATH_U_ALU_GND_10_o_GND_10_o_sub_2_OUT(8),
      I3 => U_DATAPATH_U_REG_A_q(0),
      I4 => U_DATAPATH_U_REG_A_q(7),
      I5 => U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_0_OUT_cy(7),
      O => U_DATAPATH_U_ALU_Mmux_carry_v11_147
    );
  U_DATAPATH_U_ALU_flag_zero_SW0 : LUT3
    generic map(
      INIT => X"FE"
    )
    port map (
      I0 => U_DATAPATH_s_alu_out(3),
      I1 => U_DATAPATH_s_alu_out(2),
      I2 => U_DATAPATH_s_alu_out(1),
      O => N9
    );
  U_DATAPATH_U_ALU_flag_zero : LUT6
    generic map(
      INIT => X"0000000000000001"
    )
    port map (
      I0 => U_DATAPATH_s_alu_out(0),
      I1 => U_DATAPATH_s_alu_out(7),
      I2 => U_DATAPATH_s_alu_out(6),
      I3 => U_DATAPATH_s_alu_out(5),
      I4 => U_DATAPATH_s_alu_out(4),
      I5 => N9,
      O => flag_zero_OBUF_29
    );
  opcode_3_IBUF : IBUF
    port map (
      I => opcode(3),
      O => opcode_3_IBUF_0
    );
  opcode_2_IBUF : IBUF
    port map (
      I => opcode(2),
      O => opcode_2_IBUF_1
    );
  opcode_1_IBUF : IBUF
    port map (
      I => opcode(1),
      O => opcode_1_IBUF_2
    );
  opcode_0_IBUF : IBUF
    port map (
      I => opcode(0),
      O => opcode_0_IBUF_3
    );
  Addr1_2_IBUF : IBUF
    port map (
      I => Addr1(2),
      O => Addr1_2_IBUF_4
    );
  Addr1_1_IBUF : IBUF
    port map (
      I => Addr1(1),
      O => Addr1_1_IBUF_5
    );
  Addr1_0_IBUF : IBUF
    port map (
      I => Addr1(0),
      O => Addr1_0_IBUF_6
    );
  Addr2_2_IBUF : IBUF
    port map (
      I => Addr2(2),
      O => Addr2_2_IBUF_7
    );
  Addr2_1_IBUF : IBUF
    port map (
      I => Addr2(1),
      O => Addr2_1_IBUF_8
    );
  Addr2_0_IBUF : IBUF
    port map (
      I => Addr2(0),
      O => Addr2_0_IBUF_9
    );
  Addr3_2_IBUF : IBUF
    port map (
      I => Addr3(2),
      O => Addr3_2_IBUF_10
    );
  Addr3_1_IBUF : IBUF
    port map (
      I => Addr3(1),
      O => Addr3_1_IBUF_11
    );
  Addr3_0_IBUF : IBUF
    port map (
      I => Addr3(0),
      O => Addr3_0_IBUF_12
    );
  rst_IBUF : IBUF
    port map (
      I => rst,
      O => rst_IBUF_14
    );
  ena_IBUF : IBUF
    port map (
      I => ena,
      O => ena_IBUF_15
    );
  Dout_7_OBUF : OBUF
    port map (
      I => Dout_7_OBUF_21,
      O => Dout(7)
    );
  Dout_6_OBUF : OBUF
    port map (
      I => Dout_6_OBUF_22,
      O => Dout(6)
    );
  Dout_5_OBUF : OBUF
    port map (
      I => Dout_5_OBUF_23,
      O => Dout(5)
    );
  Dout_4_OBUF : OBUF
    port map (
      I => Dout_4_OBUF_24,
      O => Dout(4)
    );
  Dout_3_OBUF : OBUF
    port map (
      I => Dout_3_OBUF_25,
      O => Dout(3)
    );
  Dout_2_OBUF : OBUF
    port map (
      I => Dout_2_OBUF_26,
      O => Dout(2)
    );
  Dout_1_OBUF : OBUF
    port map (
      I => Dout_1_OBUF_27,
      O => Dout(1)
    );
  Dout_0_OBUF : OBUF
    port map (
      I => Dout_0_OBUF_28,
      O => Dout(0)
    );
  flag_zero_OBUF : OBUF
    port map (
      I => flag_zero_OBUF_29,
      O => flag_zero
    );
  flag_sign_OBUF : OBUF
    port map (
      I => U_DATAPATH_s_alu_out(7),
      O => flag_sign
    );
  flag_carry_OBUF : OBUF
    port map (
      I => flag_carry_OBUF_30,
      O => flag_carry
    );
  flag_ovf_OBUF : OBUF
    port map (
      I => flag_ovf_OBUF_31,
      O => flag_ovf
    );
  U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_lut_7_1 : LUT2
    generic map(
      INIT => X"9"
    )
    port map (
      I0 => U_DATAPATH_U_REG_A_q(7),
      I1 => Dout_7_OBUF_21,
      O => U_DATAPATH_U_ALU_Msub_GND_10_o_GND_10_o_sub_2_OUT_8_0_lut_7_Q
    );
  U_DATAPATH_U_ALU_A_7_B_7_LessThan_3_o1_SW2 : LUT6
    generic map(
      INIT => X"AA2A2202FFBFBBAB"
    )
    port map (
      I0 => U_DATAPATH_U_REG_A_q(7),
      I1 => U_DATAPATH_U_REG_A_q(6),
      I2 => U_DATAPATH_U_REG_A_q(5),
      I3 => Dout_5_OBUF_23,
      I4 => Dout_6_OBUF_22,
      I5 => Dout_7_OBUF_21,
      O => N11
    );
  U_DATAPATH_U_ALU_A_7_B_7_LessThan_3_o1_SW3 : LUT6
    generic map(
      INIT => X"2A220200BFBBABAA"
    )
    port map (
      I0 => U_DATAPATH_U_REG_A_q(7),
      I1 => U_DATAPATH_U_REG_A_q(6),
      I2 => U_DATAPATH_U_REG_A_q(5),
      I3 => Dout_5_OBUF_23,
      I4 => Dout_6_OBUF_22,
      I5 => Dout_7_OBUF_21,
      O => N12
    );
  U_DATAPATH_U_ALU_A_7_B_7_LessThan_3_o21 : LUT5
    generic map(
      INIT => X"00E41BFF"
    )
    port map (
      I0 => U_DATAPATH_U_ALU_A_7_B_7_LessThan_3_o1,
      I1 => N4,
      I2 => N5,
      I3 => N12,
      I4 => N11,
      O => U_DATAPATH_U_ALU_A_7_B_7_LessThan_3_o
    );
  U_DATAPATH_U_ALU_op_3_1 : LUT6
    generic map(
      INIT => X"0100010F01F001FF"
    )
    port map (
      I0 => U_DATAPATH_U_REG_A_q(0),
      I1 => N14,
      I2 => s_alu_op(2),
      I3 => s_alu_op(3),
      I4 => U_DATAPATH_U_ALU_Mmux_res_v_7_61,
      I5 => U_DATAPATH_U_ALU_Mmux_res_v_6_60,
      O => U_DATAPATH_s_alu_out(0)
    );
  U_DATAPATH_U_ALU_Mmux_res_v145 : LUT6
    generic map(
      INIT => X"FF27FF00FFFFFFD8"
    )
    port map (
      I0 => s_alu_op(0),
      I1 => U_DATAPATH_U_ALU_GND_10_o_GND_10_o_sub_2_OUT(7),
      I2 => U_DATAPATH_U_ALU_GND_10_o_GND_10_o_add_0_OUT(7),
      I3 => U_DATAPATH_U_ALU_Mmux_res_v141,
      I4 => N16,
      I5 => N17,
      O => U_DATAPATH_s_alu_out(7)
    );
  U_DATAPATH_U_ALU_Mmux_res_v63 : LUT5
    generic map(
      INIT => X"FF54AB00"
    )
    port map (
      I0 => opcode_0_IBUF_3,
      I1 => U_CTRL_current_state_FSM_FFd2_35,
      I2 => U_CTRL_current_state_FSM_FFd1_36,
      I3 => U_DATAPATH_U_ALU_GND_10_o_GND_10_o_sub_2_OUT(3),
      I4 => U_DATAPATH_U_ALU_GND_10_o_GND_10_o_add_0_OUT(3),
      O => U_DATAPATH_U_ALU_Mmux_res_v62_138
    );
  U_DATAPATH_U_ALU_Mmux_res_v_6_SW0 : LUT4
    generic map(
      INIT => X"6FFF"
    )
    port map (
      I0 => U_DATAPATH_U_REG_A_q(7),
      I1 => Dout_7_OBUF_21,
      I2 => U_DATAPATH_U_ALU_B_7_A_7_equal_5_o82_145,
      I3 => U_DATAPATH_U_ALU_B_7_A_7_equal_5_o81_144,
      O => N22
    );
  U_DATAPATH_U_ALU_Mmux_res_v_6 : LUT6
    generic map(
      INIT => X"1F7016701F7F167F"
    )
    port map (
      I0 => U_DATAPATH_U_REG_A_q(0),
      I1 => Dout_0_OBUF_28,
      I2 => s_alu_op(1),
      I3 => s_alu_op(0),
      I4 => N22,
      I5 => U_DATAPATH_U_ALU_A_7_B_7_LessThan_3_o,
      O => U_DATAPATH_U_ALU_Mmux_res_v_6_60
    );
  U_DATAPATH_U_ALU_Mmux_res_v121 : LUT6
    generic map(
      INIT => X"4000400040000000"
    )
    port map (
      I0 => opcode_0_IBUF_3,
      I1 => U_DATAPATH_U_REG_A_q(6),
      I2 => U_DATAPATH_U_REG_A_q(5),
      I3 => opcode_1_IBUF_2,
      I4 => U_CTRL_current_state_FSM_FFd2_35,
      I5 => U_CTRL_current_state_FSM_FFd1_36,
      O => U_DATAPATH_U_ALU_Mmux_res_v12
    );
  U_DATAPATH_U_ALU_Mmux_res_v124 : LUT6
    generic map(
      INIT => X"FFABFFABFFABFF00"
    )
    port map (
      I0 => opcode_3_IBUF_0,
      I1 => U_CTRL_current_state_FSM_FFd2_35,
      I2 => U_CTRL_current_state_FSM_FFd1_36,
      I3 => U_DATAPATH_U_ALU_Mmux_res_v12,
      I4 => U_DATAPATH_U_ALU_Mmux_res_v122_119,
      I5 => U_DATAPATH_U_ALU_Mmux_res_v121_118,
      O => U_DATAPATH_U_ALU_Mmux_res_v123_120
    );
  U_DATAPATH_U_ALU_Mmux_res_v144_SW0 : LUT5
    generic map(
      INIT => X"44400000"
    )
    port map (
      I0 => opcode_2_IBUF_1,
      I1 => opcode_3_IBUF_0,
      I2 => U_CTRL_current_state_FSM_FFd2_35,
      I3 => U_CTRL_current_state_FSM_FFd1_36,
      I4 => U_DATAPATH_U_ALU_Mmux_res_v142_141,
      O => N16
    );
  U_DATAPATH_U_ALU_Mmux_res_v144_SW1 : LUT6
    generic map(
      INIT => X"CECECEFFFEFEFEFF"
    )
    port map (
      I0 => opcode_1_IBUF_2,
      I1 => opcode_2_IBUF_1,
      I2 => opcode_3_IBUF_0,
      I3 => U_CTRL_current_state_FSM_FFd2_35,
      I4 => U_CTRL_current_state_FSM_FFd1_36,
      I5 => U_DATAPATH_U_ALU_Mmux_res_v142_141,
      O => N17
    );
  U_DATAPATH_U_ALU_Mmux_ovf_v1 : LUT6
    generic map(
      INIT => X"1001104004010440"
    )
    port map (
      I0 => N7,
      I1 => U_DATAPATH_U_REG_A_q(7),
      I2 => Dout_7_OBUF_21,
      I3 => s_alu_op(0),
      I4 => U_DATAPATH_U_ALU_GND_10_o_GND_10_o_add_0_OUT(7),
      I5 => U_DATAPATH_U_ALU_GND_10_o_GND_10_o_sub_2_OUT(7),
      O => flag_ovf_OBUF_31
    );
  U_DATAPATH_U_ALU_Mmux_res_v_5_f7_SW0 : LUT4
    generic map(
      INIT => X"F111"
    )
    port map (
      I0 => U_CTRL_current_state_FSM_FFd1_36,
      I1 => U_CTRL_current_state_FSM_FFd2_35,
      I2 => opcode_1_IBUF_2,
      I3 => opcode_0_IBUF_3,
      O => N14
    );
  U_DATAPATH_U_ALU_Mmux_res_v42 : LUT6
    generic map(
      INIT => X"00FFF10EF10EF10E"
    )
    port map (
      I0 => U_CTRL_current_state_FSM_FFd1_36,
      I1 => U_CTRL_current_state_FSM_FFd2_35,
      I2 => opcode_0_IBUF_3,
      I3 => U_DATAPATH_U_REG_A_q(2),
      I4 => U_DATAPATH_U_REG_A_q(0),
      I5 => U_DATAPATH_U_REG_A_q(1),
      O => U_DATAPATH_U_ALU_Mmux_res_v41_127
    );
  U_DATAPATH_U_ALU_Mmux_res_v102 : LUT6
    generic map(
      INIT => X"00FFF10EF10EF10E"
    )
    port map (
      I0 => U_CTRL_current_state_FSM_FFd1_36,
      I1 => U_CTRL_current_state_FSM_FFd2_35,
      I2 => opcode_0_IBUF_3,
      I3 => U_DATAPATH_U_REG_A_q(5),
      I4 => U_DATAPATH_U_REG_A_q(4),
      I5 => U_DATAPATH_U_ALU_Madd_GND_10_o_GND_10_o_add_9_OUT_cy_3_Q,
      O => U_DATAPATH_U_ALU_Mmux_res_v101_123
    );
  U_DATAPATH_U_ALU_Mmux_carry_v13 : LUT6
    generic map(
      INIT => X"0E0E0E0E00000E00"
    )
    port map (
      I0 => U_CTRL_current_state_FSM_FFd1_36,
      I1 => U_CTRL_current_state_FSM_FFd2_35,
      I2 => opcode_2_IBUF_1,
      I3 => U_DATAPATH_U_ALU_Mmux_carry_v11_147,
      I4 => opcode_3_IBUF_0,
      I5 => U_DATAPATH_U_ALU_Mmux_carry_v1,
      O => flag_carry_OBUF_30
    );
  U_DATAPATH_U_ALU_Mmux_res_v142_SW0 : LUT5
    generic map(
      INIT => X"46576E7F"
    )
    port map (
      I0 => opcode_2_IBUF_1,
      I1 => opcode_0_IBUF_3,
      I2 => U_DATAPATH_U_REG_A_q(7),
      I3 => U_DATAPATH_U_REG_A_q(6),
      I4 => Dout_7_OBUF_21,
      O => N24
    );
  U_DATAPATH_U_ALU_Mmux_res_v142 : LUT5
    generic map(
      INIT => X"00004440"
    )
    port map (
      I0 => opcode_3_IBUF_0,
      I1 => opcode_1_IBUF_2,
      I2 => U_CTRL_current_state_FSM_FFd2_35,
      I3 => U_CTRL_current_state_FSM_FFd1_36,
      I4 => N24,
      O => U_DATAPATH_U_ALU_Mmux_res_v141
    );
  U_DATAPATH_U_ALU_Mmux_ovf_v1_SW0 : LUT5
    generic map(
      INIT => X"FEFEFEFF"
    )
    port map (
      I0 => opcode_1_IBUF_2,
      I1 => opcode_3_IBUF_0,
      I2 => opcode_2_IBUF_1,
      I3 => U_CTRL_current_state_FSM_FFd1_36,
      I4 => U_CTRL_current_state_FSM_FFd2_35,
      O => N7
    );
  U_CTRL_Mmux_alu_op21_1 : LUT3
    generic map(
      INIT => X"AB"
    )
    port map (
      I0 => opcode_1_IBUF_2,
      I1 => U_CTRL_current_state_FSM_FFd2_35,
      I2 => U_CTRL_current_state_FSM_FFd1_36,
      O => U_CTRL_Mmux_alu_op21_186
    );
  U_CTRL_Mmux_alu_op11_1 : LUT3
    generic map(
      INIT => X"AB"
    )
    port map (
      I0 => opcode_0_IBUF_3,
      I1 => U_CTRL_current_state_FSM_FFd2_35,
      I2 => U_CTRL_current_state_FSM_FFd1_36,
      O => U_CTRL_Mmux_alu_op11_187
    );
  clk_BUFGP : BUFGP
    port map (
      I => clk,
      O => clk_BUFGP_13
    );
  U_DATAPATH_U_ALU_Mmux_res_v127 : MUXF7
    port map (
      I0 => N26,
      I1 => N27,
      S => s_alu_op(1),
      O => U_DATAPATH_s_alu_out(6)
    );
  U_DATAPATH_U_ALU_Mmux_res_v127_F : LUT6
    generic map(
      INIT => X"5555555510111000"
    )
    port map (
      I0 => s_alu_op(2),
      I1 => s_alu_op(3),
      I2 => U_DATAPATH_U_ALU_GND_10_o_GND_10_o_sub_2_OUT(6),
      I3 => s_alu_op(0),
      I4 => U_DATAPATH_U_ALU_GND_10_o_GND_10_o_add_0_OUT(6),
      I5 => U_DATAPATH_U_ALU_Mmux_res_v123_120,
      O => N26
    );
  U_DATAPATH_U_ALU_Mmux_res_v127_G : LUT4
    generic map(
      INIT => X"2F22"
    )
    port map (
      I0 => U_DATAPATH_U_ALU_Mmux_res_v125,
      I1 => s_alu_op(3),
      I2 => s_alu_op(2),
      I3 => U_DATAPATH_U_ALU_Mmux_res_v123_120,
      O => N27
    );
  U_DATAPATH_U_BRAM : mbram_model
    port map (
      clka => clk_BUFGP_13,
      wea(0) => U_CTRL_current_state_FSM_FFd1_36,
      addra(2) => U_DATAPATH_s_ram_addr(2),
      addra(1) => U_DATAPATH_s_ram_addr(1),
      addra(0) => U_DATAPATH_s_ram_addr(0),
      dina(7) => U_DATAPATH_s_alu_out(7),
      dina(6) => U_DATAPATH_s_alu_out(6),
      dina(5) => U_DATAPATH_s_alu_out(5),
      dina(4) => U_DATAPATH_s_alu_out(4),
      dina(3) => U_DATAPATH_s_alu_out(3),
      dina(2) => U_DATAPATH_s_alu_out(2),
      dina(1) => U_DATAPATH_s_alu_out(1),
      dina(0) => U_DATAPATH_s_alu_out(0),
      douta(7) => Dout_7_OBUF_21,
      douta(6) => Dout_6_OBUF_22,
      douta(5) => Dout_5_OBUF_23,
      douta(4) => Dout_4_OBUF_24,
      douta(3) => Dout_3_OBUF_25,
      douta(2) => Dout_2_OBUF_26,
      douta(1) => Dout_1_OBUF_27,
      douta(0) => Dout_0_OBUF_28
    );

end Structure;

-- synthesis translate_on
