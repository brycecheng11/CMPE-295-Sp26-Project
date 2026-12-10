-- Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2021.1 (lin64) Build 3247384 Thu Jun 10 19:36:07 MDT 2021
-- Date        : Tue Nov 10 11:39:17 2026
-- Host        : kenny-ThinkPad-T480s running 64-bit Linux Mint 22.1
-- Command     : write_vhdl -force -mode synth_stub -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
--               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ design_1_pid_expand_time_wrap_0_0_stub.vhdl
-- Design      : design_1_pid_expand_time_wrap_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  Port ( 
    angle_0 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    d_term_0 : out STD_LOGIC_VECTOR ( 31 downto 0 );
    i_term_0 : out STD_LOGIC_VECTOR ( 31 downto 0 );
    kd_in_0 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    ki_in_0 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    kp_in_0 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    new_target_angle_available_0 : in STD_LOGIC;
    new_velocity_available_0 : out STD_LOGIC;
    output_velocity_0 : out STD_LOGIC_VECTOR ( 31 downto 0 );
    p_term_0 : out STD_LOGIC_VECTOR ( 31 downto 0 );
    ps_ready_0 : in STD_LOGIC;
    sys_clk : in STD_LOGIC;
    target_angle_0 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    timestamp_new_0 : in STD_LOGIC_VECTOR ( 31 downto 0 )
  );

end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix;

architecture stub of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "angle_0[31:0],d_term_0[31:0],i_term_0[31:0],kd_in_0[11:0],ki_in_0[11:0],kp_in_0[11:0],new_target_angle_available_0,new_velocity_available_0,output_velocity_0[31:0],p_term_0[31:0],ps_ready_0,sys_clk,target_angle_0[31:0],timestamp_new_0[31:0]";
attribute X_CORE_INFO : string;
attribute X_CORE_INFO of stub : architecture is "pid_expand_time_wrapper,Vivado 2021.1";
begin
end;
