-- Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2021.1 (lin64) Build 3247384 Thu Jun 10 19:36:07 MDT 2021
-- Date        : Thu Nov  5 13:51:50 2026
-- Host        : kenny-ThinkPad-T480s running 64-bit Linux Mint 22.1
-- Command     : write_vhdl -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
--               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ design_1_pid_reexpanded_wrapp_0_2_sim_netlist.vhdl
-- Design      : design_1_pid_reexpanded_wrapp_0_2
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_initial_math is
  port (
    angle_out_0 : out STD_LOGIC_VECTOR ( 31 downto 0 );
    angle_0 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    sys_clk : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_initial_math;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_initial_math is
begin
\saved_angle_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => angle_0(0),
      Q => angle_out_0(0),
      R => '0'
    );
\saved_angle_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => angle_0(10),
      Q => angle_out_0(10),
      R => '0'
    );
\saved_angle_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => angle_0(11),
      Q => angle_out_0(11),
      R => '0'
    );
\saved_angle_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => angle_0(12),
      Q => angle_out_0(12),
      R => '0'
    );
\saved_angle_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => angle_0(13),
      Q => angle_out_0(13),
      R => '0'
    );
\saved_angle_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => angle_0(14),
      Q => angle_out_0(14),
      R => '0'
    );
\saved_angle_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => angle_0(15),
      Q => angle_out_0(15),
      R => '0'
    );
\saved_angle_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => angle_0(16),
      Q => angle_out_0(16),
      R => '0'
    );
\saved_angle_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => angle_0(17),
      Q => angle_out_0(17),
      R => '0'
    );
\saved_angle_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => angle_0(18),
      Q => angle_out_0(18),
      R => '0'
    );
\saved_angle_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => angle_0(19),
      Q => angle_out_0(19),
      R => '0'
    );
\saved_angle_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => angle_0(1),
      Q => angle_out_0(1),
      R => '0'
    );
\saved_angle_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => angle_0(20),
      Q => angle_out_0(20),
      R => '0'
    );
\saved_angle_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => angle_0(21),
      Q => angle_out_0(21),
      R => '0'
    );
\saved_angle_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => angle_0(22),
      Q => angle_out_0(22),
      R => '0'
    );
\saved_angle_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => angle_0(23),
      Q => angle_out_0(23),
      R => '0'
    );
\saved_angle_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => angle_0(24),
      Q => angle_out_0(24),
      R => '0'
    );
\saved_angle_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => angle_0(25),
      Q => angle_out_0(25),
      R => '0'
    );
\saved_angle_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => angle_0(26),
      Q => angle_out_0(26),
      R => '0'
    );
\saved_angle_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => angle_0(27),
      Q => angle_out_0(27),
      R => '0'
    );
\saved_angle_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => angle_0(28),
      Q => angle_out_0(28),
      R => '0'
    );
\saved_angle_reg[29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => angle_0(29),
      Q => angle_out_0(29),
      R => '0'
    );
\saved_angle_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => angle_0(2),
      Q => angle_out_0(2),
      R => '0'
    );
\saved_angle_reg[30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => angle_0(30),
      Q => angle_out_0(30),
      R => '0'
    );
\saved_angle_reg[31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => angle_0(31),
      Q => angle_out_0(31),
      R => '0'
    );
\saved_angle_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => angle_0(3),
      Q => angle_out_0(3),
      R => '0'
    );
\saved_angle_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => angle_0(4),
      Q => angle_out_0(4),
      R => '0'
    );
\saved_angle_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => angle_0(5),
      Q => angle_out_0(5),
      R => '0'
    );
\saved_angle_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => angle_0(6),
      Q => angle_out_0(6),
      R => '0'
    );
\saved_angle_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => angle_0(7),
      Q => angle_out_0(7),
      R => '0'
    );
\saved_angle_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => angle_0(8),
      Q => angle_out_0(8),
      R => '0'
    );
\saved_angle_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => angle_0(9),
      Q => angle_out_0(9),
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_pid_reexpanded_initial_math_0_0 is
  port (
    angle_out_0 : out STD_LOGIC_VECTOR ( 31 downto 0 );
    angle_0 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    sys_clk : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_pid_reexpanded_initial_math_0_0;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_pid_reexpanded_initial_math_0_0 is
begin
inst: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_initial_math
     port map (
      angle_0(31 downto 0) => angle_0(31 downto 0),
      angle_out_0(31 downto 0) => angle_out_0(31 downto 0),
      sys_clk(0) => sys_clk(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_pid_reexpanded is
  port (
    angle_out_0 : out STD_LOGIC_VECTOR ( 31 downto 0 );
    angle_0 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    sys_clk : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_pid_reexpanded;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_pid_reexpanded is
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of initial_math_0 : label is "initial_math,Vivado 2021.1";
begin
initial_math_0: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_pid_reexpanded_initial_math_0_0
     port map (
      angle_0(31 downto 0) => angle_0(31 downto 0),
      angle_out_0(31 downto 0) => angle_out_0(31 downto 0),
      sys_clk(0) => sys_clk(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_pid_reexpanded_wrapper is
  port (
    angle_out_0 : out STD_LOGIC_VECTOR ( 31 downto 0 );
    angle_0 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    sys_clk : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_pid_reexpanded_wrapper;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_pid_reexpanded_wrapper is
begin
pid_reexpanded_i: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_pid_reexpanded
     port map (
      angle_0(31 downto 0) => angle_0(31 downto 0),
      angle_out_0(31 downto 0) => angle_out_0(31 downto 0),
      sys_clk(0) => sys_clk(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  port (
    angle_0 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    angle_out_0 : out STD_LOGIC_VECTOR ( 31 downto 0 );
    kd_in_0 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    ki_in_0 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    kp_in_0 : in STD_LOGIC_VECTOR ( 11 downto 0 );
    new_target_angle_available_0 : in STD_LOGIC_VECTOR ( 0 to 0 );
    new_velocity_available_0 : out STD_LOGIC_VECTOR ( 0 to 0 );
    output_velocity_0 : out STD_LOGIC_VECTOR ( 31 downto 0 );
    ps_ready_0 : in STD_LOGIC;
    sys_clk : in STD_LOGIC_VECTOR ( 0 to 0 );
    target_angle_0 : in STD_LOGIC_VECTOR ( 31 downto 0 )
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "design_1_pid_reexpanded_wrapp_0_2,pid_reexpanded_wrapper,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "package_project";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "pid_reexpanded_wrapper,Vivado 2021.1";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  signal \<const0>\ : STD_LOGIC;
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of sys_clk : signal is "xilinx.com:signal:clock:1.0 sys_clk CLK";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of sys_clk : signal is "XIL_INTERFACENAME sys_clk, FREQ_HZ 50000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, INSERT_VIP 0";
begin
  new_velocity_available_0(0) <= \<const0>\;
  output_velocity_0(31) <= \<const0>\;
  output_velocity_0(30) <= \<const0>\;
  output_velocity_0(29) <= \<const0>\;
  output_velocity_0(28) <= \<const0>\;
  output_velocity_0(27) <= \<const0>\;
  output_velocity_0(26) <= \<const0>\;
  output_velocity_0(25) <= \<const0>\;
  output_velocity_0(24) <= \<const0>\;
  output_velocity_0(23) <= \<const0>\;
  output_velocity_0(22) <= \<const0>\;
  output_velocity_0(21) <= \<const0>\;
  output_velocity_0(20) <= \<const0>\;
  output_velocity_0(19) <= \<const0>\;
  output_velocity_0(18) <= \<const0>\;
  output_velocity_0(17) <= \<const0>\;
  output_velocity_0(16) <= \<const0>\;
  output_velocity_0(15) <= \<const0>\;
  output_velocity_0(14) <= \<const0>\;
  output_velocity_0(13) <= \<const0>\;
  output_velocity_0(12) <= \<const0>\;
  output_velocity_0(11) <= \<const0>\;
  output_velocity_0(10) <= \<const0>\;
  output_velocity_0(9) <= \<const0>\;
  output_velocity_0(8) <= \<const0>\;
  output_velocity_0(7) <= \<const0>\;
  output_velocity_0(6) <= \<const0>\;
  output_velocity_0(5) <= \<const0>\;
  output_velocity_0(4) <= \<const0>\;
  output_velocity_0(3) <= \<const0>\;
  output_velocity_0(2) <= \<const0>\;
  output_velocity_0(1) <= \<const0>\;
  output_velocity_0(0) <= \<const0>\;
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
inst: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_pid_reexpanded_wrapper
     port map (
      angle_0(31 downto 0) => angle_0(31 downto 0),
      angle_out_0(31 downto 0) => angle_out_0(31 downto 0),
      sys_clk(0) => sys_clk(0)
    );
end STRUCTURE;
