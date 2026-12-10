-- Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2021.1 (lin64) Build 3247384 Thu Jun 10 19:36:07 MDT 2021
-- Date        : Sun Nov  8 14:29:41 2026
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
    D : out STD_LOGIC_VECTOR ( 31 downto 0 );
    p_0_in : out STD_LOGIC_VECTOR ( 26 downto 0 );
    Q : out STD_LOGIC_VECTOR ( 30 downto 0 );
    E : out STD_LOGIC_VECTOR ( 0 to 0 );
    SR : out STD_LOGIC_VECTOR ( 0 to 0 );
    angle_out_0 : out STD_LOGIC_VECTOR ( 31 downto 0 );
    \saved_target_angle_reg[30]_0\ : out STD_LOGIC_VECTOR ( 31 downto 0 );
    \integral_reg[31]_0\ : out STD_LOGIC_VECTOR ( 31 downto 0 );
    DI : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \integral_reg[7]_0\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \integral_reg[7]_1\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \integral_reg[11]_0\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \integral_reg[11]_1\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \integral_reg[15]_0\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \integral_reg[15]_1\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \integral_reg[19]_0\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \integral_reg[19]_1\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \integral_reg[23]_0\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \integral_reg[23]_1\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \integral_reg[27]_0\ : in STD_LOGIC_VECTOR ( 1 downto 0 );
    \integral_reg[27]_1\ : in STD_LOGIC_VECTOR ( 1 downto 0 );
    \integral_reg[31]_1\ : in STD_LOGIC_VECTOR ( 2 downto 0 );
    \integral_reg[31]_2\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    sys_clk : in STD_LOGIC_VECTOR ( 0 to 0 );
    new_target_angle_available_0 : in STD_LOGIC_VECTOR ( 0 to 0 );
    angle_0 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    d_term_interim_reg : in STD_LOGIC_VECTOR ( 26 downto 0 );
    \integral_reg[27]_2\ : in STD_LOGIC;
    target_angle_0 : in STD_LOGIC_VECTOR ( 31 downto 0 )
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_initial_math;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_initial_math is
  signal \^d\ : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \^e\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \^q\ : STD_LOGIC_VECTOR ( 30 downto 0 );
  signal \^sr\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal clock_count : STD_LOGIC;
  signal clock_count_i_1_n_0 : STD_LOGIC;
  signal \derivative1_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \derivative1_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \derivative1_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \derivative1_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \derivative1_carry__0_n_0\ : STD_LOGIC;
  signal \derivative1_carry__0_n_1\ : STD_LOGIC;
  signal \derivative1_carry__0_n_2\ : STD_LOGIC;
  signal \derivative1_carry__0_n_3\ : STD_LOGIC;
  signal \derivative1_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \derivative1_carry__1_i_2_n_0\ : STD_LOGIC;
  signal \derivative1_carry__1_i_3_n_0\ : STD_LOGIC;
  signal \derivative1_carry__1_i_4_n_0\ : STD_LOGIC;
  signal \derivative1_carry__1_n_0\ : STD_LOGIC;
  signal \derivative1_carry__1_n_1\ : STD_LOGIC;
  signal \derivative1_carry__1_n_2\ : STD_LOGIC;
  signal \derivative1_carry__1_n_3\ : STD_LOGIC;
  signal \derivative1_carry__2_i_1_n_0\ : STD_LOGIC;
  signal \derivative1_carry__2_i_2_n_0\ : STD_LOGIC;
  signal \derivative1_carry__2_i_3_n_0\ : STD_LOGIC;
  signal \derivative1_carry__2_i_4_n_0\ : STD_LOGIC;
  signal \derivative1_carry__2_n_0\ : STD_LOGIC;
  signal \derivative1_carry__2_n_1\ : STD_LOGIC;
  signal \derivative1_carry__2_n_2\ : STD_LOGIC;
  signal \derivative1_carry__2_n_3\ : STD_LOGIC;
  signal \derivative1_carry__3_i_1_n_0\ : STD_LOGIC;
  signal \derivative1_carry__3_i_2_n_0\ : STD_LOGIC;
  signal \derivative1_carry__3_i_3_n_0\ : STD_LOGIC;
  signal \derivative1_carry__3_i_4_n_0\ : STD_LOGIC;
  signal \derivative1_carry__3_n_0\ : STD_LOGIC;
  signal \derivative1_carry__3_n_1\ : STD_LOGIC;
  signal \derivative1_carry__3_n_2\ : STD_LOGIC;
  signal \derivative1_carry__3_n_3\ : STD_LOGIC;
  signal \derivative1_carry__4_i_1_n_0\ : STD_LOGIC;
  signal \derivative1_carry__4_i_2_n_0\ : STD_LOGIC;
  signal \derivative1_carry__4_i_3_n_0\ : STD_LOGIC;
  signal \derivative1_carry__4_i_4_n_0\ : STD_LOGIC;
  signal \derivative1_carry__4_n_0\ : STD_LOGIC;
  signal \derivative1_carry__4_n_1\ : STD_LOGIC;
  signal \derivative1_carry__4_n_2\ : STD_LOGIC;
  signal \derivative1_carry__4_n_3\ : STD_LOGIC;
  signal \derivative1_carry__5_i_1_n_0\ : STD_LOGIC;
  signal \derivative1_carry__5_i_2_n_0\ : STD_LOGIC;
  signal \derivative1_carry__5_i_3_n_0\ : STD_LOGIC;
  signal \derivative1_carry__5_n_2\ : STD_LOGIC;
  signal \derivative1_carry__5_n_3\ : STD_LOGIC;
  signal derivative1_carry_i_1_n_0 : STD_LOGIC;
  signal derivative1_carry_i_2_n_0 : STD_LOGIC;
  signal derivative1_carry_i_3_n_0 : STD_LOGIC;
  signal derivative1_carry_i_4_n_0 : STD_LOGIC;
  signal derivative1_carry_n_0 : STD_LOGIC;
  signal derivative1_carry_n_1 : STD_LOGIC;
  signal derivative1_carry_n_2 : STD_LOGIC;
  signal derivative1_carry_n_3 : STD_LOGIC;
  signal \error0_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \error0_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \error0_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \error0_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \error0_carry__0_n_0\ : STD_LOGIC;
  signal \error0_carry__0_n_1\ : STD_LOGIC;
  signal \error0_carry__0_n_2\ : STD_LOGIC;
  signal \error0_carry__0_n_3\ : STD_LOGIC;
  signal \error0_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \error0_carry__1_i_2_n_0\ : STD_LOGIC;
  signal \error0_carry__1_i_3_n_0\ : STD_LOGIC;
  signal \error0_carry__1_i_4_n_0\ : STD_LOGIC;
  signal \error0_carry__1_n_0\ : STD_LOGIC;
  signal \error0_carry__1_n_1\ : STD_LOGIC;
  signal \error0_carry__1_n_2\ : STD_LOGIC;
  signal \error0_carry__1_n_3\ : STD_LOGIC;
  signal \error0_carry__2_i_1_n_0\ : STD_LOGIC;
  signal \error0_carry__2_i_2_n_0\ : STD_LOGIC;
  signal \error0_carry__2_i_3_n_0\ : STD_LOGIC;
  signal \error0_carry__2_i_4_n_0\ : STD_LOGIC;
  signal \error0_carry__2_n_0\ : STD_LOGIC;
  signal \error0_carry__2_n_1\ : STD_LOGIC;
  signal \error0_carry__2_n_2\ : STD_LOGIC;
  signal \error0_carry__2_n_3\ : STD_LOGIC;
  signal \error0_carry__3_i_1_n_0\ : STD_LOGIC;
  signal \error0_carry__3_i_2_n_0\ : STD_LOGIC;
  signal \error0_carry__3_i_3_n_0\ : STD_LOGIC;
  signal \error0_carry__3_i_4_n_0\ : STD_LOGIC;
  signal \error0_carry__3_n_0\ : STD_LOGIC;
  signal \error0_carry__3_n_1\ : STD_LOGIC;
  signal \error0_carry__3_n_2\ : STD_LOGIC;
  signal \error0_carry__3_n_3\ : STD_LOGIC;
  signal \error0_carry__4_i_1_n_0\ : STD_LOGIC;
  signal \error0_carry__4_i_2_n_0\ : STD_LOGIC;
  signal \error0_carry__4_i_3_n_0\ : STD_LOGIC;
  signal \error0_carry__4_i_4_n_0\ : STD_LOGIC;
  signal \error0_carry__4_n_0\ : STD_LOGIC;
  signal \error0_carry__4_n_1\ : STD_LOGIC;
  signal \error0_carry__4_n_2\ : STD_LOGIC;
  signal \error0_carry__4_n_3\ : STD_LOGIC;
  signal \error0_carry__5_i_1_n_0\ : STD_LOGIC;
  signal \error0_carry__5_i_2_n_0\ : STD_LOGIC;
  signal \error0_carry__5_i_3_n_0\ : STD_LOGIC;
  signal \error0_carry__5_i_4_n_0\ : STD_LOGIC;
  signal \error0_carry__5_n_0\ : STD_LOGIC;
  signal \error0_carry__5_n_1\ : STD_LOGIC;
  signal \error0_carry__5_n_2\ : STD_LOGIC;
  signal \error0_carry__5_n_3\ : STD_LOGIC;
  signal \error0_carry__6_i_1_n_0\ : STD_LOGIC;
  signal \error0_carry__6_i_2_n_0\ : STD_LOGIC;
  signal \error0_carry__6_i_3_n_0\ : STD_LOGIC;
  signal \error0_carry__6_i_4_n_0\ : STD_LOGIC;
  signal \error0_carry__6_n_1\ : STD_LOGIC;
  signal \error0_carry__6_n_2\ : STD_LOGIC;
  signal \error0_carry__6_n_3\ : STD_LOGIC;
  signal error0_carry_i_1_n_0 : STD_LOGIC;
  signal error0_carry_i_2_n_0 : STD_LOGIC;
  signal error0_carry_i_3_n_0 : STD_LOGIC;
  signal error0_carry_i_4_n_0 : STD_LOGIC;
  signal error0_carry_n_0 : STD_LOGIC;
  signal error0_carry_n_1 : STD_LOGIC;
  signal error0_carry_n_2 : STD_LOGIC;
  signal error0_carry_n_3 : STD_LOGIC;
  signal \integral0_carry__0_n_0\ : STD_LOGIC;
  signal \integral0_carry__0_n_1\ : STD_LOGIC;
  signal \integral0_carry__0_n_2\ : STD_LOGIC;
  signal \integral0_carry__0_n_3\ : STD_LOGIC;
  signal \integral0_carry__1_n_0\ : STD_LOGIC;
  signal \integral0_carry__1_n_1\ : STD_LOGIC;
  signal \integral0_carry__1_n_2\ : STD_LOGIC;
  signal \integral0_carry__1_n_3\ : STD_LOGIC;
  signal \integral0_carry__2_n_0\ : STD_LOGIC;
  signal \integral0_carry__2_n_1\ : STD_LOGIC;
  signal \integral0_carry__2_n_2\ : STD_LOGIC;
  signal \integral0_carry__2_n_3\ : STD_LOGIC;
  signal \integral0_carry__3_n_0\ : STD_LOGIC;
  signal \integral0_carry__3_n_1\ : STD_LOGIC;
  signal \integral0_carry__3_n_2\ : STD_LOGIC;
  signal \integral0_carry__3_n_3\ : STD_LOGIC;
  signal \integral0_carry__4_n_0\ : STD_LOGIC;
  signal \integral0_carry__4_n_1\ : STD_LOGIC;
  signal \integral0_carry__4_n_2\ : STD_LOGIC;
  signal \integral0_carry__4_n_3\ : STD_LOGIC;
  signal \integral0_carry__5_i_1_n_0\ : STD_LOGIC;
  signal \integral0_carry__5_i_2_n_0\ : STD_LOGIC;
  signal \integral0_carry__5_i_3_n_0\ : STD_LOGIC;
  signal \integral0_carry__5_n_0\ : STD_LOGIC;
  signal \integral0_carry__5_n_1\ : STD_LOGIC;
  signal \integral0_carry__5_n_2\ : STD_LOGIC;
  signal \integral0_carry__5_n_3\ : STD_LOGIC;
  signal \integral0_carry__6_n_1\ : STD_LOGIC;
  signal \integral0_carry__6_n_2\ : STD_LOGIC;
  signal \integral0_carry__6_n_3\ : STD_LOGIC;
  signal integral0_carry_n_0 : STD_LOGIC;
  signal integral0_carry_n_1 : STD_LOGIC;
  signal integral0_carry_n_2 : STD_LOGIC;
  signal integral0_carry_n_3 : STD_LOGIC;
  signal integral10 : STD_LOGIC;
  signal saved_target_angle : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal saved_target_angle_0 : STD_LOGIC;
  signal \^saved_target_angle_reg[30]_0\ : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \NLW_derivative1_carry__5_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_derivative1_carry__5_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_error0_carry__6_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_integral0_carry__6_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of derivative1_carry : label is 35;
  attribute ADDER_THRESHOLD of \derivative1_carry__0\ : label is 35;
  attribute ADDER_THRESHOLD of \derivative1_carry__1\ : label is 35;
  attribute ADDER_THRESHOLD of \derivative1_carry__2\ : label is 35;
  attribute ADDER_THRESHOLD of \derivative1_carry__3\ : label is 35;
  attribute ADDER_THRESHOLD of \derivative1_carry__4\ : label is 35;
  attribute ADDER_THRESHOLD of \derivative1_carry__5\ : label is 35;
  attribute ADDER_THRESHOLD of error0_carry : label is 35;
  attribute ADDER_THRESHOLD of \error0_carry__0\ : label is 35;
  attribute ADDER_THRESHOLD of \error0_carry__1\ : label is 35;
  attribute ADDER_THRESHOLD of \error0_carry__2\ : label is 35;
  attribute ADDER_THRESHOLD of \error0_carry__3\ : label is 35;
  attribute ADDER_THRESHOLD of \error0_carry__4\ : label is 35;
  attribute ADDER_THRESHOLD of \error0_carry__5\ : label is 35;
  attribute ADDER_THRESHOLD of \error0_carry__6\ : label is 35;
  attribute ADDER_THRESHOLD of integral0_carry : label is 35;
  attribute ADDER_THRESHOLD of \integral0_carry__0\ : label is 35;
  attribute ADDER_THRESHOLD of \integral0_carry__1\ : label is 35;
  attribute ADDER_THRESHOLD of \integral0_carry__2\ : label is 35;
  attribute ADDER_THRESHOLD of \integral0_carry__3\ : label is 35;
  attribute ADDER_THRESHOLD of \integral0_carry__4\ : label is 35;
  attribute ADDER_THRESHOLD of \integral0_carry__5\ : label is 35;
  attribute ADDER_THRESHOLD of \integral0_carry__6\ : label is 35;
begin
  D(31 downto 0) <= \^d\(31 downto 0);
  E(0) <= \^e\(0);
  Q(30 downto 0) <= \^q\(30 downto 0);
  SR(0) <= \^sr\(0);
  \saved_target_angle_reg[30]_0\(31 downto 0) <= \^saved_target_angle_reg[30]_0\(31 downto 0);
clock_count_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => new_target_angle_available_0(0),
      I1 => clock_count,
      O => clock_count_i_1_n_0
    );
clock_count_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => clock_count_i_1_n_0,
      Q => clock_count,
      R => '0'
    );
derivative1_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => derivative1_carry_n_0,
      CO(2) => derivative1_carry_n_1,
      CO(1) => derivative1_carry_n_2,
      CO(0) => derivative1_carry_n_3,
      CYINIT => '1',
      DI(3 downto 0) => \^q\(3 downto 0),
      O(3 downto 0) => p_0_in(3 downto 0),
      S(3) => derivative1_carry_i_1_n_0,
      S(2) => derivative1_carry_i_2_n_0,
      S(1) => derivative1_carry_i_3_n_0,
      S(0) => derivative1_carry_i_4_n_0
    );
\derivative1_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => derivative1_carry_n_0,
      CO(3) => \derivative1_carry__0_n_0\,
      CO(2) => \derivative1_carry__0_n_1\,
      CO(1) => \derivative1_carry__0_n_2\,
      CO(0) => \derivative1_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \^q\(7 downto 4),
      O(3 downto 0) => p_0_in(7 downto 4),
      S(3) => \derivative1_carry__0_i_1_n_0\,
      S(2) => \derivative1_carry__0_i_2_n_0\,
      S(1) => \derivative1_carry__0_i_3_n_0\,
      S(0) => \derivative1_carry__0_i_4_n_0\
    );
\derivative1_carry__0_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(7),
      I1 => d_term_interim_reg(7),
      O => \derivative1_carry__0_i_1_n_0\
    );
\derivative1_carry__0_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(6),
      I1 => d_term_interim_reg(6),
      O => \derivative1_carry__0_i_2_n_0\
    );
\derivative1_carry__0_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(5),
      I1 => d_term_interim_reg(5),
      O => \derivative1_carry__0_i_3_n_0\
    );
\derivative1_carry__0_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(4),
      I1 => d_term_interim_reg(4),
      O => \derivative1_carry__0_i_4_n_0\
    );
\derivative1_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \derivative1_carry__0_n_0\,
      CO(3) => \derivative1_carry__1_n_0\,
      CO(2) => \derivative1_carry__1_n_1\,
      CO(1) => \derivative1_carry__1_n_2\,
      CO(0) => \derivative1_carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \^q\(11 downto 8),
      O(3 downto 0) => p_0_in(11 downto 8),
      S(3) => \derivative1_carry__1_i_1_n_0\,
      S(2) => \derivative1_carry__1_i_2_n_0\,
      S(1) => \derivative1_carry__1_i_3_n_0\,
      S(0) => \derivative1_carry__1_i_4_n_0\
    );
\derivative1_carry__1_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(11),
      I1 => d_term_interim_reg(11),
      O => \derivative1_carry__1_i_1_n_0\
    );
\derivative1_carry__1_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(10),
      I1 => d_term_interim_reg(10),
      O => \derivative1_carry__1_i_2_n_0\
    );
\derivative1_carry__1_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(9),
      I1 => d_term_interim_reg(9),
      O => \derivative1_carry__1_i_3_n_0\
    );
\derivative1_carry__1_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(8),
      I1 => d_term_interim_reg(8),
      O => \derivative1_carry__1_i_4_n_0\
    );
\derivative1_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \derivative1_carry__1_n_0\,
      CO(3) => \derivative1_carry__2_n_0\,
      CO(2) => \derivative1_carry__2_n_1\,
      CO(1) => \derivative1_carry__2_n_2\,
      CO(0) => \derivative1_carry__2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \^q\(15 downto 12),
      O(3 downto 0) => p_0_in(15 downto 12),
      S(3) => \derivative1_carry__2_i_1_n_0\,
      S(2) => \derivative1_carry__2_i_2_n_0\,
      S(1) => \derivative1_carry__2_i_3_n_0\,
      S(0) => \derivative1_carry__2_i_4_n_0\
    );
\derivative1_carry__2_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(15),
      I1 => d_term_interim_reg(15),
      O => \derivative1_carry__2_i_1_n_0\
    );
\derivative1_carry__2_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(14),
      I1 => d_term_interim_reg(14),
      O => \derivative1_carry__2_i_2_n_0\
    );
\derivative1_carry__2_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(13),
      I1 => d_term_interim_reg(13),
      O => \derivative1_carry__2_i_3_n_0\
    );
\derivative1_carry__2_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(12),
      I1 => d_term_interim_reg(12),
      O => \derivative1_carry__2_i_4_n_0\
    );
\derivative1_carry__3\: unisim.vcomponents.CARRY4
     port map (
      CI => \derivative1_carry__2_n_0\,
      CO(3) => \derivative1_carry__3_n_0\,
      CO(2) => \derivative1_carry__3_n_1\,
      CO(1) => \derivative1_carry__3_n_2\,
      CO(0) => \derivative1_carry__3_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \^q\(19 downto 16),
      O(3 downto 0) => p_0_in(19 downto 16),
      S(3) => \derivative1_carry__3_i_1_n_0\,
      S(2) => \derivative1_carry__3_i_2_n_0\,
      S(1) => \derivative1_carry__3_i_3_n_0\,
      S(0) => \derivative1_carry__3_i_4_n_0\
    );
\derivative1_carry__3_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(19),
      I1 => d_term_interim_reg(19),
      O => \derivative1_carry__3_i_1_n_0\
    );
\derivative1_carry__3_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(18),
      I1 => d_term_interim_reg(18),
      O => \derivative1_carry__3_i_2_n_0\
    );
\derivative1_carry__3_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(17),
      I1 => d_term_interim_reg(17),
      O => \derivative1_carry__3_i_3_n_0\
    );
\derivative1_carry__3_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(16),
      I1 => d_term_interim_reg(16),
      O => \derivative1_carry__3_i_4_n_0\
    );
\derivative1_carry__4\: unisim.vcomponents.CARRY4
     port map (
      CI => \derivative1_carry__3_n_0\,
      CO(3) => \derivative1_carry__4_n_0\,
      CO(2) => \derivative1_carry__4_n_1\,
      CO(1) => \derivative1_carry__4_n_2\,
      CO(0) => \derivative1_carry__4_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \^q\(23 downto 20),
      O(3 downto 0) => p_0_in(23 downto 20),
      S(3) => \derivative1_carry__4_i_1_n_0\,
      S(2) => \derivative1_carry__4_i_2_n_0\,
      S(1) => \derivative1_carry__4_i_3_n_0\,
      S(0) => \derivative1_carry__4_i_4_n_0\
    );
\derivative1_carry__4_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(23),
      I1 => d_term_interim_reg(23),
      O => \derivative1_carry__4_i_1_n_0\
    );
\derivative1_carry__4_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(22),
      I1 => d_term_interim_reg(22),
      O => \derivative1_carry__4_i_2_n_0\
    );
\derivative1_carry__4_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(21),
      I1 => d_term_interim_reg(21),
      O => \derivative1_carry__4_i_3_n_0\
    );
\derivative1_carry__4_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(20),
      I1 => d_term_interim_reg(20),
      O => \derivative1_carry__4_i_4_n_0\
    );
\derivative1_carry__5\: unisim.vcomponents.CARRY4
     port map (
      CI => \derivative1_carry__4_n_0\,
      CO(3 downto 2) => \NLW_derivative1_carry__5_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \derivative1_carry__5_n_2\,
      CO(0) => \derivative1_carry__5_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => B"00",
      DI(1 downto 0) => \^q\(25 downto 24),
      O(3) => \NLW_derivative1_carry__5_O_UNCONNECTED\(3),
      O(2 downto 0) => p_0_in(26 downto 24),
      S(3) => '0',
      S(2) => \derivative1_carry__5_i_1_n_0\,
      S(1) => \derivative1_carry__5_i_2_n_0\,
      S(0) => \derivative1_carry__5_i_3_n_0\
    );
\derivative1_carry__5_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(26),
      I1 => d_term_interim_reg(26),
      O => \derivative1_carry__5_i_1_n_0\
    );
\derivative1_carry__5_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(25),
      I1 => d_term_interim_reg(25),
      O => \derivative1_carry__5_i_2_n_0\
    );
\derivative1_carry__5_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(24),
      I1 => d_term_interim_reg(24),
      O => \derivative1_carry__5_i_3_n_0\
    );
derivative1_carry_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(3),
      I1 => d_term_interim_reg(3),
      O => derivative1_carry_i_1_n_0
    );
derivative1_carry_i_2: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(2),
      I1 => d_term_interim_reg(2),
      O => derivative1_carry_i_2_n_0
    );
derivative1_carry_i_3: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(1),
      I1 => d_term_interim_reg(1),
      O => derivative1_carry_i_3_n_0
    );
derivative1_carry_i_4: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(0),
      I1 => d_term_interim_reg(0),
      O => derivative1_carry_i_4_n_0
    );
error0_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => error0_carry_n_0,
      CO(2) => error0_carry_n_1,
      CO(1) => error0_carry_n_2,
      CO(0) => error0_carry_n_3,
      CYINIT => '1',
      DI(3 downto 0) => saved_target_angle(3 downto 0),
      O(3 downto 0) => \^saved_target_angle_reg[30]_0\(3 downto 0),
      S(3) => error0_carry_i_1_n_0,
      S(2) => error0_carry_i_2_n_0,
      S(1) => error0_carry_i_3_n_0,
      S(0) => error0_carry_i_4_n_0
    );
\error0_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => error0_carry_n_0,
      CO(3) => \error0_carry__0_n_0\,
      CO(2) => \error0_carry__0_n_1\,
      CO(1) => \error0_carry__0_n_2\,
      CO(0) => \error0_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => saved_target_angle(7 downto 4),
      O(3 downto 0) => \^saved_target_angle_reg[30]_0\(7 downto 4),
      S(3) => \error0_carry__0_i_1_n_0\,
      S(2) => \error0_carry__0_i_2_n_0\,
      S(1) => \error0_carry__0_i_3_n_0\,
      S(0) => \error0_carry__0_i_4_n_0\
    );
\error0_carry__0_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => saved_target_angle(7),
      I1 => angle_0(7),
      O => \error0_carry__0_i_1_n_0\
    );
\error0_carry__0_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => saved_target_angle(6),
      I1 => angle_0(6),
      O => \error0_carry__0_i_2_n_0\
    );
\error0_carry__0_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => saved_target_angle(5),
      I1 => angle_0(5),
      O => \error0_carry__0_i_3_n_0\
    );
\error0_carry__0_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => saved_target_angle(4),
      I1 => angle_0(4),
      O => \error0_carry__0_i_4_n_0\
    );
\error0_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \error0_carry__0_n_0\,
      CO(3) => \error0_carry__1_n_0\,
      CO(2) => \error0_carry__1_n_1\,
      CO(1) => \error0_carry__1_n_2\,
      CO(0) => \error0_carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => saved_target_angle(11 downto 8),
      O(3 downto 0) => \^saved_target_angle_reg[30]_0\(11 downto 8),
      S(3) => \error0_carry__1_i_1_n_0\,
      S(2) => \error0_carry__1_i_2_n_0\,
      S(1) => \error0_carry__1_i_3_n_0\,
      S(0) => \error0_carry__1_i_4_n_0\
    );
\error0_carry__1_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => saved_target_angle(11),
      I1 => angle_0(11),
      O => \error0_carry__1_i_1_n_0\
    );
\error0_carry__1_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => saved_target_angle(10),
      I1 => angle_0(10),
      O => \error0_carry__1_i_2_n_0\
    );
\error0_carry__1_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => saved_target_angle(9),
      I1 => angle_0(9),
      O => \error0_carry__1_i_3_n_0\
    );
\error0_carry__1_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => saved_target_angle(8),
      I1 => angle_0(8),
      O => \error0_carry__1_i_4_n_0\
    );
\error0_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \error0_carry__1_n_0\,
      CO(3) => \error0_carry__2_n_0\,
      CO(2) => \error0_carry__2_n_1\,
      CO(1) => \error0_carry__2_n_2\,
      CO(0) => \error0_carry__2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => saved_target_angle(15 downto 12),
      O(3 downto 0) => \^saved_target_angle_reg[30]_0\(15 downto 12),
      S(3) => \error0_carry__2_i_1_n_0\,
      S(2) => \error0_carry__2_i_2_n_0\,
      S(1) => \error0_carry__2_i_3_n_0\,
      S(0) => \error0_carry__2_i_4_n_0\
    );
\error0_carry__2_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => saved_target_angle(15),
      I1 => angle_0(15),
      O => \error0_carry__2_i_1_n_0\
    );
\error0_carry__2_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => saved_target_angle(14),
      I1 => angle_0(14),
      O => \error0_carry__2_i_2_n_0\
    );
\error0_carry__2_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => saved_target_angle(13),
      I1 => angle_0(13),
      O => \error0_carry__2_i_3_n_0\
    );
\error0_carry__2_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => saved_target_angle(12),
      I1 => angle_0(12),
      O => \error0_carry__2_i_4_n_0\
    );
\error0_carry__3\: unisim.vcomponents.CARRY4
     port map (
      CI => \error0_carry__2_n_0\,
      CO(3) => \error0_carry__3_n_0\,
      CO(2) => \error0_carry__3_n_1\,
      CO(1) => \error0_carry__3_n_2\,
      CO(0) => \error0_carry__3_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => saved_target_angle(19 downto 16),
      O(3 downto 0) => \^saved_target_angle_reg[30]_0\(19 downto 16),
      S(3) => \error0_carry__3_i_1_n_0\,
      S(2) => \error0_carry__3_i_2_n_0\,
      S(1) => \error0_carry__3_i_3_n_0\,
      S(0) => \error0_carry__3_i_4_n_0\
    );
\error0_carry__3_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => saved_target_angle(19),
      I1 => angle_0(19),
      O => \error0_carry__3_i_1_n_0\
    );
\error0_carry__3_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => saved_target_angle(18),
      I1 => angle_0(18),
      O => \error0_carry__3_i_2_n_0\
    );
\error0_carry__3_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => saved_target_angle(17),
      I1 => angle_0(17),
      O => \error0_carry__3_i_3_n_0\
    );
\error0_carry__3_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => saved_target_angle(16),
      I1 => angle_0(16),
      O => \error0_carry__3_i_4_n_0\
    );
\error0_carry__4\: unisim.vcomponents.CARRY4
     port map (
      CI => \error0_carry__3_n_0\,
      CO(3) => \error0_carry__4_n_0\,
      CO(2) => \error0_carry__4_n_1\,
      CO(1) => \error0_carry__4_n_2\,
      CO(0) => \error0_carry__4_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => saved_target_angle(23 downto 20),
      O(3 downto 0) => \^saved_target_angle_reg[30]_0\(23 downto 20),
      S(3) => \error0_carry__4_i_1_n_0\,
      S(2) => \error0_carry__4_i_2_n_0\,
      S(1) => \error0_carry__4_i_3_n_0\,
      S(0) => \error0_carry__4_i_4_n_0\
    );
\error0_carry__4_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => saved_target_angle(23),
      I1 => angle_0(23),
      O => \error0_carry__4_i_1_n_0\
    );
\error0_carry__4_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => saved_target_angle(22),
      I1 => angle_0(22),
      O => \error0_carry__4_i_2_n_0\
    );
\error0_carry__4_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => saved_target_angle(21),
      I1 => angle_0(21),
      O => \error0_carry__4_i_3_n_0\
    );
\error0_carry__4_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => saved_target_angle(20),
      I1 => angle_0(20),
      O => \error0_carry__4_i_4_n_0\
    );
\error0_carry__5\: unisim.vcomponents.CARRY4
     port map (
      CI => \error0_carry__4_n_0\,
      CO(3) => \error0_carry__5_n_0\,
      CO(2) => \error0_carry__5_n_1\,
      CO(1) => \error0_carry__5_n_2\,
      CO(0) => \error0_carry__5_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => saved_target_angle(27 downto 24),
      O(3 downto 0) => \^saved_target_angle_reg[30]_0\(27 downto 24),
      S(3) => \error0_carry__5_i_1_n_0\,
      S(2) => \error0_carry__5_i_2_n_0\,
      S(1) => \error0_carry__5_i_3_n_0\,
      S(0) => \error0_carry__5_i_4_n_0\
    );
\error0_carry__5_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => saved_target_angle(27),
      I1 => angle_0(27),
      O => \error0_carry__5_i_1_n_0\
    );
\error0_carry__5_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => saved_target_angle(26),
      I1 => angle_0(26),
      O => \error0_carry__5_i_2_n_0\
    );
\error0_carry__5_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => saved_target_angle(25),
      I1 => angle_0(25),
      O => \error0_carry__5_i_3_n_0\
    );
\error0_carry__5_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => saved_target_angle(24),
      I1 => angle_0(24),
      O => \error0_carry__5_i_4_n_0\
    );
\error0_carry__6\: unisim.vcomponents.CARRY4
     port map (
      CI => \error0_carry__5_n_0\,
      CO(3) => \NLW_error0_carry__6_CO_UNCONNECTED\(3),
      CO(2) => \error0_carry__6_n_1\,
      CO(1) => \error0_carry__6_n_2\,
      CO(0) => \error0_carry__6_n_3\,
      CYINIT => '0',
      DI(3) => '0',
      DI(2 downto 0) => saved_target_angle(30 downto 28),
      O(3 downto 0) => \^saved_target_angle_reg[30]_0\(31 downto 28),
      S(3) => \error0_carry__6_i_1_n_0\,
      S(2) => \error0_carry__6_i_2_n_0\,
      S(1) => \error0_carry__6_i_3_n_0\,
      S(0) => \error0_carry__6_i_4_n_0\
    );
\error0_carry__6_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => saved_target_angle(31),
      I1 => angle_0(31),
      O => \error0_carry__6_i_1_n_0\
    );
\error0_carry__6_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => saved_target_angle(30),
      I1 => angle_0(30),
      O => \error0_carry__6_i_2_n_0\
    );
\error0_carry__6_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => saved_target_angle(29),
      I1 => angle_0(29),
      O => \error0_carry__6_i_3_n_0\
    );
\error0_carry__6_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => saved_target_angle(28),
      I1 => angle_0(28),
      O => \error0_carry__6_i_4_n_0\
    );
error0_carry_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => saved_target_angle(3),
      I1 => angle_0(3),
      O => error0_carry_i_1_n_0
    );
error0_carry_i_2: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => saved_target_angle(2),
      I1 => angle_0(2),
      O => error0_carry_i_2_n_0
    );
error0_carry_i_3: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => saved_target_angle(1),
      I1 => angle_0(1),
      O => error0_carry_i_3_n_0
    );
error0_carry_i_4: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => saved_target_angle(0),
      I1 => angle_0(0),
      O => error0_carry_i_4_n_0
    );
\error[31]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => clock_count,
      I1 => new_target_angle_available_0(0),
      O => \^e\(0)
    );
\error_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => \^e\(0),
      D => \^saved_target_angle_reg[30]_0\(0),
      Q => \^q\(0),
      R => '0'
    );
\error_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => \^e\(0),
      D => \^saved_target_angle_reg[30]_0\(10),
      Q => \^q\(10),
      R => '0'
    );
\error_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => \^e\(0),
      D => \^saved_target_angle_reg[30]_0\(11),
      Q => \^q\(11),
      R => '0'
    );
\error_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => \^e\(0),
      D => \^saved_target_angle_reg[30]_0\(12),
      Q => \^q\(12),
      R => '0'
    );
\error_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => \^e\(0),
      D => \^saved_target_angle_reg[30]_0\(13),
      Q => \^q\(13),
      R => '0'
    );
\error_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => \^e\(0),
      D => \^saved_target_angle_reg[30]_0\(14),
      Q => \^q\(14),
      R => '0'
    );
\error_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => \^e\(0),
      D => \^saved_target_angle_reg[30]_0\(15),
      Q => \^q\(15),
      R => '0'
    );
\error_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => \^e\(0),
      D => \^saved_target_angle_reg[30]_0\(16),
      Q => \^q\(16),
      R => '0'
    );
\error_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => \^e\(0),
      D => \^saved_target_angle_reg[30]_0\(17),
      Q => \^q\(17),
      R => '0'
    );
\error_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => \^e\(0),
      D => \^saved_target_angle_reg[30]_0\(18),
      Q => \^q\(18),
      R => '0'
    );
\error_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => \^e\(0),
      D => \^saved_target_angle_reg[30]_0\(19),
      Q => \^q\(19),
      R => '0'
    );
\error_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => \^e\(0),
      D => \^saved_target_angle_reg[30]_0\(1),
      Q => \^q\(1),
      R => '0'
    );
\error_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => \^e\(0),
      D => \^saved_target_angle_reg[30]_0\(20),
      Q => \^q\(20),
      R => '0'
    );
\error_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => \^e\(0),
      D => \^saved_target_angle_reg[30]_0\(21),
      Q => \^q\(21),
      R => '0'
    );
\error_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => \^e\(0),
      D => \^saved_target_angle_reg[30]_0\(22),
      Q => \^q\(22),
      R => '0'
    );
\error_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => \^e\(0),
      D => \^saved_target_angle_reg[30]_0\(23),
      Q => \^q\(23),
      R => '0'
    );
\error_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => \^e\(0),
      D => \^saved_target_angle_reg[30]_0\(24),
      Q => \^q\(24),
      R => '0'
    );
\error_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => \^e\(0),
      D => \^saved_target_angle_reg[30]_0\(25),
      Q => \^q\(25),
      R => '0'
    );
\error_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => \^e\(0),
      D => \^saved_target_angle_reg[30]_0\(26),
      Q => \^q\(26),
      R => '0'
    );
\error_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => \^e\(0),
      D => \^saved_target_angle_reg[30]_0\(27),
      Q => \^q\(27),
      R => '0'
    );
\error_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => \^e\(0),
      D => \^saved_target_angle_reg[30]_0\(28),
      Q => \^q\(28),
      R => '0'
    );
\error_reg[29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => \^e\(0),
      D => \^saved_target_angle_reg[30]_0\(29),
      Q => \^q\(29),
      R => '0'
    );
\error_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => \^e\(0),
      D => \^saved_target_angle_reg[30]_0\(2),
      Q => \^q\(2),
      R => '0'
    );
\error_reg[30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => \^e\(0),
      D => \^saved_target_angle_reg[30]_0\(30),
      Q => \^q\(30),
      R => '0'
    );
\error_reg[31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => \^e\(0),
      D => \^saved_target_angle_reg[30]_0\(31),
      Q => integral10,
      R => '0'
    );
\error_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => \^e\(0),
      D => \^saved_target_angle_reg[30]_0\(3),
      Q => \^q\(3),
      R => '0'
    );
\error_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => \^e\(0),
      D => \^saved_target_angle_reg[30]_0\(4),
      Q => \^q\(4),
      R => '0'
    );
\error_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => \^e\(0),
      D => \^saved_target_angle_reg[30]_0\(5),
      Q => \^q\(5),
      R => '0'
    );
\error_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => \^e\(0),
      D => \^saved_target_angle_reg[30]_0\(6),
      Q => \^q\(6),
      R => '0'
    );
\error_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => \^e\(0),
      D => \^saved_target_angle_reg[30]_0\(7),
      Q => \^q\(7),
      R => '0'
    );
\error_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => \^e\(0),
      D => \^saved_target_angle_reg[30]_0\(8),
      Q => \^q\(8),
      R => '0'
    );
\error_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => \^e\(0),
      D => \^saved_target_angle_reg[30]_0\(9),
      Q => \^q\(9),
      R => '0'
    );
integral0_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => integral0_carry_n_0,
      CO(2) => integral0_carry_n_1,
      CO(1) => integral0_carry_n_2,
      CO(0) => integral0_carry_n_3,
      CYINIT => '0',
      DI(3 downto 0) => DI(3 downto 0),
      O(3 downto 0) => \^d\(3 downto 0),
      S(3 downto 0) => S(3 downto 0)
    );
\integral0_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => integral0_carry_n_0,
      CO(3) => \integral0_carry__0_n_0\,
      CO(2) => \integral0_carry__0_n_1\,
      CO(1) => \integral0_carry__0_n_2\,
      CO(0) => \integral0_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \integral_reg[7]_0\(3 downto 0),
      O(3 downto 0) => \^d\(7 downto 4),
      S(3 downto 0) => \integral_reg[7]_1\(3 downto 0)
    );
\integral0_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \integral0_carry__0_n_0\,
      CO(3) => \integral0_carry__1_n_0\,
      CO(2) => \integral0_carry__1_n_1\,
      CO(1) => \integral0_carry__1_n_2\,
      CO(0) => \integral0_carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \integral_reg[11]_0\(3 downto 0),
      O(3 downto 0) => \^d\(11 downto 8),
      S(3 downto 0) => \integral_reg[11]_1\(3 downto 0)
    );
\integral0_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \integral0_carry__1_n_0\,
      CO(3) => \integral0_carry__2_n_0\,
      CO(2) => \integral0_carry__2_n_1\,
      CO(1) => \integral0_carry__2_n_2\,
      CO(0) => \integral0_carry__2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \integral_reg[15]_0\(3 downto 0),
      O(3 downto 0) => \^d\(15 downto 12),
      S(3 downto 0) => \integral_reg[15]_1\(3 downto 0)
    );
\integral0_carry__3\: unisim.vcomponents.CARRY4
     port map (
      CI => \integral0_carry__2_n_0\,
      CO(3) => \integral0_carry__3_n_0\,
      CO(2) => \integral0_carry__3_n_1\,
      CO(1) => \integral0_carry__3_n_2\,
      CO(0) => \integral0_carry__3_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \integral_reg[19]_0\(3 downto 0),
      O(3 downto 0) => \^d\(19 downto 16),
      S(3 downto 0) => \integral_reg[19]_1\(3 downto 0)
    );
\integral0_carry__4\: unisim.vcomponents.CARRY4
     port map (
      CI => \integral0_carry__3_n_0\,
      CO(3) => \integral0_carry__4_n_0\,
      CO(2) => \integral0_carry__4_n_1\,
      CO(1) => \integral0_carry__4_n_2\,
      CO(0) => \integral0_carry__4_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \integral_reg[23]_0\(3 downto 0),
      O(3 downto 0) => \^d\(23 downto 20),
      S(3 downto 0) => \integral_reg[23]_1\(3 downto 0)
    );
\integral0_carry__5\: unisim.vcomponents.CARRY4
     port map (
      CI => \integral0_carry__4_n_0\,
      CO(3) => \integral0_carry__5_n_0\,
      CO(2) => \integral0_carry__5_n_1\,
      CO(1) => \integral0_carry__5_n_2\,
      CO(0) => \integral0_carry__5_n_3\,
      CYINIT => '0',
      DI(3) => \integral0_carry__5_i_1_n_0\,
      DI(2) => integral10,
      DI(1 downto 0) => \integral_reg[27]_0\(1 downto 0),
      O(3 downto 0) => \^d\(27 downto 24),
      S(3) => \integral0_carry__5_i_2_n_0\,
      S(2) => \integral0_carry__5_i_3_n_0\,
      S(1 downto 0) => \integral_reg[27]_1\(1 downto 0)
    );
\integral0_carry__5_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => integral10,
      O => \integral0_carry__5_i_1_n_0\
    );
\integral0_carry__5_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => integral10,
      I1 => \integral_reg[31]_1\(0),
      O => \integral0_carry__5_i_2_n_0\
    );
\integral0_carry__5_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => integral10,
      I1 => \integral_reg[27]_2\,
      O => \integral0_carry__5_i_3_n_0\
    );
\integral0_carry__6\: unisim.vcomponents.CARRY4
     port map (
      CI => \integral0_carry__5_n_0\,
      CO(3) => \NLW_integral0_carry__6_CO_UNCONNECTED\(3),
      CO(2) => \integral0_carry__6_n_1\,
      CO(1) => \integral0_carry__6_n_2\,
      CO(0) => \integral0_carry__6_n_3\,
      CYINIT => '0',
      DI(3) => '0',
      DI(2 downto 0) => \integral_reg[31]_1\(2 downto 0),
      O(3 downto 0) => \^d\(31 downto 28),
      S(3 downto 0) => \integral_reg[31]_2\(3 downto 0)
    );
\integral[31]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => new_target_angle_available_0(0),
      I1 => clock_count,
      O => \^sr\(0)
    );
\integral_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \^d\(0),
      Q => \integral_reg[31]_0\(0),
      R => \^sr\(0)
    );
\integral_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \^d\(10),
      Q => \integral_reg[31]_0\(10),
      R => \^sr\(0)
    );
\integral_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \^d\(11),
      Q => \integral_reg[31]_0\(11),
      R => \^sr\(0)
    );
\integral_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \^d\(12),
      Q => \integral_reg[31]_0\(12),
      R => \^sr\(0)
    );
\integral_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \^d\(13),
      Q => \integral_reg[31]_0\(13),
      R => \^sr\(0)
    );
\integral_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \^d\(14),
      Q => \integral_reg[31]_0\(14),
      R => \^sr\(0)
    );
\integral_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \^d\(15),
      Q => \integral_reg[31]_0\(15),
      R => \^sr\(0)
    );
\integral_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \^d\(16),
      Q => \integral_reg[31]_0\(16),
      R => \^sr\(0)
    );
\integral_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \^d\(17),
      Q => \integral_reg[31]_0\(17),
      R => \^sr\(0)
    );
\integral_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \^d\(18),
      Q => \integral_reg[31]_0\(18),
      R => \^sr\(0)
    );
\integral_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \^d\(19),
      Q => \integral_reg[31]_0\(19),
      R => \^sr\(0)
    );
\integral_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \^d\(1),
      Q => \integral_reg[31]_0\(1),
      R => \^sr\(0)
    );
\integral_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \^d\(20),
      Q => \integral_reg[31]_0\(20),
      R => \^sr\(0)
    );
\integral_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \^d\(21),
      Q => \integral_reg[31]_0\(21),
      R => \^sr\(0)
    );
\integral_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \^d\(22),
      Q => \integral_reg[31]_0\(22),
      R => \^sr\(0)
    );
\integral_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \^d\(23),
      Q => \integral_reg[31]_0\(23),
      R => \^sr\(0)
    );
\integral_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \^d\(24),
      Q => \integral_reg[31]_0\(24),
      R => \^sr\(0)
    );
\integral_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \^d\(25),
      Q => \integral_reg[31]_0\(25),
      R => \^sr\(0)
    );
\integral_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \^d\(26),
      Q => \integral_reg[31]_0\(26),
      R => \^sr\(0)
    );
\integral_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \^d\(27),
      Q => \integral_reg[31]_0\(27),
      R => \^sr\(0)
    );
\integral_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \^d\(28),
      Q => \integral_reg[31]_0\(28),
      R => \^sr\(0)
    );
\integral_reg[29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \^d\(29),
      Q => \integral_reg[31]_0\(29),
      R => \^sr\(0)
    );
\integral_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \^d\(2),
      Q => \integral_reg[31]_0\(2),
      R => \^sr\(0)
    );
\integral_reg[30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \^d\(30),
      Q => \integral_reg[31]_0\(30),
      R => \^sr\(0)
    );
\integral_reg[31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \^d\(31),
      Q => \integral_reg[31]_0\(31),
      R => \^sr\(0)
    );
\integral_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \^d\(3),
      Q => \integral_reg[31]_0\(3),
      R => \^sr\(0)
    );
\integral_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \^d\(4),
      Q => \integral_reg[31]_0\(4),
      R => \^sr\(0)
    );
\integral_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \^d\(5),
      Q => \integral_reg[31]_0\(5),
      R => \^sr\(0)
    );
\integral_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \^d\(6),
      Q => \integral_reg[31]_0\(6),
      R => \^sr\(0)
    );
\integral_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \^d\(7),
      Q => \integral_reg[31]_0\(7),
      R => \^sr\(0)
    );
\integral_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \^d\(8),
      Q => \integral_reg[31]_0\(8),
      R => \^sr\(0)
    );
\integral_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \^d\(9),
      Q => \integral_reg[31]_0\(9),
      R => \^sr\(0)
    );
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
\saved_target_angle[31]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => clock_count,
      I1 => new_target_angle_available_0(0),
      O => saved_target_angle_0
    );
\saved_target_angle_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => saved_target_angle_0,
      D => target_angle_0(0),
      Q => saved_target_angle(0),
      R => '0'
    );
\saved_target_angle_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => saved_target_angle_0,
      D => target_angle_0(10),
      Q => saved_target_angle(10),
      R => '0'
    );
\saved_target_angle_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => saved_target_angle_0,
      D => target_angle_0(11),
      Q => saved_target_angle(11),
      R => '0'
    );
\saved_target_angle_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => saved_target_angle_0,
      D => target_angle_0(12),
      Q => saved_target_angle(12),
      R => '0'
    );
\saved_target_angle_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => saved_target_angle_0,
      D => target_angle_0(13),
      Q => saved_target_angle(13),
      R => '0'
    );
\saved_target_angle_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => saved_target_angle_0,
      D => target_angle_0(14),
      Q => saved_target_angle(14),
      R => '0'
    );
\saved_target_angle_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => saved_target_angle_0,
      D => target_angle_0(15),
      Q => saved_target_angle(15),
      R => '0'
    );
\saved_target_angle_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => saved_target_angle_0,
      D => target_angle_0(16),
      Q => saved_target_angle(16),
      R => '0'
    );
\saved_target_angle_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => saved_target_angle_0,
      D => target_angle_0(17),
      Q => saved_target_angle(17),
      R => '0'
    );
\saved_target_angle_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => saved_target_angle_0,
      D => target_angle_0(18),
      Q => saved_target_angle(18),
      R => '0'
    );
\saved_target_angle_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => saved_target_angle_0,
      D => target_angle_0(19),
      Q => saved_target_angle(19),
      R => '0'
    );
\saved_target_angle_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => saved_target_angle_0,
      D => target_angle_0(1),
      Q => saved_target_angle(1),
      R => '0'
    );
\saved_target_angle_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => saved_target_angle_0,
      D => target_angle_0(20),
      Q => saved_target_angle(20),
      R => '0'
    );
\saved_target_angle_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => saved_target_angle_0,
      D => target_angle_0(21),
      Q => saved_target_angle(21),
      R => '0'
    );
\saved_target_angle_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => saved_target_angle_0,
      D => target_angle_0(22),
      Q => saved_target_angle(22),
      R => '0'
    );
\saved_target_angle_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => saved_target_angle_0,
      D => target_angle_0(23),
      Q => saved_target_angle(23),
      R => '0'
    );
\saved_target_angle_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => saved_target_angle_0,
      D => target_angle_0(24),
      Q => saved_target_angle(24),
      R => '0'
    );
\saved_target_angle_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => saved_target_angle_0,
      D => target_angle_0(25),
      Q => saved_target_angle(25),
      R => '0'
    );
\saved_target_angle_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => saved_target_angle_0,
      D => target_angle_0(26),
      Q => saved_target_angle(26),
      R => '0'
    );
\saved_target_angle_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => saved_target_angle_0,
      D => target_angle_0(27),
      Q => saved_target_angle(27),
      R => '0'
    );
\saved_target_angle_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => saved_target_angle_0,
      D => target_angle_0(28),
      Q => saved_target_angle(28),
      R => '0'
    );
\saved_target_angle_reg[29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => saved_target_angle_0,
      D => target_angle_0(29),
      Q => saved_target_angle(29),
      R => '0'
    );
\saved_target_angle_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => saved_target_angle_0,
      D => target_angle_0(2),
      Q => saved_target_angle(2),
      R => '0'
    );
\saved_target_angle_reg[30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => saved_target_angle_0,
      D => target_angle_0(30),
      Q => saved_target_angle(30),
      R => '0'
    );
\saved_target_angle_reg[31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => saved_target_angle_0,
      D => target_angle_0(31),
      Q => saved_target_angle(31),
      R => '0'
    );
\saved_target_angle_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => saved_target_angle_0,
      D => target_angle_0(3),
      Q => saved_target_angle(3),
      R => '0'
    );
\saved_target_angle_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => saved_target_angle_0,
      D => target_angle_0(4),
      Q => saved_target_angle(4),
      R => '0'
    );
\saved_target_angle_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => saved_target_angle_0,
      D => target_angle_0(5),
      Q => saved_target_angle(5),
      R => '0'
    );
\saved_target_angle_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => saved_target_angle_0,
      D => target_angle_0(6),
      Q => saved_target_angle(6),
      R => '0'
    );
\saved_target_angle_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => saved_target_angle_0,
      D => target_angle_0(7),
      Q => saved_target_angle(7),
      R => '0'
    );
\saved_target_angle_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => saved_target_angle_0,
      D => target_angle_0(8),
      Q => saved_target_angle(8),
      R => '0'
    );
\saved_target_angle_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => saved_target_angle_0,
      D => target_angle_0(9),
      Q => saved_target_angle(9),
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_prev_value_flip_flop is
  port (
    \integral_reg[30]_0\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \integral_reg[29]_0\ : out STD_LOGIC_VECTOR ( 2 downto 0 );
    S : out STD_LOGIC_VECTOR ( 3 downto 0 );
    DI : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \integral_reg[7]_0\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \integral_reg[7]_1\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \integral_reg[11]_0\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \integral_reg[11]_1\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \integral_reg[15]_0\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \integral_reg[15]_1\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \integral_reg[19]_0\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \integral_reg[19]_1\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \integral_reg[23]_0\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \integral_reg[23]_1\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \integral_reg[25]_0\ : out STD_LOGIC_VECTOR ( 1 downto 0 );
    \integral_reg[25]_1\ : out STD_LOGIC_VECTOR ( 1 downto 0 );
    \integral_reg[26]_0\ : out STD_LOGIC;
    \error_reg[26]_0\ : out STD_LOGIC_VECTOR ( 26 downto 0 );
    Q : in STD_LOGIC_VECTOR ( 30 downto 0 );
    new_target_angle_available_0 : in STD_LOGIC_VECTOR ( 0 to 0 );
    \integral_reg[31]_0\ : in STD_LOGIC_VECTOR ( 31 downto 0 );
    sys_clk : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_prev_value_flip_flop;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_prev_value_flip_flop is
  signal \^di\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal integral : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \integral[0]_i_2_n_0\ : STD_LOGIC;
  signal \integral[0]_i_3_n_0\ : STD_LOGIC;
  signal \integral[0]_i_4_n_0\ : STD_LOGIC;
  signal \integral[0]_i_5_n_0\ : STD_LOGIC;
  signal \integral[0]_i_6_n_0\ : STD_LOGIC;
  signal \integral[0]_i_7_n_0\ : STD_LOGIC;
  signal \^integral_reg[11]_1\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \^integral_reg[15]_1\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \^integral_reg[19]_1\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \^integral_reg[23]_1\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \^integral_reg[25]_1\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \^integral_reg[29]_0\ : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal \^integral_reg[7]_1\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \integral_reg_n_0_[30]\ : STD_LOGIC;
  signal \integral_reg_n_0_[31]\ : STD_LOGIC;
begin
  DI(3 downto 0) <= \^di\(3 downto 0);
  \integral_reg[11]_1\(3 downto 0) <= \^integral_reg[11]_1\(3 downto 0);
  \integral_reg[15]_1\(3 downto 0) <= \^integral_reg[15]_1\(3 downto 0);
  \integral_reg[19]_1\(3 downto 0) <= \^integral_reg[19]_1\(3 downto 0);
  \integral_reg[23]_1\(3 downto 0) <= \^integral_reg[23]_1\(3 downto 0);
  \integral_reg[25]_1\(1 downto 0) <= \^integral_reg[25]_1\(1 downto 0);
  \integral_reg[29]_0\(2 downto 0) <= \^integral_reg[29]_0\(2 downto 0);
  \integral_reg[7]_1\(3 downto 0) <= \^integral_reg[7]_1\(3 downto 0);
\error_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => Q(0),
      Q => \error_reg[26]_0\(0),
      R => '0'
    );
\error_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => Q(10),
      Q => \error_reg[26]_0\(10),
      R => '0'
    );
\error_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => Q(11),
      Q => \error_reg[26]_0\(11),
      R => '0'
    );
\error_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => Q(12),
      Q => \error_reg[26]_0\(12),
      R => '0'
    );
\error_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => Q(13),
      Q => \error_reg[26]_0\(13),
      R => '0'
    );
\error_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => Q(14),
      Q => \error_reg[26]_0\(14),
      R => '0'
    );
\error_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => Q(15),
      Q => \error_reg[26]_0\(15),
      R => '0'
    );
\error_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => Q(16),
      Q => \error_reg[26]_0\(16),
      R => '0'
    );
\error_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => Q(17),
      Q => \error_reg[26]_0\(17),
      R => '0'
    );
\error_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => Q(18),
      Q => \error_reg[26]_0\(18),
      R => '0'
    );
\error_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => Q(19),
      Q => \error_reg[26]_0\(19),
      R => '0'
    );
\error_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => Q(1),
      Q => \error_reg[26]_0\(1),
      R => '0'
    );
\error_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => Q(20),
      Q => \error_reg[26]_0\(20),
      R => '0'
    );
\error_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => Q(21),
      Q => \error_reg[26]_0\(21),
      R => '0'
    );
\error_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => Q(22),
      Q => \error_reg[26]_0\(22),
      R => '0'
    );
\error_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => Q(23),
      Q => \error_reg[26]_0\(23),
      R => '0'
    );
\error_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => Q(24),
      Q => \error_reg[26]_0\(24),
      R => '0'
    );
\error_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => Q(25),
      Q => \error_reg[26]_0\(25),
      R => '0'
    );
\error_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => Q(26),
      Q => \error_reg[26]_0\(26),
      R => '0'
    );
\error_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => Q(2),
      Q => \error_reg[26]_0\(2),
      R => '0'
    );
\error_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => Q(3),
      Q => \error_reg[26]_0\(3),
      R => '0'
    );
\error_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => Q(4),
      Q => \error_reg[26]_0\(4),
      R => '0'
    );
\error_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => Q(5),
      Q => \error_reg[26]_0\(5),
      R => '0'
    );
\error_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => Q(6),
      Q => \error_reg[26]_0\(6),
      R => '0'
    );
\error_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => Q(7),
      Q => \error_reg[26]_0\(7),
      R => '0'
    );
\error_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => Q(8),
      Q => \error_reg[26]_0\(8),
      R => '0'
    );
\error_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => Q(9),
      Q => \error_reg[26]_0\(9),
      R => '0'
    );
\integral0_carry__0_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^integral_reg[7]_1\(3),
      I1 => Q(12),
      O => \integral_reg[7]_0\(3)
    );
\integral0_carry__0_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^integral_reg[7]_1\(2),
      I1 => Q(11),
      O => \integral_reg[7]_0\(2)
    );
\integral0_carry__0_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^integral_reg[7]_1\(1),
      I1 => Q(10),
      O => \integral_reg[7]_0\(1)
    );
\integral0_carry__0_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^integral_reg[7]_1\(0),
      I1 => Q(9),
      O => \integral_reg[7]_0\(0)
    );
\integral0_carry__1_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^integral_reg[11]_1\(3),
      I1 => Q(16),
      O => \integral_reg[11]_0\(3)
    );
\integral0_carry__1_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^integral_reg[11]_1\(2),
      I1 => Q(15),
      O => \integral_reg[11]_0\(2)
    );
\integral0_carry__1_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^integral_reg[11]_1\(1),
      I1 => Q(14),
      O => \integral_reg[11]_0\(1)
    );
\integral0_carry__1_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^integral_reg[11]_1\(0),
      I1 => Q(13),
      O => \integral_reg[11]_0\(0)
    );
\integral0_carry__2_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^integral_reg[15]_1\(3),
      I1 => Q(20),
      O => \integral_reg[15]_0\(3)
    );
\integral0_carry__2_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^integral_reg[15]_1\(2),
      I1 => Q(19),
      O => \integral_reg[15]_0\(2)
    );
\integral0_carry__2_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^integral_reg[15]_1\(1),
      I1 => Q(18),
      O => \integral_reg[15]_0\(1)
    );
\integral0_carry__2_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^integral_reg[15]_1\(0),
      I1 => Q(17),
      O => \integral_reg[15]_0\(0)
    );
\integral0_carry__3_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^integral_reg[19]_1\(3),
      I1 => Q(24),
      O => \integral_reg[19]_0\(3)
    );
\integral0_carry__3_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^integral_reg[19]_1\(2),
      I1 => Q(23),
      O => \integral_reg[19]_0\(2)
    );
\integral0_carry__3_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^integral_reg[19]_1\(1),
      I1 => Q(22),
      O => \integral_reg[19]_0\(1)
    );
\integral0_carry__3_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^integral_reg[19]_1\(0),
      I1 => Q(21),
      O => \integral_reg[19]_0\(0)
    );
\integral0_carry__4_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^integral_reg[23]_1\(3),
      I1 => Q(28),
      O => \integral_reg[23]_0\(3)
    );
\integral0_carry__4_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^integral_reg[23]_1\(2),
      I1 => Q(27),
      O => \integral_reg[23]_0\(2)
    );
\integral0_carry__4_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^integral_reg[23]_1\(1),
      I1 => Q(26),
      O => \integral_reg[23]_0\(1)
    );
\integral0_carry__4_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^integral_reg[23]_1\(0),
      I1 => Q(25),
      O => \integral_reg[23]_0\(0)
    );
\integral0_carry__5_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^integral_reg[25]_1\(1),
      I1 => Q(30),
      O => \integral_reg[25]_0\(1)
    );
\integral0_carry__5_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^integral_reg[25]_1\(0),
      I1 => Q(29),
      O => \integral_reg[25]_0\(0)
    );
\integral0_carry__6_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \integral_reg_n_0_[30]\,
      I1 => \integral_reg_n_0_[31]\,
      O => \integral_reg[30]_0\(3)
    );
\integral0_carry__6_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^integral_reg[29]_0\(2),
      I1 => \integral_reg_n_0_[30]\,
      O => \integral_reg[30]_0\(2)
    );
\integral0_carry__6_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^integral_reg[29]_0\(1),
      I1 => \^integral_reg[29]_0\(2),
      O => \integral_reg[30]_0\(1)
    );
\integral0_carry__6_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^integral_reg[29]_0\(0),
      I1 => \^integral_reg[29]_0\(1),
      O => \integral_reg[30]_0\(0)
    );
integral0_carry_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^di\(3),
      I1 => Q(8),
      O => S(3)
    );
integral0_carry_i_2: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^di\(2),
      I1 => Q(7),
      O => S(2)
    );
integral0_carry_i_3: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^di\(1),
      I1 => Q(6),
      O => S(1)
    );
integral0_carry_i_4: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^di\(0),
      I1 => Q(5),
      O => S(0)
    );
\integral[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => \integral[0]_i_2_n_0\,
      I1 => \integral_reg[31]_0\(0),
      O => integral(0)
    );
\integral[0]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000800000000000"
    )
        port map (
      I0 => \integral[0]_i_3_n_0\,
      I1 => \integral[0]_i_4_n_0\,
      I2 => \integral[0]_i_5_n_0\,
      I3 => \integral[0]_i_6_n_0\,
      I4 => \integral_reg[31]_0\(1),
      I5 => \integral[0]_i_7_n_0\,
      O => \integral[0]_i_2_n_0\
    );
\integral[0]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000001"
    )
        port map (
      I0 => \integral_reg[31]_0\(28),
      I1 => \integral_reg[31]_0\(29),
      I2 => \integral_reg[31]_0\(26),
      I3 => \integral_reg[31]_0\(27),
      I4 => \integral_reg[31]_0\(31),
      I5 => \integral_reg[31]_0\(30),
      O => \integral[0]_i_3_n_0\
    );
\integral[0]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000001"
    )
        port map (
      I0 => \integral_reg[31]_0\(10),
      I1 => \integral_reg[31]_0\(11),
      I2 => \integral_reg[31]_0\(8),
      I3 => \integral_reg[31]_0\(9),
      I4 => \integral_reg[31]_0\(13),
      I5 => \integral_reg[31]_0\(12),
      O => \integral[0]_i_4_n_0\
    );
\integral[0]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000001"
    )
        port map (
      I0 => \integral_reg[31]_0\(4),
      I1 => \integral_reg[31]_0\(5),
      I2 => \integral_reg[31]_0\(2),
      I3 => \integral_reg[31]_0\(3),
      I4 => \integral_reg[31]_0\(7),
      I5 => \integral_reg[31]_0\(6),
      O => \integral[0]_i_5_n_0\
    );
\integral[0]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000001"
    )
        port map (
      I0 => \integral_reg[31]_0\(22),
      I1 => \integral_reg[31]_0\(23),
      I2 => \integral_reg[31]_0\(20),
      I3 => \integral_reg[31]_0\(21),
      I4 => \integral_reg[31]_0\(25),
      I5 => \integral_reg[31]_0\(24),
      O => \integral[0]_i_6_n_0\
    );
\integral[0]_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000001"
    )
        port map (
      I0 => \integral_reg[31]_0\(16),
      I1 => \integral_reg[31]_0\(17),
      I2 => \integral_reg[31]_0\(14),
      I3 => \integral_reg[31]_0\(15),
      I4 => \integral_reg[31]_0\(19),
      I5 => \integral_reg[31]_0\(18),
      O => \integral[0]_i_7_n_0\
    );
\integral_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => integral(0),
      Q => \^di\(0),
      R => new_target_angle_available_0(0)
    );
\integral_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \integral_reg[31]_0\(10),
      Q => \^integral_reg[11]_1\(2),
      R => new_target_angle_available_0(0)
    );
\integral_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \integral_reg[31]_0\(11),
      Q => \^integral_reg[11]_1\(3),
      R => new_target_angle_available_0(0)
    );
\integral_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \integral_reg[31]_0\(12),
      Q => \^integral_reg[15]_1\(0),
      R => new_target_angle_available_0(0)
    );
\integral_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \integral_reg[31]_0\(13),
      Q => \^integral_reg[15]_1\(1),
      R => new_target_angle_available_0(0)
    );
\integral_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \integral_reg[31]_0\(14),
      Q => \^integral_reg[15]_1\(2),
      R => new_target_angle_available_0(0)
    );
\integral_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \integral_reg[31]_0\(15),
      Q => \^integral_reg[15]_1\(3),
      R => new_target_angle_available_0(0)
    );
\integral_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \integral_reg[31]_0\(16),
      Q => \^integral_reg[19]_1\(0),
      R => new_target_angle_available_0(0)
    );
\integral_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \integral_reg[31]_0\(17),
      Q => \^integral_reg[19]_1\(1),
      R => new_target_angle_available_0(0)
    );
\integral_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \integral_reg[31]_0\(18),
      Q => \^integral_reg[19]_1\(2),
      R => new_target_angle_available_0(0)
    );
\integral_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \integral_reg[31]_0\(19),
      Q => \^integral_reg[19]_1\(3),
      R => new_target_angle_available_0(0)
    );
\integral_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \integral_reg[31]_0\(1),
      Q => \^di\(1),
      R => new_target_angle_available_0(0)
    );
\integral_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \integral_reg[31]_0\(20),
      Q => \^integral_reg[23]_1\(0),
      R => new_target_angle_available_0(0)
    );
\integral_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \integral_reg[31]_0\(21),
      Q => \^integral_reg[23]_1\(1),
      R => new_target_angle_available_0(0)
    );
\integral_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \integral_reg[31]_0\(22),
      Q => \^integral_reg[23]_1\(2),
      R => new_target_angle_available_0(0)
    );
\integral_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \integral_reg[31]_0\(23),
      Q => \^integral_reg[23]_1\(3),
      R => new_target_angle_available_0(0)
    );
\integral_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \integral_reg[31]_0\(24),
      Q => \^integral_reg[25]_1\(0),
      R => new_target_angle_available_0(0)
    );
\integral_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \integral_reg[31]_0\(25),
      Q => \^integral_reg[25]_1\(1),
      R => new_target_angle_available_0(0)
    );
\integral_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \integral_reg[31]_0\(26),
      Q => \integral_reg[26]_0\,
      R => new_target_angle_available_0(0)
    );
\integral_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \integral_reg[31]_0\(27),
      Q => \^integral_reg[29]_0\(0),
      R => new_target_angle_available_0(0)
    );
\integral_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \integral_reg[31]_0\(28),
      Q => \^integral_reg[29]_0\(1),
      R => new_target_angle_available_0(0)
    );
\integral_reg[29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \integral_reg[31]_0\(29),
      Q => \^integral_reg[29]_0\(2),
      R => new_target_angle_available_0(0)
    );
\integral_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \integral_reg[31]_0\(2),
      Q => \^di\(2),
      R => new_target_angle_available_0(0)
    );
\integral_reg[30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \integral_reg[31]_0\(30),
      Q => \integral_reg_n_0_[30]\,
      R => new_target_angle_available_0(0)
    );
\integral_reg[31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \integral_reg[31]_0\(31),
      Q => \integral_reg_n_0_[31]\,
      R => new_target_angle_available_0(0)
    );
\integral_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \integral_reg[31]_0\(3),
      Q => \^di\(3),
      R => new_target_angle_available_0(0)
    );
\integral_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \integral_reg[31]_0\(4),
      Q => \^integral_reg[7]_1\(0),
      R => new_target_angle_available_0(0)
    );
\integral_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \integral_reg[31]_0\(5),
      Q => \^integral_reg[7]_1\(1),
      R => new_target_angle_available_0(0)
    );
\integral_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \integral_reg[31]_0\(6),
      Q => \^integral_reg[7]_1\(2),
      R => new_target_angle_available_0(0)
    );
\integral_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \integral_reg[31]_0\(7),
      Q => \^integral_reg[7]_1\(3),
      R => new_target_angle_available_0(0)
    );
\integral_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \integral_reg[31]_0\(8),
      Q => \^integral_reg[11]_1\(0),
      R => new_target_angle_available_0(0)
    );
\integral_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \integral_reg[31]_0\(9),
      Q => \^integral_reg[11]_1\(1),
      R => new_target_angle_available_0(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_term_calculation is
  port (
    i_term_interim_reg_0 : out STD_LOGIC_VECTOR ( 31 downto 0 );
    d_term_interim_reg_0 : out STD_LOGIC_VECTOR ( 31 downto 0 );
    p_term_interim_reg_0 : out STD_LOGIC_VECTOR ( 31 downto 0 );
    sys_clk : in STD_LOGIC_VECTOR ( 0 to 0 );
    SR : in STD_LOGIC_VECTOR ( 0 to 0 );
    ki_in_0 : in STD_LOGIC_VECTOR ( 7 downto 0 );
    D : in STD_LOGIC_VECTOR ( 31 downto 0 );
    E : in STD_LOGIC_VECTOR ( 0 to 0 );
    kd_in_0 : in STD_LOGIC_VECTOR ( 7 downto 0 );
    p_0_in : in STD_LOGIC_VECTOR ( 26 downto 0 );
    kp_in_0 : in STD_LOGIC_VECTOR ( 7 downto 0 );
    p_term_interim_reg_1 : in STD_LOGIC_VECTOR ( 31 downto 0 )
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_term_calculation;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_term_calculation is
  signal d_term0_n_10 : STD_LOGIC;
  signal d_term0_n_100 : STD_LOGIC;
  signal d_term0_n_101 : STD_LOGIC;
  signal d_term0_n_102 : STD_LOGIC;
  signal d_term0_n_103 : STD_LOGIC;
  signal d_term0_n_104 : STD_LOGIC;
  signal d_term0_n_105 : STD_LOGIC;
  signal d_term0_n_106 : STD_LOGIC;
  signal d_term0_n_107 : STD_LOGIC;
  signal d_term0_n_108 : STD_LOGIC;
  signal d_term0_n_109 : STD_LOGIC;
  signal d_term0_n_11 : STD_LOGIC;
  signal d_term0_n_110 : STD_LOGIC;
  signal d_term0_n_111 : STD_LOGIC;
  signal d_term0_n_112 : STD_LOGIC;
  signal d_term0_n_113 : STD_LOGIC;
  signal d_term0_n_114 : STD_LOGIC;
  signal d_term0_n_115 : STD_LOGIC;
  signal d_term0_n_116 : STD_LOGIC;
  signal d_term0_n_117 : STD_LOGIC;
  signal d_term0_n_118 : STD_LOGIC;
  signal d_term0_n_119 : STD_LOGIC;
  signal d_term0_n_12 : STD_LOGIC;
  signal d_term0_n_120 : STD_LOGIC;
  signal d_term0_n_121 : STD_LOGIC;
  signal d_term0_n_122 : STD_LOGIC;
  signal d_term0_n_123 : STD_LOGIC;
  signal d_term0_n_124 : STD_LOGIC;
  signal d_term0_n_125 : STD_LOGIC;
  signal d_term0_n_126 : STD_LOGIC;
  signal d_term0_n_127 : STD_LOGIC;
  signal d_term0_n_128 : STD_LOGIC;
  signal d_term0_n_129 : STD_LOGIC;
  signal d_term0_n_13 : STD_LOGIC;
  signal d_term0_n_130 : STD_LOGIC;
  signal d_term0_n_131 : STD_LOGIC;
  signal d_term0_n_132 : STD_LOGIC;
  signal d_term0_n_133 : STD_LOGIC;
  signal d_term0_n_134 : STD_LOGIC;
  signal d_term0_n_135 : STD_LOGIC;
  signal d_term0_n_136 : STD_LOGIC;
  signal d_term0_n_137 : STD_LOGIC;
  signal d_term0_n_138 : STD_LOGIC;
  signal d_term0_n_139 : STD_LOGIC;
  signal d_term0_n_14 : STD_LOGIC;
  signal d_term0_n_140 : STD_LOGIC;
  signal d_term0_n_141 : STD_LOGIC;
  signal d_term0_n_142 : STD_LOGIC;
  signal d_term0_n_143 : STD_LOGIC;
  signal d_term0_n_144 : STD_LOGIC;
  signal d_term0_n_145 : STD_LOGIC;
  signal d_term0_n_146 : STD_LOGIC;
  signal d_term0_n_147 : STD_LOGIC;
  signal d_term0_n_148 : STD_LOGIC;
  signal d_term0_n_149 : STD_LOGIC;
  signal d_term0_n_15 : STD_LOGIC;
  signal d_term0_n_150 : STD_LOGIC;
  signal d_term0_n_151 : STD_LOGIC;
  signal d_term0_n_152 : STD_LOGIC;
  signal d_term0_n_153 : STD_LOGIC;
  signal d_term0_n_16 : STD_LOGIC;
  signal d_term0_n_17 : STD_LOGIC;
  signal d_term0_n_18 : STD_LOGIC;
  signal d_term0_n_19 : STD_LOGIC;
  signal d_term0_n_20 : STD_LOGIC;
  signal d_term0_n_21 : STD_LOGIC;
  signal d_term0_n_22 : STD_LOGIC;
  signal d_term0_n_23 : STD_LOGIC;
  signal d_term0_n_58 : STD_LOGIC;
  signal d_term0_n_59 : STD_LOGIC;
  signal d_term0_n_6 : STD_LOGIC;
  signal d_term0_n_60 : STD_LOGIC;
  signal d_term0_n_61 : STD_LOGIC;
  signal d_term0_n_62 : STD_LOGIC;
  signal d_term0_n_63 : STD_LOGIC;
  signal d_term0_n_64 : STD_LOGIC;
  signal d_term0_n_65 : STD_LOGIC;
  signal d_term0_n_66 : STD_LOGIC;
  signal d_term0_n_67 : STD_LOGIC;
  signal d_term0_n_68 : STD_LOGIC;
  signal d_term0_n_69 : STD_LOGIC;
  signal d_term0_n_7 : STD_LOGIC;
  signal d_term0_n_70 : STD_LOGIC;
  signal d_term0_n_71 : STD_LOGIC;
  signal d_term0_n_72 : STD_LOGIC;
  signal d_term0_n_73 : STD_LOGIC;
  signal d_term0_n_74 : STD_LOGIC;
  signal d_term0_n_75 : STD_LOGIC;
  signal d_term0_n_76 : STD_LOGIC;
  signal d_term0_n_77 : STD_LOGIC;
  signal d_term0_n_78 : STD_LOGIC;
  signal d_term0_n_79 : STD_LOGIC;
  signal d_term0_n_8 : STD_LOGIC;
  signal d_term0_n_80 : STD_LOGIC;
  signal d_term0_n_81 : STD_LOGIC;
  signal d_term0_n_82 : STD_LOGIC;
  signal d_term0_n_83 : STD_LOGIC;
  signal d_term0_n_84 : STD_LOGIC;
  signal d_term0_n_85 : STD_LOGIC;
  signal d_term0_n_86 : STD_LOGIC;
  signal d_term0_n_87 : STD_LOGIC;
  signal d_term0_n_88 : STD_LOGIC;
  signal d_term0_n_89 : STD_LOGIC;
  signal d_term0_n_9 : STD_LOGIC;
  signal d_term0_n_90 : STD_LOGIC;
  signal d_term0_n_91 : STD_LOGIC;
  signal d_term0_n_92 : STD_LOGIC;
  signal d_term0_n_93 : STD_LOGIC;
  signal d_term0_n_94 : STD_LOGIC;
  signal d_term0_n_95 : STD_LOGIC;
  signal d_term0_n_96 : STD_LOGIC;
  signal d_term0_n_97 : STD_LOGIC;
  signal d_term0_n_98 : STD_LOGIC;
  signal d_term0_n_99 : STD_LOGIC;
  signal d_term_interim_reg_n_58 : STD_LOGIC;
  signal d_term_interim_reg_n_59 : STD_LOGIC;
  signal d_term_interim_reg_n_60 : STD_LOGIC;
  signal d_term_interim_reg_n_61 : STD_LOGIC;
  signal d_term_interim_reg_n_62 : STD_LOGIC;
  signal d_term_interim_reg_n_63 : STD_LOGIC;
  signal d_term_interim_reg_n_64 : STD_LOGIC;
  signal d_term_interim_reg_n_65 : STD_LOGIC;
  signal d_term_interim_reg_n_66 : STD_LOGIC;
  signal d_term_interim_reg_n_67 : STD_LOGIC;
  signal d_term_interim_reg_n_68 : STD_LOGIC;
  signal d_term_interim_reg_n_69 : STD_LOGIC;
  signal d_term_interim_reg_n_70 : STD_LOGIC;
  signal d_term_interim_reg_n_71 : STD_LOGIC;
  signal d_term_interim_reg_n_72 : STD_LOGIC;
  signal d_term_interim_reg_n_73 : STD_LOGIC;
  signal d_term_interim_reg_n_74 : STD_LOGIC;
  signal d_term_interim_reg_n_75 : STD_LOGIC;
  signal d_term_interim_reg_n_76 : STD_LOGIC;
  signal d_term_interim_reg_n_77 : STD_LOGIC;
  signal d_term_interim_reg_n_78 : STD_LOGIC;
  signal d_term_interim_reg_n_79 : STD_LOGIC;
  signal d_term_interim_reg_n_80 : STD_LOGIC;
  signal d_term_interim_reg_n_81 : STD_LOGIC;
  signal d_term_interim_reg_n_82 : STD_LOGIC;
  signal d_term_interim_reg_n_83 : STD_LOGIC;
  signal d_term_interim_reg_n_84 : STD_LOGIC;
  signal d_term_interim_reg_n_85 : STD_LOGIC;
  signal d_term_interim_reg_n_86 : STD_LOGIC;
  signal d_term_interim_reg_n_87 : STD_LOGIC;
  signal d_term_interim_reg_n_88 : STD_LOGIC;
  signal d_term_interim_reg_n_89 : STD_LOGIC;
  signal d_term_interim_reg_n_90 : STD_LOGIC;
  signal i_term0_n_10 : STD_LOGIC;
  signal i_term0_n_100 : STD_LOGIC;
  signal i_term0_n_101 : STD_LOGIC;
  signal i_term0_n_102 : STD_LOGIC;
  signal i_term0_n_103 : STD_LOGIC;
  signal i_term0_n_104 : STD_LOGIC;
  signal i_term0_n_105 : STD_LOGIC;
  signal i_term0_n_106 : STD_LOGIC;
  signal i_term0_n_107 : STD_LOGIC;
  signal i_term0_n_108 : STD_LOGIC;
  signal i_term0_n_109 : STD_LOGIC;
  signal i_term0_n_11 : STD_LOGIC;
  signal i_term0_n_110 : STD_LOGIC;
  signal i_term0_n_111 : STD_LOGIC;
  signal i_term0_n_112 : STD_LOGIC;
  signal i_term0_n_113 : STD_LOGIC;
  signal i_term0_n_114 : STD_LOGIC;
  signal i_term0_n_115 : STD_LOGIC;
  signal i_term0_n_116 : STD_LOGIC;
  signal i_term0_n_117 : STD_LOGIC;
  signal i_term0_n_118 : STD_LOGIC;
  signal i_term0_n_119 : STD_LOGIC;
  signal i_term0_n_12 : STD_LOGIC;
  signal i_term0_n_120 : STD_LOGIC;
  signal i_term0_n_121 : STD_LOGIC;
  signal i_term0_n_122 : STD_LOGIC;
  signal i_term0_n_123 : STD_LOGIC;
  signal i_term0_n_124 : STD_LOGIC;
  signal i_term0_n_125 : STD_LOGIC;
  signal i_term0_n_126 : STD_LOGIC;
  signal i_term0_n_127 : STD_LOGIC;
  signal i_term0_n_128 : STD_LOGIC;
  signal i_term0_n_129 : STD_LOGIC;
  signal i_term0_n_13 : STD_LOGIC;
  signal i_term0_n_130 : STD_LOGIC;
  signal i_term0_n_131 : STD_LOGIC;
  signal i_term0_n_132 : STD_LOGIC;
  signal i_term0_n_133 : STD_LOGIC;
  signal i_term0_n_134 : STD_LOGIC;
  signal i_term0_n_135 : STD_LOGIC;
  signal i_term0_n_136 : STD_LOGIC;
  signal i_term0_n_137 : STD_LOGIC;
  signal i_term0_n_138 : STD_LOGIC;
  signal i_term0_n_139 : STD_LOGIC;
  signal i_term0_n_14 : STD_LOGIC;
  signal i_term0_n_140 : STD_LOGIC;
  signal i_term0_n_141 : STD_LOGIC;
  signal i_term0_n_142 : STD_LOGIC;
  signal i_term0_n_143 : STD_LOGIC;
  signal i_term0_n_144 : STD_LOGIC;
  signal i_term0_n_145 : STD_LOGIC;
  signal i_term0_n_146 : STD_LOGIC;
  signal i_term0_n_147 : STD_LOGIC;
  signal i_term0_n_148 : STD_LOGIC;
  signal i_term0_n_149 : STD_LOGIC;
  signal i_term0_n_15 : STD_LOGIC;
  signal i_term0_n_150 : STD_LOGIC;
  signal i_term0_n_151 : STD_LOGIC;
  signal i_term0_n_152 : STD_LOGIC;
  signal i_term0_n_153 : STD_LOGIC;
  signal i_term0_n_16 : STD_LOGIC;
  signal i_term0_n_17 : STD_LOGIC;
  signal i_term0_n_18 : STD_LOGIC;
  signal i_term0_n_19 : STD_LOGIC;
  signal i_term0_n_20 : STD_LOGIC;
  signal i_term0_n_21 : STD_LOGIC;
  signal i_term0_n_22 : STD_LOGIC;
  signal i_term0_n_23 : STD_LOGIC;
  signal i_term0_n_58 : STD_LOGIC;
  signal i_term0_n_59 : STD_LOGIC;
  signal i_term0_n_6 : STD_LOGIC;
  signal i_term0_n_60 : STD_LOGIC;
  signal i_term0_n_61 : STD_LOGIC;
  signal i_term0_n_62 : STD_LOGIC;
  signal i_term0_n_63 : STD_LOGIC;
  signal i_term0_n_64 : STD_LOGIC;
  signal i_term0_n_65 : STD_LOGIC;
  signal i_term0_n_66 : STD_LOGIC;
  signal i_term0_n_67 : STD_LOGIC;
  signal i_term0_n_68 : STD_LOGIC;
  signal i_term0_n_69 : STD_LOGIC;
  signal i_term0_n_7 : STD_LOGIC;
  signal i_term0_n_70 : STD_LOGIC;
  signal i_term0_n_71 : STD_LOGIC;
  signal i_term0_n_72 : STD_LOGIC;
  signal i_term0_n_73 : STD_LOGIC;
  signal i_term0_n_74 : STD_LOGIC;
  signal i_term0_n_75 : STD_LOGIC;
  signal i_term0_n_76 : STD_LOGIC;
  signal i_term0_n_77 : STD_LOGIC;
  signal i_term0_n_78 : STD_LOGIC;
  signal i_term0_n_79 : STD_LOGIC;
  signal i_term0_n_8 : STD_LOGIC;
  signal i_term0_n_80 : STD_LOGIC;
  signal i_term0_n_81 : STD_LOGIC;
  signal i_term0_n_82 : STD_LOGIC;
  signal i_term0_n_83 : STD_LOGIC;
  signal i_term0_n_84 : STD_LOGIC;
  signal i_term0_n_85 : STD_LOGIC;
  signal i_term0_n_86 : STD_LOGIC;
  signal i_term0_n_87 : STD_LOGIC;
  signal i_term0_n_88 : STD_LOGIC;
  signal i_term0_n_89 : STD_LOGIC;
  signal i_term0_n_9 : STD_LOGIC;
  signal i_term0_n_90 : STD_LOGIC;
  signal i_term0_n_91 : STD_LOGIC;
  signal i_term0_n_92 : STD_LOGIC;
  signal i_term0_n_93 : STD_LOGIC;
  signal i_term0_n_94 : STD_LOGIC;
  signal i_term0_n_95 : STD_LOGIC;
  signal i_term0_n_96 : STD_LOGIC;
  signal i_term0_n_97 : STD_LOGIC;
  signal i_term0_n_98 : STD_LOGIC;
  signal i_term0_n_99 : STD_LOGIC;
  signal i_term_interim_reg_n_58 : STD_LOGIC;
  signal i_term_interim_reg_n_59 : STD_LOGIC;
  signal i_term_interim_reg_n_60 : STD_LOGIC;
  signal i_term_interim_reg_n_61 : STD_LOGIC;
  signal i_term_interim_reg_n_62 : STD_LOGIC;
  signal i_term_interim_reg_n_63 : STD_LOGIC;
  signal i_term_interim_reg_n_64 : STD_LOGIC;
  signal i_term_interim_reg_n_65 : STD_LOGIC;
  signal i_term_interim_reg_n_66 : STD_LOGIC;
  signal i_term_interim_reg_n_67 : STD_LOGIC;
  signal i_term_interim_reg_n_68 : STD_LOGIC;
  signal i_term_interim_reg_n_69 : STD_LOGIC;
  signal i_term_interim_reg_n_70 : STD_LOGIC;
  signal i_term_interim_reg_n_71 : STD_LOGIC;
  signal i_term_interim_reg_n_72 : STD_LOGIC;
  signal i_term_interim_reg_n_73 : STD_LOGIC;
  signal i_term_interim_reg_n_74 : STD_LOGIC;
  signal i_term_interim_reg_n_75 : STD_LOGIC;
  signal i_term_interim_reg_n_76 : STD_LOGIC;
  signal i_term_interim_reg_n_77 : STD_LOGIC;
  signal i_term_interim_reg_n_78 : STD_LOGIC;
  signal i_term_interim_reg_n_79 : STD_LOGIC;
  signal i_term_interim_reg_n_80 : STD_LOGIC;
  signal i_term_interim_reg_n_81 : STD_LOGIC;
  signal i_term_interim_reg_n_82 : STD_LOGIC;
  signal i_term_interim_reg_n_83 : STD_LOGIC;
  signal i_term_interim_reg_n_84 : STD_LOGIC;
  signal i_term_interim_reg_n_85 : STD_LOGIC;
  signal i_term_interim_reg_n_86 : STD_LOGIC;
  signal i_term_interim_reg_n_87 : STD_LOGIC;
  signal i_term_interim_reg_n_88 : STD_LOGIC;
  signal i_term_interim_reg_n_89 : STD_LOGIC;
  signal i_term_interim_reg_n_90 : STD_LOGIC;
  signal p_term0_n_10 : STD_LOGIC;
  signal p_term0_n_100 : STD_LOGIC;
  signal p_term0_n_101 : STD_LOGIC;
  signal p_term0_n_102 : STD_LOGIC;
  signal p_term0_n_103 : STD_LOGIC;
  signal p_term0_n_104 : STD_LOGIC;
  signal p_term0_n_105 : STD_LOGIC;
  signal p_term0_n_106 : STD_LOGIC;
  signal p_term0_n_107 : STD_LOGIC;
  signal p_term0_n_108 : STD_LOGIC;
  signal p_term0_n_109 : STD_LOGIC;
  signal p_term0_n_11 : STD_LOGIC;
  signal p_term0_n_110 : STD_LOGIC;
  signal p_term0_n_111 : STD_LOGIC;
  signal p_term0_n_112 : STD_LOGIC;
  signal p_term0_n_113 : STD_LOGIC;
  signal p_term0_n_114 : STD_LOGIC;
  signal p_term0_n_115 : STD_LOGIC;
  signal p_term0_n_116 : STD_LOGIC;
  signal p_term0_n_117 : STD_LOGIC;
  signal p_term0_n_118 : STD_LOGIC;
  signal p_term0_n_119 : STD_LOGIC;
  signal p_term0_n_12 : STD_LOGIC;
  signal p_term0_n_120 : STD_LOGIC;
  signal p_term0_n_121 : STD_LOGIC;
  signal p_term0_n_122 : STD_LOGIC;
  signal p_term0_n_123 : STD_LOGIC;
  signal p_term0_n_124 : STD_LOGIC;
  signal p_term0_n_125 : STD_LOGIC;
  signal p_term0_n_126 : STD_LOGIC;
  signal p_term0_n_127 : STD_LOGIC;
  signal p_term0_n_128 : STD_LOGIC;
  signal p_term0_n_129 : STD_LOGIC;
  signal p_term0_n_13 : STD_LOGIC;
  signal p_term0_n_130 : STD_LOGIC;
  signal p_term0_n_131 : STD_LOGIC;
  signal p_term0_n_132 : STD_LOGIC;
  signal p_term0_n_133 : STD_LOGIC;
  signal p_term0_n_134 : STD_LOGIC;
  signal p_term0_n_135 : STD_LOGIC;
  signal p_term0_n_136 : STD_LOGIC;
  signal p_term0_n_137 : STD_LOGIC;
  signal p_term0_n_138 : STD_LOGIC;
  signal p_term0_n_139 : STD_LOGIC;
  signal p_term0_n_14 : STD_LOGIC;
  signal p_term0_n_140 : STD_LOGIC;
  signal p_term0_n_141 : STD_LOGIC;
  signal p_term0_n_142 : STD_LOGIC;
  signal p_term0_n_143 : STD_LOGIC;
  signal p_term0_n_144 : STD_LOGIC;
  signal p_term0_n_145 : STD_LOGIC;
  signal p_term0_n_146 : STD_LOGIC;
  signal p_term0_n_147 : STD_LOGIC;
  signal p_term0_n_148 : STD_LOGIC;
  signal p_term0_n_149 : STD_LOGIC;
  signal p_term0_n_15 : STD_LOGIC;
  signal p_term0_n_150 : STD_LOGIC;
  signal p_term0_n_151 : STD_LOGIC;
  signal p_term0_n_152 : STD_LOGIC;
  signal p_term0_n_153 : STD_LOGIC;
  signal p_term0_n_16 : STD_LOGIC;
  signal p_term0_n_17 : STD_LOGIC;
  signal p_term0_n_18 : STD_LOGIC;
  signal p_term0_n_19 : STD_LOGIC;
  signal p_term0_n_20 : STD_LOGIC;
  signal p_term0_n_21 : STD_LOGIC;
  signal p_term0_n_22 : STD_LOGIC;
  signal p_term0_n_23 : STD_LOGIC;
  signal p_term0_n_58 : STD_LOGIC;
  signal p_term0_n_59 : STD_LOGIC;
  signal p_term0_n_6 : STD_LOGIC;
  signal p_term0_n_60 : STD_LOGIC;
  signal p_term0_n_61 : STD_LOGIC;
  signal p_term0_n_62 : STD_LOGIC;
  signal p_term0_n_63 : STD_LOGIC;
  signal p_term0_n_64 : STD_LOGIC;
  signal p_term0_n_65 : STD_LOGIC;
  signal p_term0_n_66 : STD_LOGIC;
  signal p_term0_n_67 : STD_LOGIC;
  signal p_term0_n_68 : STD_LOGIC;
  signal p_term0_n_69 : STD_LOGIC;
  signal p_term0_n_7 : STD_LOGIC;
  signal p_term0_n_70 : STD_LOGIC;
  signal p_term0_n_71 : STD_LOGIC;
  signal p_term0_n_72 : STD_LOGIC;
  signal p_term0_n_73 : STD_LOGIC;
  signal p_term0_n_74 : STD_LOGIC;
  signal p_term0_n_75 : STD_LOGIC;
  signal p_term0_n_76 : STD_LOGIC;
  signal p_term0_n_77 : STD_LOGIC;
  signal p_term0_n_78 : STD_LOGIC;
  signal p_term0_n_79 : STD_LOGIC;
  signal p_term0_n_8 : STD_LOGIC;
  signal p_term0_n_80 : STD_LOGIC;
  signal p_term0_n_81 : STD_LOGIC;
  signal p_term0_n_82 : STD_LOGIC;
  signal p_term0_n_83 : STD_LOGIC;
  signal p_term0_n_84 : STD_LOGIC;
  signal p_term0_n_85 : STD_LOGIC;
  signal p_term0_n_86 : STD_LOGIC;
  signal p_term0_n_87 : STD_LOGIC;
  signal p_term0_n_88 : STD_LOGIC;
  signal p_term0_n_89 : STD_LOGIC;
  signal p_term0_n_9 : STD_LOGIC;
  signal p_term0_n_90 : STD_LOGIC;
  signal p_term0_n_91 : STD_LOGIC;
  signal p_term0_n_92 : STD_LOGIC;
  signal p_term0_n_93 : STD_LOGIC;
  signal p_term0_n_94 : STD_LOGIC;
  signal p_term0_n_95 : STD_LOGIC;
  signal p_term0_n_96 : STD_LOGIC;
  signal p_term0_n_97 : STD_LOGIC;
  signal p_term0_n_98 : STD_LOGIC;
  signal p_term0_n_99 : STD_LOGIC;
  signal p_term_interim_reg_n_58 : STD_LOGIC;
  signal p_term_interim_reg_n_59 : STD_LOGIC;
  signal p_term_interim_reg_n_60 : STD_LOGIC;
  signal p_term_interim_reg_n_61 : STD_LOGIC;
  signal p_term_interim_reg_n_62 : STD_LOGIC;
  signal p_term_interim_reg_n_63 : STD_LOGIC;
  signal p_term_interim_reg_n_64 : STD_LOGIC;
  signal p_term_interim_reg_n_65 : STD_LOGIC;
  signal p_term_interim_reg_n_66 : STD_LOGIC;
  signal p_term_interim_reg_n_67 : STD_LOGIC;
  signal p_term_interim_reg_n_68 : STD_LOGIC;
  signal p_term_interim_reg_n_69 : STD_LOGIC;
  signal p_term_interim_reg_n_70 : STD_LOGIC;
  signal p_term_interim_reg_n_71 : STD_LOGIC;
  signal p_term_interim_reg_n_72 : STD_LOGIC;
  signal p_term_interim_reg_n_73 : STD_LOGIC;
  signal p_term_interim_reg_n_74 : STD_LOGIC;
  signal p_term_interim_reg_n_75 : STD_LOGIC;
  signal p_term_interim_reg_n_76 : STD_LOGIC;
  signal p_term_interim_reg_n_77 : STD_LOGIC;
  signal p_term_interim_reg_n_78 : STD_LOGIC;
  signal p_term_interim_reg_n_79 : STD_LOGIC;
  signal p_term_interim_reg_n_80 : STD_LOGIC;
  signal p_term_interim_reg_n_81 : STD_LOGIC;
  signal p_term_interim_reg_n_82 : STD_LOGIC;
  signal p_term_interim_reg_n_83 : STD_LOGIC;
  signal p_term_interim_reg_n_84 : STD_LOGIC;
  signal p_term_interim_reg_n_85 : STD_LOGIC;
  signal p_term_interim_reg_n_86 : STD_LOGIC;
  signal p_term_interim_reg_n_87 : STD_LOGIC;
  signal p_term_interim_reg_n_88 : STD_LOGIC;
  signal p_term_interim_reg_n_89 : STD_LOGIC;
  signal p_term_interim_reg_n_90 : STD_LOGIC;
  signal NLW_d_term0_CARRYCASCOUT_UNCONNECTED : STD_LOGIC;
  signal NLW_d_term0_MULTSIGNOUT_UNCONNECTED : STD_LOGIC;
  signal NLW_d_term0_OVERFLOW_UNCONNECTED : STD_LOGIC;
  signal NLW_d_term0_PATTERNBDETECT_UNCONNECTED : STD_LOGIC;
  signal NLW_d_term0_PATTERNDETECT_UNCONNECTED : STD_LOGIC;
  signal NLW_d_term0_UNDERFLOW_UNCONNECTED : STD_LOGIC;
  signal NLW_d_term0_ACOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 29 downto 0 );
  signal NLW_d_term0_CARRYOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_d_term_interim_reg_CARRYCASCOUT_UNCONNECTED : STD_LOGIC;
  signal NLW_d_term_interim_reg_MULTSIGNOUT_UNCONNECTED : STD_LOGIC;
  signal NLW_d_term_interim_reg_OVERFLOW_UNCONNECTED : STD_LOGIC;
  signal NLW_d_term_interim_reg_PATTERNBDETECT_UNCONNECTED : STD_LOGIC;
  signal NLW_d_term_interim_reg_PATTERNDETECT_UNCONNECTED : STD_LOGIC;
  signal NLW_d_term_interim_reg_UNDERFLOW_UNCONNECTED : STD_LOGIC;
  signal NLW_d_term_interim_reg_ACOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 29 downto 0 );
  signal NLW_d_term_interim_reg_BCOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal NLW_d_term_interim_reg_CARRYOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_d_term_interim_reg_PCOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 47 downto 0 );
  signal NLW_i_term0_CARRYCASCOUT_UNCONNECTED : STD_LOGIC;
  signal NLW_i_term0_MULTSIGNOUT_UNCONNECTED : STD_LOGIC;
  signal NLW_i_term0_OVERFLOW_UNCONNECTED : STD_LOGIC;
  signal NLW_i_term0_PATTERNBDETECT_UNCONNECTED : STD_LOGIC;
  signal NLW_i_term0_PATTERNDETECT_UNCONNECTED : STD_LOGIC;
  signal NLW_i_term0_UNDERFLOW_UNCONNECTED : STD_LOGIC;
  signal NLW_i_term0_ACOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 29 downto 0 );
  signal NLW_i_term0_CARRYOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_i_term_interim_reg_CARRYCASCOUT_UNCONNECTED : STD_LOGIC;
  signal NLW_i_term_interim_reg_MULTSIGNOUT_UNCONNECTED : STD_LOGIC;
  signal NLW_i_term_interim_reg_OVERFLOW_UNCONNECTED : STD_LOGIC;
  signal NLW_i_term_interim_reg_PATTERNBDETECT_UNCONNECTED : STD_LOGIC;
  signal NLW_i_term_interim_reg_PATTERNDETECT_UNCONNECTED : STD_LOGIC;
  signal NLW_i_term_interim_reg_UNDERFLOW_UNCONNECTED : STD_LOGIC;
  signal NLW_i_term_interim_reg_ACOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 29 downto 0 );
  signal NLW_i_term_interim_reg_BCOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal NLW_i_term_interim_reg_CARRYOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_i_term_interim_reg_PCOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 47 downto 0 );
  signal NLW_p_term0_CARRYCASCOUT_UNCONNECTED : STD_LOGIC;
  signal NLW_p_term0_MULTSIGNOUT_UNCONNECTED : STD_LOGIC;
  signal NLW_p_term0_OVERFLOW_UNCONNECTED : STD_LOGIC;
  signal NLW_p_term0_PATTERNBDETECT_UNCONNECTED : STD_LOGIC;
  signal NLW_p_term0_PATTERNDETECT_UNCONNECTED : STD_LOGIC;
  signal NLW_p_term0_UNDERFLOW_UNCONNECTED : STD_LOGIC;
  signal NLW_p_term0_ACOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 29 downto 0 );
  signal NLW_p_term0_CARRYOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_p_term_interim_reg_CARRYCASCOUT_UNCONNECTED : STD_LOGIC;
  signal NLW_p_term_interim_reg_MULTSIGNOUT_UNCONNECTED : STD_LOGIC;
  signal NLW_p_term_interim_reg_OVERFLOW_UNCONNECTED : STD_LOGIC;
  signal NLW_p_term_interim_reg_PATTERNBDETECT_UNCONNECTED : STD_LOGIC;
  signal NLW_p_term_interim_reg_PATTERNDETECT_UNCONNECTED : STD_LOGIC;
  signal NLW_p_term_interim_reg_UNDERFLOW_UNCONNECTED : STD_LOGIC;
  signal NLW_p_term_interim_reg_ACOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 29 downto 0 );
  signal NLW_p_term_interim_reg_BCOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal NLW_p_term_interim_reg_CARRYOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_p_term_interim_reg_PCOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 47 downto 0 );
  attribute METHODOLOGY_DRC_VIOS : string;
  attribute METHODOLOGY_DRC_VIOS of d_term0 : label is "{SYNTH-11 {cell *THIS*}}";
  attribute METHODOLOGY_DRC_VIOS of i_term0 : label is "{SYNTH-11 {cell *THIS*}}";
  attribute METHODOLOGY_DRC_VIOS of p_term0 : label is "{SYNTH-11 {cell *THIS*}}";
begin
d_term0: unisim.vcomponents.DSP48E1
    generic map(
      ACASCREG => 1,
      ADREG => 1,
      ALUMODEREG => 0,
      AREG => 1,
      AUTORESET_PATDET => "NO_RESET",
      A_INPUT => "DIRECT",
      BCASCREG => 1,
      BREG => 1,
      B_INPUT => "DIRECT",
      CARRYINREG => 0,
      CARRYINSELREG => 0,
      CREG => 1,
      DREG => 1,
      INMODEREG => 0,
      MASK => X"3FFFFFFFFFFF",
      MREG => 0,
      OPMODEREG => 0,
      PATTERN => X"000000000000",
      PREG => 0,
      SEL_MASK => "MASK",
      SEL_PATTERN => "PATTERN",
      USE_DPORT => false,
      USE_MULT => "MULTIPLY",
      USE_PATTERN_DETECT => "NO_PATDET",
      USE_SIMD => "ONE48"
    )
        port map (
      A(29 downto 17) => B"0000000000000",
      A(16 downto 5) => p_0_in(11 downto 0),
      A(4 downto 0) => B"00000",
      ACIN(29 downto 0) => B"000000000000000000000000000000",
      ACOUT(29 downto 0) => NLW_d_term0_ACOUT_UNCONNECTED(29 downto 0),
      ALUMODE(3 downto 0) => B"0000",
      B(17 downto 8) => B"0000000000",
      B(7 downto 0) => kd_in_0(7 downto 0),
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17) => d_term0_n_6,
      BCOUT(16) => d_term0_n_7,
      BCOUT(15) => d_term0_n_8,
      BCOUT(14) => d_term0_n_9,
      BCOUT(13) => d_term0_n_10,
      BCOUT(12) => d_term0_n_11,
      BCOUT(11) => d_term0_n_12,
      BCOUT(10) => d_term0_n_13,
      BCOUT(9) => d_term0_n_14,
      BCOUT(8) => d_term0_n_15,
      BCOUT(7) => d_term0_n_16,
      BCOUT(6) => d_term0_n_17,
      BCOUT(5) => d_term0_n_18,
      BCOUT(4) => d_term0_n_19,
      BCOUT(3) => d_term0_n_20,
      BCOUT(2) => d_term0_n_21,
      BCOUT(1) => d_term0_n_22,
      BCOUT(0) => d_term0_n_23,
      C(47 downto 0) => B"111111111111111111111111111111111111111111111111",
      CARRYCASCIN => '0',
      CARRYCASCOUT => NLW_d_term0_CARRYCASCOUT_UNCONNECTED,
      CARRYIN => '0',
      CARRYINSEL(2 downto 0) => B"000",
      CARRYOUT(3 downto 0) => NLW_d_term0_CARRYOUT_UNCONNECTED(3 downto 0),
      CEA1 => '0',
      CEA2 => E(0),
      CEAD => '0',
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => '1',
      CEC => '0',
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '0',
      CEINMODE => '0',
      CEM => '0',
      CEP => '0',
      CLK => sys_clk(0),
      D(24 downto 0) => B"0000000000000000000000000",
      INMODE(4 downto 0) => B"00000",
      MULTSIGNIN => '0',
      MULTSIGNOUT => NLW_d_term0_MULTSIGNOUT_UNCONNECTED,
      OPMODE(6 downto 0) => B"0000101",
      OVERFLOW => NLW_d_term0_OVERFLOW_UNCONNECTED,
      P(47) => d_term0_n_58,
      P(46) => d_term0_n_59,
      P(45) => d_term0_n_60,
      P(44) => d_term0_n_61,
      P(43) => d_term0_n_62,
      P(42) => d_term0_n_63,
      P(41) => d_term0_n_64,
      P(40) => d_term0_n_65,
      P(39) => d_term0_n_66,
      P(38) => d_term0_n_67,
      P(37) => d_term0_n_68,
      P(36) => d_term0_n_69,
      P(35) => d_term0_n_70,
      P(34) => d_term0_n_71,
      P(33) => d_term0_n_72,
      P(32) => d_term0_n_73,
      P(31) => d_term0_n_74,
      P(30) => d_term0_n_75,
      P(29) => d_term0_n_76,
      P(28) => d_term0_n_77,
      P(27) => d_term0_n_78,
      P(26) => d_term0_n_79,
      P(25) => d_term0_n_80,
      P(24) => d_term0_n_81,
      P(23) => d_term0_n_82,
      P(22) => d_term0_n_83,
      P(21) => d_term0_n_84,
      P(20) => d_term0_n_85,
      P(19) => d_term0_n_86,
      P(18) => d_term0_n_87,
      P(17) => d_term0_n_88,
      P(16) => d_term0_n_89,
      P(15) => d_term0_n_90,
      P(14) => d_term0_n_91,
      P(13) => d_term0_n_92,
      P(12) => d_term0_n_93,
      P(11) => d_term0_n_94,
      P(10) => d_term0_n_95,
      P(9) => d_term0_n_96,
      P(8) => d_term0_n_97,
      P(7) => d_term0_n_98,
      P(6) => d_term0_n_99,
      P(5) => d_term0_n_100,
      P(4) => d_term0_n_101,
      P(3) => d_term0_n_102,
      P(2) => d_term0_n_103,
      P(1) => d_term0_n_104,
      P(0) => d_term0_n_105,
      PATTERNBDETECT => NLW_d_term0_PATTERNBDETECT_UNCONNECTED,
      PATTERNDETECT => NLW_d_term0_PATTERNDETECT_UNCONNECTED,
      PCIN(47 downto 0) => B"000000000000000000000000000000000000000000000000",
      PCOUT(47) => d_term0_n_106,
      PCOUT(46) => d_term0_n_107,
      PCOUT(45) => d_term0_n_108,
      PCOUT(44) => d_term0_n_109,
      PCOUT(43) => d_term0_n_110,
      PCOUT(42) => d_term0_n_111,
      PCOUT(41) => d_term0_n_112,
      PCOUT(40) => d_term0_n_113,
      PCOUT(39) => d_term0_n_114,
      PCOUT(38) => d_term0_n_115,
      PCOUT(37) => d_term0_n_116,
      PCOUT(36) => d_term0_n_117,
      PCOUT(35) => d_term0_n_118,
      PCOUT(34) => d_term0_n_119,
      PCOUT(33) => d_term0_n_120,
      PCOUT(32) => d_term0_n_121,
      PCOUT(31) => d_term0_n_122,
      PCOUT(30) => d_term0_n_123,
      PCOUT(29) => d_term0_n_124,
      PCOUT(28) => d_term0_n_125,
      PCOUT(27) => d_term0_n_126,
      PCOUT(26) => d_term0_n_127,
      PCOUT(25) => d_term0_n_128,
      PCOUT(24) => d_term0_n_129,
      PCOUT(23) => d_term0_n_130,
      PCOUT(22) => d_term0_n_131,
      PCOUT(21) => d_term0_n_132,
      PCOUT(20) => d_term0_n_133,
      PCOUT(19) => d_term0_n_134,
      PCOUT(18) => d_term0_n_135,
      PCOUT(17) => d_term0_n_136,
      PCOUT(16) => d_term0_n_137,
      PCOUT(15) => d_term0_n_138,
      PCOUT(14) => d_term0_n_139,
      PCOUT(13) => d_term0_n_140,
      PCOUT(12) => d_term0_n_141,
      PCOUT(11) => d_term0_n_142,
      PCOUT(10) => d_term0_n_143,
      PCOUT(9) => d_term0_n_144,
      PCOUT(8) => d_term0_n_145,
      PCOUT(7) => d_term0_n_146,
      PCOUT(6) => d_term0_n_147,
      PCOUT(5) => d_term0_n_148,
      PCOUT(4) => d_term0_n_149,
      PCOUT(3) => d_term0_n_150,
      PCOUT(2) => d_term0_n_151,
      PCOUT(1) => d_term0_n_152,
      PCOUT(0) => d_term0_n_153,
      RSTA => '0',
      RSTALLCARRYIN => '0',
      RSTALUMODE => '0',
      RSTB => '0',
      RSTC => '0',
      RSTCTRL => '0',
      RSTD => '0',
      RSTINMODE => '0',
      RSTM => '0',
      RSTP => '0',
      UNDERFLOW => NLW_d_term0_UNDERFLOW_UNCONNECTED
    );
d_term_interim_reg: unisim.vcomponents.DSP48E1
    generic map(
      ACASCREG => 1,
      ADREG => 1,
      ALUMODEREG => 0,
      AREG => 1,
      AUTORESET_PATDET => "NO_RESET",
      A_INPUT => "DIRECT",
      BCASCREG => 0,
      BREG => 0,
      B_INPUT => "CASCADE",
      CARRYINREG => 0,
      CARRYINSELREG => 0,
      CREG => 1,
      DREG => 1,
      INMODEREG => 0,
      MASK => X"3FFFFFFFFFFF",
      MREG => 0,
      OPMODEREG => 0,
      PATTERN => X"000000000000",
      PREG => 1,
      SEL_MASK => "MASK",
      SEL_PATTERN => "PATTERN",
      USE_DPORT => false,
      USE_MULT => "MULTIPLY",
      USE_PATTERN_DETECT => "NO_PATDET",
      USE_SIMD => "ONE48"
    )
        port map (
      A(29) => p_0_in(26),
      A(28) => p_0_in(26),
      A(27) => p_0_in(26),
      A(26) => p_0_in(26),
      A(25) => p_0_in(26),
      A(24) => p_0_in(26),
      A(23) => p_0_in(26),
      A(22) => p_0_in(26),
      A(21) => p_0_in(26),
      A(20) => p_0_in(26),
      A(19) => p_0_in(26),
      A(18) => p_0_in(26),
      A(17) => p_0_in(26),
      A(16) => p_0_in(26),
      A(15) => p_0_in(26),
      A(14 downto 0) => p_0_in(26 downto 12),
      ACIN(29 downto 0) => B"000000000000000000000000000000",
      ACOUT(29 downto 0) => NLW_d_term_interim_reg_ACOUT_UNCONNECTED(29 downto 0),
      ALUMODE(3 downto 0) => B"0000",
      B(17 downto 0) => B"000000000000000000",
      BCIN(17) => d_term0_n_6,
      BCIN(16) => d_term0_n_7,
      BCIN(15) => d_term0_n_8,
      BCIN(14) => d_term0_n_9,
      BCIN(13) => d_term0_n_10,
      BCIN(12) => d_term0_n_11,
      BCIN(11) => d_term0_n_12,
      BCIN(10) => d_term0_n_13,
      BCIN(9) => d_term0_n_14,
      BCIN(8) => d_term0_n_15,
      BCIN(7) => d_term0_n_16,
      BCIN(6) => d_term0_n_17,
      BCIN(5) => d_term0_n_18,
      BCIN(4) => d_term0_n_19,
      BCIN(3) => d_term0_n_20,
      BCIN(2) => d_term0_n_21,
      BCIN(1) => d_term0_n_22,
      BCIN(0) => d_term0_n_23,
      BCOUT(17 downto 0) => NLW_d_term_interim_reg_BCOUT_UNCONNECTED(17 downto 0),
      C(47 downto 0) => B"111111111111111111111111111111111111111111111111",
      CARRYCASCIN => '0',
      CARRYCASCOUT => NLW_d_term_interim_reg_CARRYCASCOUT_UNCONNECTED,
      CARRYIN => '0',
      CARRYINSEL(2 downto 0) => B"000",
      CARRYOUT(3 downto 0) => NLW_d_term_interim_reg_CARRYOUT_UNCONNECTED(3 downto 0),
      CEA1 => '0',
      CEA2 => E(0),
      CEAD => '0',
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => '0',
      CEC => '0',
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '0',
      CEINMODE => '0',
      CEM => '0',
      CEP => '1',
      CLK => sys_clk(0),
      D(24 downto 0) => B"0000000000000000000000000",
      INMODE(4 downto 0) => B"00000",
      MULTSIGNIN => '0',
      MULTSIGNOUT => NLW_d_term_interim_reg_MULTSIGNOUT_UNCONNECTED,
      OPMODE(6 downto 0) => B"1010101",
      OVERFLOW => NLW_d_term_interim_reg_OVERFLOW_UNCONNECTED,
      P(47) => d_term_interim_reg_n_58,
      P(46) => d_term_interim_reg_n_59,
      P(45) => d_term_interim_reg_n_60,
      P(44) => d_term_interim_reg_n_61,
      P(43) => d_term_interim_reg_n_62,
      P(42) => d_term_interim_reg_n_63,
      P(41) => d_term_interim_reg_n_64,
      P(40) => d_term_interim_reg_n_65,
      P(39) => d_term_interim_reg_n_66,
      P(38) => d_term_interim_reg_n_67,
      P(37) => d_term_interim_reg_n_68,
      P(36) => d_term_interim_reg_n_69,
      P(35) => d_term_interim_reg_n_70,
      P(34) => d_term_interim_reg_n_71,
      P(33) => d_term_interim_reg_n_72,
      P(32) => d_term_interim_reg_n_73,
      P(31) => d_term_interim_reg_n_74,
      P(30) => d_term_interim_reg_n_75,
      P(29) => d_term_interim_reg_n_76,
      P(28) => d_term_interim_reg_n_77,
      P(27) => d_term_interim_reg_n_78,
      P(26) => d_term_interim_reg_n_79,
      P(25) => d_term_interim_reg_n_80,
      P(24) => d_term_interim_reg_n_81,
      P(23) => d_term_interim_reg_n_82,
      P(22) => d_term_interim_reg_n_83,
      P(21) => d_term_interim_reg_n_84,
      P(20) => d_term_interim_reg_n_85,
      P(19) => d_term_interim_reg_n_86,
      P(18) => d_term_interim_reg_n_87,
      P(17) => d_term_interim_reg_n_88,
      P(16) => d_term_interim_reg_n_89,
      P(15) => d_term_interim_reg_n_90,
      P(14 downto 0) => d_term_interim_reg_0(31 downto 17),
      PATTERNBDETECT => NLW_d_term_interim_reg_PATTERNBDETECT_UNCONNECTED,
      PATTERNDETECT => NLW_d_term_interim_reg_PATTERNDETECT_UNCONNECTED,
      PCIN(47) => d_term0_n_106,
      PCIN(46) => d_term0_n_107,
      PCIN(45) => d_term0_n_108,
      PCIN(44) => d_term0_n_109,
      PCIN(43) => d_term0_n_110,
      PCIN(42) => d_term0_n_111,
      PCIN(41) => d_term0_n_112,
      PCIN(40) => d_term0_n_113,
      PCIN(39) => d_term0_n_114,
      PCIN(38) => d_term0_n_115,
      PCIN(37) => d_term0_n_116,
      PCIN(36) => d_term0_n_117,
      PCIN(35) => d_term0_n_118,
      PCIN(34) => d_term0_n_119,
      PCIN(33) => d_term0_n_120,
      PCIN(32) => d_term0_n_121,
      PCIN(31) => d_term0_n_122,
      PCIN(30) => d_term0_n_123,
      PCIN(29) => d_term0_n_124,
      PCIN(28) => d_term0_n_125,
      PCIN(27) => d_term0_n_126,
      PCIN(26) => d_term0_n_127,
      PCIN(25) => d_term0_n_128,
      PCIN(24) => d_term0_n_129,
      PCIN(23) => d_term0_n_130,
      PCIN(22) => d_term0_n_131,
      PCIN(21) => d_term0_n_132,
      PCIN(20) => d_term0_n_133,
      PCIN(19) => d_term0_n_134,
      PCIN(18) => d_term0_n_135,
      PCIN(17) => d_term0_n_136,
      PCIN(16) => d_term0_n_137,
      PCIN(15) => d_term0_n_138,
      PCIN(14) => d_term0_n_139,
      PCIN(13) => d_term0_n_140,
      PCIN(12) => d_term0_n_141,
      PCIN(11) => d_term0_n_142,
      PCIN(10) => d_term0_n_143,
      PCIN(9) => d_term0_n_144,
      PCIN(8) => d_term0_n_145,
      PCIN(7) => d_term0_n_146,
      PCIN(6) => d_term0_n_147,
      PCIN(5) => d_term0_n_148,
      PCIN(4) => d_term0_n_149,
      PCIN(3) => d_term0_n_150,
      PCIN(2) => d_term0_n_151,
      PCIN(1) => d_term0_n_152,
      PCIN(0) => d_term0_n_153,
      PCOUT(47 downto 0) => NLW_d_term_interim_reg_PCOUT_UNCONNECTED(47 downto 0),
      RSTA => '0',
      RSTALLCARRYIN => '0',
      RSTALUMODE => '0',
      RSTB => '0',
      RSTC => '0',
      RSTCTRL => '0',
      RSTD => '0',
      RSTINMODE => '0',
      RSTM => '0',
      RSTP => '0',
      UNDERFLOW => NLW_d_term_interim_reg_UNDERFLOW_UNCONNECTED
    );
\d_term_interim_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => sys_clk(0),
      CE => '1',
      D => d_term0_n_105,
      Q => d_term_interim_reg_0(0),
      R => '0'
    );
\d_term_interim_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => sys_clk(0),
      CE => '1',
      D => d_term0_n_95,
      Q => d_term_interim_reg_0(10),
      R => '0'
    );
\d_term_interim_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => sys_clk(0),
      CE => '1',
      D => d_term0_n_94,
      Q => d_term_interim_reg_0(11),
      R => '0'
    );
\d_term_interim_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => sys_clk(0),
      CE => '1',
      D => d_term0_n_93,
      Q => d_term_interim_reg_0(12),
      R => '0'
    );
\d_term_interim_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => sys_clk(0),
      CE => '1',
      D => d_term0_n_92,
      Q => d_term_interim_reg_0(13),
      R => '0'
    );
\d_term_interim_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => sys_clk(0),
      CE => '1',
      D => d_term0_n_91,
      Q => d_term_interim_reg_0(14),
      R => '0'
    );
\d_term_interim_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => sys_clk(0),
      CE => '1',
      D => d_term0_n_90,
      Q => d_term_interim_reg_0(15),
      R => '0'
    );
\d_term_interim_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => sys_clk(0),
      CE => '1',
      D => d_term0_n_89,
      Q => d_term_interim_reg_0(16),
      R => '0'
    );
\d_term_interim_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => sys_clk(0),
      CE => '1',
      D => d_term0_n_104,
      Q => d_term_interim_reg_0(1),
      R => '0'
    );
\d_term_interim_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => sys_clk(0),
      CE => '1',
      D => d_term0_n_103,
      Q => d_term_interim_reg_0(2),
      R => '0'
    );
\d_term_interim_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => sys_clk(0),
      CE => '1',
      D => d_term0_n_102,
      Q => d_term_interim_reg_0(3),
      R => '0'
    );
\d_term_interim_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => sys_clk(0),
      CE => '1',
      D => d_term0_n_101,
      Q => d_term_interim_reg_0(4),
      R => '0'
    );
\d_term_interim_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => sys_clk(0),
      CE => '1',
      D => d_term0_n_100,
      Q => d_term_interim_reg_0(5),
      R => '0'
    );
\d_term_interim_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => sys_clk(0),
      CE => '1',
      D => d_term0_n_99,
      Q => d_term_interim_reg_0(6),
      R => '0'
    );
\d_term_interim_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => sys_clk(0),
      CE => '1',
      D => d_term0_n_98,
      Q => d_term_interim_reg_0(7),
      R => '0'
    );
\d_term_interim_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => sys_clk(0),
      CE => '1',
      D => d_term0_n_97,
      Q => d_term_interim_reg_0(8),
      R => '0'
    );
\d_term_interim_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => sys_clk(0),
      CE => '1',
      D => d_term0_n_96,
      Q => d_term_interim_reg_0(9),
      R => '0'
    );
i_term0: unisim.vcomponents.DSP48E1
    generic map(
      ACASCREG => 1,
      ADREG => 1,
      ALUMODEREG => 0,
      AREG => 1,
      AUTORESET_PATDET => "NO_RESET",
      A_INPUT => "DIRECT",
      BCASCREG => 1,
      BREG => 1,
      B_INPUT => "DIRECT",
      CARRYINREG => 0,
      CARRYINSELREG => 0,
      CREG => 1,
      DREG => 1,
      INMODEREG => 0,
      MASK => X"3FFFFFFFFFFF",
      MREG => 0,
      OPMODEREG => 0,
      PATTERN => X"000000000000",
      PREG => 0,
      SEL_MASK => "MASK",
      SEL_PATTERN => "PATTERN",
      USE_DPORT => false,
      USE_MULT => "MULTIPLY",
      USE_PATTERN_DETECT => "NO_PATDET",
      USE_SIMD => "ONE48"
    )
        port map (
      A(29 downto 17) => B"0000000000000",
      A(16 downto 0) => D(16 downto 0),
      ACIN(29 downto 0) => B"000000000000000000000000000000",
      ACOUT(29 downto 0) => NLW_i_term0_ACOUT_UNCONNECTED(29 downto 0),
      ALUMODE(3 downto 0) => B"0000",
      B(17 downto 8) => B"0000000000",
      B(7 downto 0) => ki_in_0(7 downto 0),
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17) => i_term0_n_6,
      BCOUT(16) => i_term0_n_7,
      BCOUT(15) => i_term0_n_8,
      BCOUT(14) => i_term0_n_9,
      BCOUT(13) => i_term0_n_10,
      BCOUT(12) => i_term0_n_11,
      BCOUT(11) => i_term0_n_12,
      BCOUT(10) => i_term0_n_13,
      BCOUT(9) => i_term0_n_14,
      BCOUT(8) => i_term0_n_15,
      BCOUT(7) => i_term0_n_16,
      BCOUT(6) => i_term0_n_17,
      BCOUT(5) => i_term0_n_18,
      BCOUT(4) => i_term0_n_19,
      BCOUT(3) => i_term0_n_20,
      BCOUT(2) => i_term0_n_21,
      BCOUT(1) => i_term0_n_22,
      BCOUT(0) => i_term0_n_23,
      C(47 downto 0) => B"111111111111111111111111111111111111111111111111",
      CARRYCASCIN => '0',
      CARRYCASCOUT => NLW_i_term0_CARRYCASCOUT_UNCONNECTED,
      CARRYIN => '0',
      CARRYINSEL(2 downto 0) => B"000",
      CARRYOUT(3 downto 0) => NLW_i_term0_CARRYOUT_UNCONNECTED(3 downto 0),
      CEA1 => '0',
      CEA2 => '1',
      CEAD => '0',
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => '1',
      CEC => '0',
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '0',
      CEINMODE => '0',
      CEM => '0',
      CEP => '0',
      CLK => sys_clk(0),
      D(24 downto 0) => B"0000000000000000000000000",
      INMODE(4 downto 0) => B"00000",
      MULTSIGNIN => '0',
      MULTSIGNOUT => NLW_i_term0_MULTSIGNOUT_UNCONNECTED,
      OPMODE(6 downto 0) => B"0000101",
      OVERFLOW => NLW_i_term0_OVERFLOW_UNCONNECTED,
      P(47) => i_term0_n_58,
      P(46) => i_term0_n_59,
      P(45) => i_term0_n_60,
      P(44) => i_term0_n_61,
      P(43) => i_term0_n_62,
      P(42) => i_term0_n_63,
      P(41) => i_term0_n_64,
      P(40) => i_term0_n_65,
      P(39) => i_term0_n_66,
      P(38) => i_term0_n_67,
      P(37) => i_term0_n_68,
      P(36) => i_term0_n_69,
      P(35) => i_term0_n_70,
      P(34) => i_term0_n_71,
      P(33) => i_term0_n_72,
      P(32) => i_term0_n_73,
      P(31) => i_term0_n_74,
      P(30) => i_term0_n_75,
      P(29) => i_term0_n_76,
      P(28) => i_term0_n_77,
      P(27) => i_term0_n_78,
      P(26) => i_term0_n_79,
      P(25) => i_term0_n_80,
      P(24) => i_term0_n_81,
      P(23) => i_term0_n_82,
      P(22) => i_term0_n_83,
      P(21) => i_term0_n_84,
      P(20) => i_term0_n_85,
      P(19) => i_term0_n_86,
      P(18) => i_term0_n_87,
      P(17) => i_term0_n_88,
      P(16) => i_term0_n_89,
      P(15) => i_term0_n_90,
      P(14) => i_term0_n_91,
      P(13) => i_term0_n_92,
      P(12) => i_term0_n_93,
      P(11) => i_term0_n_94,
      P(10) => i_term0_n_95,
      P(9) => i_term0_n_96,
      P(8) => i_term0_n_97,
      P(7) => i_term0_n_98,
      P(6) => i_term0_n_99,
      P(5) => i_term0_n_100,
      P(4) => i_term0_n_101,
      P(3) => i_term0_n_102,
      P(2) => i_term0_n_103,
      P(1) => i_term0_n_104,
      P(0) => i_term0_n_105,
      PATTERNBDETECT => NLW_i_term0_PATTERNBDETECT_UNCONNECTED,
      PATTERNDETECT => NLW_i_term0_PATTERNDETECT_UNCONNECTED,
      PCIN(47 downto 0) => B"000000000000000000000000000000000000000000000000",
      PCOUT(47) => i_term0_n_106,
      PCOUT(46) => i_term0_n_107,
      PCOUT(45) => i_term0_n_108,
      PCOUT(44) => i_term0_n_109,
      PCOUT(43) => i_term0_n_110,
      PCOUT(42) => i_term0_n_111,
      PCOUT(41) => i_term0_n_112,
      PCOUT(40) => i_term0_n_113,
      PCOUT(39) => i_term0_n_114,
      PCOUT(38) => i_term0_n_115,
      PCOUT(37) => i_term0_n_116,
      PCOUT(36) => i_term0_n_117,
      PCOUT(35) => i_term0_n_118,
      PCOUT(34) => i_term0_n_119,
      PCOUT(33) => i_term0_n_120,
      PCOUT(32) => i_term0_n_121,
      PCOUT(31) => i_term0_n_122,
      PCOUT(30) => i_term0_n_123,
      PCOUT(29) => i_term0_n_124,
      PCOUT(28) => i_term0_n_125,
      PCOUT(27) => i_term0_n_126,
      PCOUT(26) => i_term0_n_127,
      PCOUT(25) => i_term0_n_128,
      PCOUT(24) => i_term0_n_129,
      PCOUT(23) => i_term0_n_130,
      PCOUT(22) => i_term0_n_131,
      PCOUT(21) => i_term0_n_132,
      PCOUT(20) => i_term0_n_133,
      PCOUT(19) => i_term0_n_134,
      PCOUT(18) => i_term0_n_135,
      PCOUT(17) => i_term0_n_136,
      PCOUT(16) => i_term0_n_137,
      PCOUT(15) => i_term0_n_138,
      PCOUT(14) => i_term0_n_139,
      PCOUT(13) => i_term0_n_140,
      PCOUT(12) => i_term0_n_141,
      PCOUT(11) => i_term0_n_142,
      PCOUT(10) => i_term0_n_143,
      PCOUT(9) => i_term0_n_144,
      PCOUT(8) => i_term0_n_145,
      PCOUT(7) => i_term0_n_146,
      PCOUT(6) => i_term0_n_147,
      PCOUT(5) => i_term0_n_148,
      PCOUT(4) => i_term0_n_149,
      PCOUT(3) => i_term0_n_150,
      PCOUT(2) => i_term0_n_151,
      PCOUT(1) => i_term0_n_152,
      PCOUT(0) => i_term0_n_153,
      RSTA => SR(0),
      RSTALLCARRYIN => '0',
      RSTALUMODE => '0',
      RSTB => '0',
      RSTC => '0',
      RSTCTRL => '0',
      RSTD => '0',
      RSTINMODE => '0',
      RSTM => '0',
      RSTP => '0',
      UNDERFLOW => NLW_i_term0_UNDERFLOW_UNCONNECTED
    );
i_term_interim_reg: unisim.vcomponents.DSP48E1
    generic map(
      ACASCREG => 1,
      ADREG => 1,
      ALUMODEREG => 0,
      AREG => 1,
      AUTORESET_PATDET => "NO_RESET",
      A_INPUT => "DIRECT",
      BCASCREG => 0,
      BREG => 0,
      B_INPUT => "CASCADE",
      CARRYINREG => 0,
      CARRYINSELREG => 0,
      CREG => 1,
      DREG => 1,
      INMODEREG => 0,
      MASK => X"3FFFFFFFFFFF",
      MREG => 0,
      OPMODEREG => 0,
      PATTERN => X"000000000000",
      PREG => 1,
      SEL_MASK => "MASK",
      SEL_PATTERN => "PATTERN",
      USE_DPORT => false,
      USE_MULT => "MULTIPLY",
      USE_PATTERN_DETECT => "NO_PATDET",
      USE_SIMD => "ONE48"
    )
        port map (
      A(29) => D(31),
      A(28) => D(31),
      A(27) => D(31),
      A(26) => D(31),
      A(25) => D(31),
      A(24) => D(31),
      A(23) => D(31),
      A(22) => D(31),
      A(21) => D(31),
      A(20) => D(31),
      A(19) => D(31),
      A(18) => D(31),
      A(17) => D(31),
      A(16) => D(31),
      A(15) => D(31),
      A(14 downto 0) => D(31 downto 17),
      ACIN(29 downto 0) => B"000000000000000000000000000000",
      ACOUT(29 downto 0) => NLW_i_term_interim_reg_ACOUT_UNCONNECTED(29 downto 0),
      ALUMODE(3 downto 0) => B"0000",
      B(17 downto 0) => B"000000000000000000",
      BCIN(17) => i_term0_n_6,
      BCIN(16) => i_term0_n_7,
      BCIN(15) => i_term0_n_8,
      BCIN(14) => i_term0_n_9,
      BCIN(13) => i_term0_n_10,
      BCIN(12) => i_term0_n_11,
      BCIN(11) => i_term0_n_12,
      BCIN(10) => i_term0_n_13,
      BCIN(9) => i_term0_n_14,
      BCIN(8) => i_term0_n_15,
      BCIN(7) => i_term0_n_16,
      BCIN(6) => i_term0_n_17,
      BCIN(5) => i_term0_n_18,
      BCIN(4) => i_term0_n_19,
      BCIN(3) => i_term0_n_20,
      BCIN(2) => i_term0_n_21,
      BCIN(1) => i_term0_n_22,
      BCIN(0) => i_term0_n_23,
      BCOUT(17 downto 0) => NLW_i_term_interim_reg_BCOUT_UNCONNECTED(17 downto 0),
      C(47 downto 0) => B"111111111111111111111111111111111111111111111111",
      CARRYCASCIN => '0',
      CARRYCASCOUT => NLW_i_term_interim_reg_CARRYCASCOUT_UNCONNECTED,
      CARRYIN => '0',
      CARRYINSEL(2 downto 0) => B"000",
      CARRYOUT(3 downto 0) => NLW_i_term_interim_reg_CARRYOUT_UNCONNECTED(3 downto 0),
      CEA1 => '0',
      CEA2 => '1',
      CEAD => '0',
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => '0',
      CEC => '0',
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '0',
      CEINMODE => '0',
      CEM => '0',
      CEP => '1',
      CLK => sys_clk(0),
      D(24 downto 0) => B"0000000000000000000000000",
      INMODE(4 downto 0) => B"00000",
      MULTSIGNIN => '0',
      MULTSIGNOUT => NLW_i_term_interim_reg_MULTSIGNOUT_UNCONNECTED,
      OPMODE(6 downto 0) => B"1010101",
      OVERFLOW => NLW_i_term_interim_reg_OVERFLOW_UNCONNECTED,
      P(47) => i_term_interim_reg_n_58,
      P(46) => i_term_interim_reg_n_59,
      P(45) => i_term_interim_reg_n_60,
      P(44) => i_term_interim_reg_n_61,
      P(43) => i_term_interim_reg_n_62,
      P(42) => i_term_interim_reg_n_63,
      P(41) => i_term_interim_reg_n_64,
      P(40) => i_term_interim_reg_n_65,
      P(39) => i_term_interim_reg_n_66,
      P(38) => i_term_interim_reg_n_67,
      P(37) => i_term_interim_reg_n_68,
      P(36) => i_term_interim_reg_n_69,
      P(35) => i_term_interim_reg_n_70,
      P(34) => i_term_interim_reg_n_71,
      P(33) => i_term_interim_reg_n_72,
      P(32) => i_term_interim_reg_n_73,
      P(31) => i_term_interim_reg_n_74,
      P(30) => i_term_interim_reg_n_75,
      P(29) => i_term_interim_reg_n_76,
      P(28) => i_term_interim_reg_n_77,
      P(27) => i_term_interim_reg_n_78,
      P(26) => i_term_interim_reg_n_79,
      P(25) => i_term_interim_reg_n_80,
      P(24) => i_term_interim_reg_n_81,
      P(23) => i_term_interim_reg_n_82,
      P(22) => i_term_interim_reg_n_83,
      P(21) => i_term_interim_reg_n_84,
      P(20) => i_term_interim_reg_n_85,
      P(19) => i_term_interim_reg_n_86,
      P(18) => i_term_interim_reg_n_87,
      P(17) => i_term_interim_reg_n_88,
      P(16) => i_term_interim_reg_n_89,
      P(15) => i_term_interim_reg_n_90,
      P(14 downto 0) => i_term_interim_reg_0(31 downto 17),
      PATTERNBDETECT => NLW_i_term_interim_reg_PATTERNBDETECT_UNCONNECTED,
      PATTERNDETECT => NLW_i_term_interim_reg_PATTERNDETECT_UNCONNECTED,
      PCIN(47) => i_term0_n_106,
      PCIN(46) => i_term0_n_107,
      PCIN(45) => i_term0_n_108,
      PCIN(44) => i_term0_n_109,
      PCIN(43) => i_term0_n_110,
      PCIN(42) => i_term0_n_111,
      PCIN(41) => i_term0_n_112,
      PCIN(40) => i_term0_n_113,
      PCIN(39) => i_term0_n_114,
      PCIN(38) => i_term0_n_115,
      PCIN(37) => i_term0_n_116,
      PCIN(36) => i_term0_n_117,
      PCIN(35) => i_term0_n_118,
      PCIN(34) => i_term0_n_119,
      PCIN(33) => i_term0_n_120,
      PCIN(32) => i_term0_n_121,
      PCIN(31) => i_term0_n_122,
      PCIN(30) => i_term0_n_123,
      PCIN(29) => i_term0_n_124,
      PCIN(28) => i_term0_n_125,
      PCIN(27) => i_term0_n_126,
      PCIN(26) => i_term0_n_127,
      PCIN(25) => i_term0_n_128,
      PCIN(24) => i_term0_n_129,
      PCIN(23) => i_term0_n_130,
      PCIN(22) => i_term0_n_131,
      PCIN(21) => i_term0_n_132,
      PCIN(20) => i_term0_n_133,
      PCIN(19) => i_term0_n_134,
      PCIN(18) => i_term0_n_135,
      PCIN(17) => i_term0_n_136,
      PCIN(16) => i_term0_n_137,
      PCIN(15) => i_term0_n_138,
      PCIN(14) => i_term0_n_139,
      PCIN(13) => i_term0_n_140,
      PCIN(12) => i_term0_n_141,
      PCIN(11) => i_term0_n_142,
      PCIN(10) => i_term0_n_143,
      PCIN(9) => i_term0_n_144,
      PCIN(8) => i_term0_n_145,
      PCIN(7) => i_term0_n_146,
      PCIN(6) => i_term0_n_147,
      PCIN(5) => i_term0_n_148,
      PCIN(4) => i_term0_n_149,
      PCIN(3) => i_term0_n_150,
      PCIN(2) => i_term0_n_151,
      PCIN(1) => i_term0_n_152,
      PCIN(0) => i_term0_n_153,
      PCOUT(47 downto 0) => NLW_i_term_interim_reg_PCOUT_UNCONNECTED(47 downto 0),
      RSTA => SR(0),
      RSTALLCARRYIN => '0',
      RSTALUMODE => '0',
      RSTB => '0',
      RSTC => '0',
      RSTCTRL => '0',
      RSTD => '0',
      RSTINMODE => '0',
      RSTM => '0',
      RSTP => '0',
      UNDERFLOW => NLW_i_term_interim_reg_UNDERFLOW_UNCONNECTED
    );
\i_term_interim_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => sys_clk(0),
      CE => '1',
      D => i_term0_n_105,
      Q => i_term_interim_reg_0(0),
      R => '0'
    );
\i_term_interim_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => sys_clk(0),
      CE => '1',
      D => i_term0_n_95,
      Q => i_term_interim_reg_0(10),
      R => '0'
    );
\i_term_interim_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => sys_clk(0),
      CE => '1',
      D => i_term0_n_94,
      Q => i_term_interim_reg_0(11),
      R => '0'
    );
\i_term_interim_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => sys_clk(0),
      CE => '1',
      D => i_term0_n_93,
      Q => i_term_interim_reg_0(12),
      R => '0'
    );
\i_term_interim_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => sys_clk(0),
      CE => '1',
      D => i_term0_n_92,
      Q => i_term_interim_reg_0(13),
      R => '0'
    );
\i_term_interim_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => sys_clk(0),
      CE => '1',
      D => i_term0_n_91,
      Q => i_term_interim_reg_0(14),
      R => '0'
    );
\i_term_interim_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => sys_clk(0),
      CE => '1',
      D => i_term0_n_90,
      Q => i_term_interim_reg_0(15),
      R => '0'
    );
\i_term_interim_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => sys_clk(0),
      CE => '1',
      D => i_term0_n_89,
      Q => i_term_interim_reg_0(16),
      R => '0'
    );
\i_term_interim_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => sys_clk(0),
      CE => '1',
      D => i_term0_n_104,
      Q => i_term_interim_reg_0(1),
      R => '0'
    );
\i_term_interim_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => sys_clk(0),
      CE => '1',
      D => i_term0_n_103,
      Q => i_term_interim_reg_0(2),
      R => '0'
    );
\i_term_interim_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => sys_clk(0),
      CE => '1',
      D => i_term0_n_102,
      Q => i_term_interim_reg_0(3),
      R => '0'
    );
\i_term_interim_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => sys_clk(0),
      CE => '1',
      D => i_term0_n_101,
      Q => i_term_interim_reg_0(4),
      R => '0'
    );
\i_term_interim_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => sys_clk(0),
      CE => '1',
      D => i_term0_n_100,
      Q => i_term_interim_reg_0(5),
      R => '0'
    );
\i_term_interim_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => sys_clk(0),
      CE => '1',
      D => i_term0_n_99,
      Q => i_term_interim_reg_0(6),
      R => '0'
    );
\i_term_interim_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => sys_clk(0),
      CE => '1',
      D => i_term0_n_98,
      Q => i_term_interim_reg_0(7),
      R => '0'
    );
\i_term_interim_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => sys_clk(0),
      CE => '1',
      D => i_term0_n_97,
      Q => i_term_interim_reg_0(8),
      R => '0'
    );
\i_term_interim_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => sys_clk(0),
      CE => '1',
      D => i_term0_n_96,
      Q => i_term_interim_reg_0(9),
      R => '0'
    );
p_term0: unisim.vcomponents.DSP48E1
    generic map(
      ACASCREG => 1,
      ADREG => 1,
      ALUMODEREG => 0,
      AREG => 1,
      AUTORESET_PATDET => "NO_RESET",
      A_INPUT => "DIRECT",
      BCASCREG => 1,
      BREG => 1,
      B_INPUT => "DIRECT",
      CARRYINREG => 0,
      CARRYINSELREG => 0,
      CREG => 1,
      DREG => 1,
      INMODEREG => 0,
      MASK => X"3FFFFFFFFFFF",
      MREG => 0,
      OPMODEREG => 0,
      PATTERN => X"000000000000",
      PREG => 0,
      SEL_MASK => "MASK",
      SEL_PATTERN => "PATTERN",
      USE_DPORT => false,
      USE_MULT => "MULTIPLY",
      USE_PATTERN_DETECT => "NO_PATDET",
      USE_SIMD => "ONE48"
    )
        port map (
      A(29 downto 17) => B"0000000000000",
      A(16 downto 0) => p_term_interim_reg_1(16 downto 0),
      ACIN(29 downto 0) => B"000000000000000000000000000000",
      ACOUT(29 downto 0) => NLW_p_term0_ACOUT_UNCONNECTED(29 downto 0),
      ALUMODE(3 downto 0) => B"0000",
      B(17 downto 8) => B"0000000000",
      B(7 downto 0) => kp_in_0(7 downto 0),
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17) => p_term0_n_6,
      BCOUT(16) => p_term0_n_7,
      BCOUT(15) => p_term0_n_8,
      BCOUT(14) => p_term0_n_9,
      BCOUT(13) => p_term0_n_10,
      BCOUT(12) => p_term0_n_11,
      BCOUT(11) => p_term0_n_12,
      BCOUT(10) => p_term0_n_13,
      BCOUT(9) => p_term0_n_14,
      BCOUT(8) => p_term0_n_15,
      BCOUT(7) => p_term0_n_16,
      BCOUT(6) => p_term0_n_17,
      BCOUT(5) => p_term0_n_18,
      BCOUT(4) => p_term0_n_19,
      BCOUT(3) => p_term0_n_20,
      BCOUT(2) => p_term0_n_21,
      BCOUT(1) => p_term0_n_22,
      BCOUT(0) => p_term0_n_23,
      C(47 downto 0) => B"111111111111111111111111111111111111111111111111",
      CARRYCASCIN => '0',
      CARRYCASCOUT => NLW_p_term0_CARRYCASCOUT_UNCONNECTED,
      CARRYIN => '0',
      CARRYINSEL(2 downto 0) => B"000",
      CARRYOUT(3 downto 0) => NLW_p_term0_CARRYOUT_UNCONNECTED(3 downto 0),
      CEA1 => '0',
      CEA2 => E(0),
      CEAD => '0',
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => '1',
      CEC => '0',
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '0',
      CEINMODE => '0',
      CEM => '0',
      CEP => '0',
      CLK => sys_clk(0),
      D(24 downto 0) => B"0000000000000000000000000",
      INMODE(4 downto 0) => B"00000",
      MULTSIGNIN => '0',
      MULTSIGNOUT => NLW_p_term0_MULTSIGNOUT_UNCONNECTED,
      OPMODE(6 downto 0) => B"0000101",
      OVERFLOW => NLW_p_term0_OVERFLOW_UNCONNECTED,
      P(47) => p_term0_n_58,
      P(46) => p_term0_n_59,
      P(45) => p_term0_n_60,
      P(44) => p_term0_n_61,
      P(43) => p_term0_n_62,
      P(42) => p_term0_n_63,
      P(41) => p_term0_n_64,
      P(40) => p_term0_n_65,
      P(39) => p_term0_n_66,
      P(38) => p_term0_n_67,
      P(37) => p_term0_n_68,
      P(36) => p_term0_n_69,
      P(35) => p_term0_n_70,
      P(34) => p_term0_n_71,
      P(33) => p_term0_n_72,
      P(32) => p_term0_n_73,
      P(31) => p_term0_n_74,
      P(30) => p_term0_n_75,
      P(29) => p_term0_n_76,
      P(28) => p_term0_n_77,
      P(27) => p_term0_n_78,
      P(26) => p_term0_n_79,
      P(25) => p_term0_n_80,
      P(24) => p_term0_n_81,
      P(23) => p_term0_n_82,
      P(22) => p_term0_n_83,
      P(21) => p_term0_n_84,
      P(20) => p_term0_n_85,
      P(19) => p_term0_n_86,
      P(18) => p_term0_n_87,
      P(17) => p_term0_n_88,
      P(16) => p_term0_n_89,
      P(15) => p_term0_n_90,
      P(14) => p_term0_n_91,
      P(13) => p_term0_n_92,
      P(12) => p_term0_n_93,
      P(11) => p_term0_n_94,
      P(10) => p_term0_n_95,
      P(9) => p_term0_n_96,
      P(8) => p_term0_n_97,
      P(7) => p_term0_n_98,
      P(6) => p_term0_n_99,
      P(5) => p_term0_n_100,
      P(4) => p_term0_n_101,
      P(3) => p_term0_n_102,
      P(2) => p_term0_n_103,
      P(1) => p_term0_n_104,
      P(0) => p_term0_n_105,
      PATTERNBDETECT => NLW_p_term0_PATTERNBDETECT_UNCONNECTED,
      PATTERNDETECT => NLW_p_term0_PATTERNDETECT_UNCONNECTED,
      PCIN(47 downto 0) => B"000000000000000000000000000000000000000000000000",
      PCOUT(47) => p_term0_n_106,
      PCOUT(46) => p_term0_n_107,
      PCOUT(45) => p_term0_n_108,
      PCOUT(44) => p_term0_n_109,
      PCOUT(43) => p_term0_n_110,
      PCOUT(42) => p_term0_n_111,
      PCOUT(41) => p_term0_n_112,
      PCOUT(40) => p_term0_n_113,
      PCOUT(39) => p_term0_n_114,
      PCOUT(38) => p_term0_n_115,
      PCOUT(37) => p_term0_n_116,
      PCOUT(36) => p_term0_n_117,
      PCOUT(35) => p_term0_n_118,
      PCOUT(34) => p_term0_n_119,
      PCOUT(33) => p_term0_n_120,
      PCOUT(32) => p_term0_n_121,
      PCOUT(31) => p_term0_n_122,
      PCOUT(30) => p_term0_n_123,
      PCOUT(29) => p_term0_n_124,
      PCOUT(28) => p_term0_n_125,
      PCOUT(27) => p_term0_n_126,
      PCOUT(26) => p_term0_n_127,
      PCOUT(25) => p_term0_n_128,
      PCOUT(24) => p_term0_n_129,
      PCOUT(23) => p_term0_n_130,
      PCOUT(22) => p_term0_n_131,
      PCOUT(21) => p_term0_n_132,
      PCOUT(20) => p_term0_n_133,
      PCOUT(19) => p_term0_n_134,
      PCOUT(18) => p_term0_n_135,
      PCOUT(17) => p_term0_n_136,
      PCOUT(16) => p_term0_n_137,
      PCOUT(15) => p_term0_n_138,
      PCOUT(14) => p_term0_n_139,
      PCOUT(13) => p_term0_n_140,
      PCOUT(12) => p_term0_n_141,
      PCOUT(11) => p_term0_n_142,
      PCOUT(10) => p_term0_n_143,
      PCOUT(9) => p_term0_n_144,
      PCOUT(8) => p_term0_n_145,
      PCOUT(7) => p_term0_n_146,
      PCOUT(6) => p_term0_n_147,
      PCOUT(5) => p_term0_n_148,
      PCOUT(4) => p_term0_n_149,
      PCOUT(3) => p_term0_n_150,
      PCOUT(2) => p_term0_n_151,
      PCOUT(1) => p_term0_n_152,
      PCOUT(0) => p_term0_n_153,
      RSTA => '0',
      RSTALLCARRYIN => '0',
      RSTALUMODE => '0',
      RSTB => '0',
      RSTC => '0',
      RSTCTRL => '0',
      RSTD => '0',
      RSTINMODE => '0',
      RSTM => '0',
      RSTP => '0',
      UNDERFLOW => NLW_p_term0_UNDERFLOW_UNCONNECTED
    );
p_term_interim_reg: unisim.vcomponents.DSP48E1
    generic map(
      ACASCREG => 1,
      ADREG => 1,
      ALUMODEREG => 0,
      AREG => 1,
      AUTORESET_PATDET => "NO_RESET",
      A_INPUT => "DIRECT",
      BCASCREG => 0,
      BREG => 0,
      B_INPUT => "CASCADE",
      CARRYINREG => 0,
      CARRYINSELREG => 0,
      CREG => 1,
      DREG => 1,
      INMODEREG => 0,
      MASK => X"3FFFFFFFFFFF",
      MREG => 0,
      OPMODEREG => 0,
      PATTERN => X"000000000000",
      PREG => 1,
      SEL_MASK => "MASK",
      SEL_PATTERN => "PATTERN",
      USE_DPORT => false,
      USE_MULT => "MULTIPLY",
      USE_PATTERN_DETECT => "NO_PATDET",
      USE_SIMD => "ONE48"
    )
        port map (
      A(29) => p_term_interim_reg_1(31),
      A(28) => p_term_interim_reg_1(31),
      A(27) => p_term_interim_reg_1(31),
      A(26) => p_term_interim_reg_1(31),
      A(25) => p_term_interim_reg_1(31),
      A(24) => p_term_interim_reg_1(31),
      A(23) => p_term_interim_reg_1(31),
      A(22) => p_term_interim_reg_1(31),
      A(21) => p_term_interim_reg_1(31),
      A(20) => p_term_interim_reg_1(31),
      A(19) => p_term_interim_reg_1(31),
      A(18) => p_term_interim_reg_1(31),
      A(17) => p_term_interim_reg_1(31),
      A(16) => p_term_interim_reg_1(31),
      A(15) => p_term_interim_reg_1(31),
      A(14 downto 0) => p_term_interim_reg_1(31 downto 17),
      ACIN(29 downto 0) => B"000000000000000000000000000000",
      ACOUT(29 downto 0) => NLW_p_term_interim_reg_ACOUT_UNCONNECTED(29 downto 0),
      ALUMODE(3 downto 0) => B"0000",
      B(17 downto 0) => B"000000000000000000",
      BCIN(17) => p_term0_n_6,
      BCIN(16) => p_term0_n_7,
      BCIN(15) => p_term0_n_8,
      BCIN(14) => p_term0_n_9,
      BCIN(13) => p_term0_n_10,
      BCIN(12) => p_term0_n_11,
      BCIN(11) => p_term0_n_12,
      BCIN(10) => p_term0_n_13,
      BCIN(9) => p_term0_n_14,
      BCIN(8) => p_term0_n_15,
      BCIN(7) => p_term0_n_16,
      BCIN(6) => p_term0_n_17,
      BCIN(5) => p_term0_n_18,
      BCIN(4) => p_term0_n_19,
      BCIN(3) => p_term0_n_20,
      BCIN(2) => p_term0_n_21,
      BCIN(1) => p_term0_n_22,
      BCIN(0) => p_term0_n_23,
      BCOUT(17 downto 0) => NLW_p_term_interim_reg_BCOUT_UNCONNECTED(17 downto 0),
      C(47 downto 0) => B"111111111111111111111111111111111111111111111111",
      CARRYCASCIN => '0',
      CARRYCASCOUT => NLW_p_term_interim_reg_CARRYCASCOUT_UNCONNECTED,
      CARRYIN => '0',
      CARRYINSEL(2 downto 0) => B"000",
      CARRYOUT(3 downto 0) => NLW_p_term_interim_reg_CARRYOUT_UNCONNECTED(3 downto 0),
      CEA1 => '0',
      CEA2 => E(0),
      CEAD => '0',
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => '0',
      CEC => '0',
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '0',
      CEINMODE => '0',
      CEM => '0',
      CEP => '1',
      CLK => sys_clk(0),
      D(24 downto 0) => B"0000000000000000000000000",
      INMODE(4 downto 0) => B"00000",
      MULTSIGNIN => '0',
      MULTSIGNOUT => NLW_p_term_interim_reg_MULTSIGNOUT_UNCONNECTED,
      OPMODE(6 downto 0) => B"1010101",
      OVERFLOW => NLW_p_term_interim_reg_OVERFLOW_UNCONNECTED,
      P(47) => p_term_interim_reg_n_58,
      P(46) => p_term_interim_reg_n_59,
      P(45) => p_term_interim_reg_n_60,
      P(44) => p_term_interim_reg_n_61,
      P(43) => p_term_interim_reg_n_62,
      P(42) => p_term_interim_reg_n_63,
      P(41) => p_term_interim_reg_n_64,
      P(40) => p_term_interim_reg_n_65,
      P(39) => p_term_interim_reg_n_66,
      P(38) => p_term_interim_reg_n_67,
      P(37) => p_term_interim_reg_n_68,
      P(36) => p_term_interim_reg_n_69,
      P(35) => p_term_interim_reg_n_70,
      P(34) => p_term_interim_reg_n_71,
      P(33) => p_term_interim_reg_n_72,
      P(32) => p_term_interim_reg_n_73,
      P(31) => p_term_interim_reg_n_74,
      P(30) => p_term_interim_reg_n_75,
      P(29) => p_term_interim_reg_n_76,
      P(28) => p_term_interim_reg_n_77,
      P(27) => p_term_interim_reg_n_78,
      P(26) => p_term_interim_reg_n_79,
      P(25) => p_term_interim_reg_n_80,
      P(24) => p_term_interim_reg_n_81,
      P(23) => p_term_interim_reg_n_82,
      P(22) => p_term_interim_reg_n_83,
      P(21) => p_term_interim_reg_n_84,
      P(20) => p_term_interim_reg_n_85,
      P(19) => p_term_interim_reg_n_86,
      P(18) => p_term_interim_reg_n_87,
      P(17) => p_term_interim_reg_n_88,
      P(16) => p_term_interim_reg_n_89,
      P(15) => p_term_interim_reg_n_90,
      P(14 downto 0) => p_term_interim_reg_0(31 downto 17),
      PATTERNBDETECT => NLW_p_term_interim_reg_PATTERNBDETECT_UNCONNECTED,
      PATTERNDETECT => NLW_p_term_interim_reg_PATTERNDETECT_UNCONNECTED,
      PCIN(47) => p_term0_n_106,
      PCIN(46) => p_term0_n_107,
      PCIN(45) => p_term0_n_108,
      PCIN(44) => p_term0_n_109,
      PCIN(43) => p_term0_n_110,
      PCIN(42) => p_term0_n_111,
      PCIN(41) => p_term0_n_112,
      PCIN(40) => p_term0_n_113,
      PCIN(39) => p_term0_n_114,
      PCIN(38) => p_term0_n_115,
      PCIN(37) => p_term0_n_116,
      PCIN(36) => p_term0_n_117,
      PCIN(35) => p_term0_n_118,
      PCIN(34) => p_term0_n_119,
      PCIN(33) => p_term0_n_120,
      PCIN(32) => p_term0_n_121,
      PCIN(31) => p_term0_n_122,
      PCIN(30) => p_term0_n_123,
      PCIN(29) => p_term0_n_124,
      PCIN(28) => p_term0_n_125,
      PCIN(27) => p_term0_n_126,
      PCIN(26) => p_term0_n_127,
      PCIN(25) => p_term0_n_128,
      PCIN(24) => p_term0_n_129,
      PCIN(23) => p_term0_n_130,
      PCIN(22) => p_term0_n_131,
      PCIN(21) => p_term0_n_132,
      PCIN(20) => p_term0_n_133,
      PCIN(19) => p_term0_n_134,
      PCIN(18) => p_term0_n_135,
      PCIN(17) => p_term0_n_136,
      PCIN(16) => p_term0_n_137,
      PCIN(15) => p_term0_n_138,
      PCIN(14) => p_term0_n_139,
      PCIN(13) => p_term0_n_140,
      PCIN(12) => p_term0_n_141,
      PCIN(11) => p_term0_n_142,
      PCIN(10) => p_term0_n_143,
      PCIN(9) => p_term0_n_144,
      PCIN(8) => p_term0_n_145,
      PCIN(7) => p_term0_n_146,
      PCIN(6) => p_term0_n_147,
      PCIN(5) => p_term0_n_148,
      PCIN(4) => p_term0_n_149,
      PCIN(3) => p_term0_n_150,
      PCIN(2) => p_term0_n_151,
      PCIN(1) => p_term0_n_152,
      PCIN(0) => p_term0_n_153,
      PCOUT(47 downto 0) => NLW_p_term_interim_reg_PCOUT_UNCONNECTED(47 downto 0),
      RSTA => '0',
      RSTALLCARRYIN => '0',
      RSTALUMODE => '0',
      RSTB => '0',
      RSTC => '0',
      RSTCTRL => '0',
      RSTD => '0',
      RSTINMODE => '0',
      RSTM => '0',
      RSTP => '0',
      UNDERFLOW => NLW_p_term_interim_reg_UNDERFLOW_UNCONNECTED
    );
\p_term_interim_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => sys_clk(0),
      CE => '1',
      D => p_term0_n_105,
      Q => p_term_interim_reg_0(0),
      R => '0'
    );
\p_term_interim_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => sys_clk(0),
      CE => '1',
      D => p_term0_n_95,
      Q => p_term_interim_reg_0(10),
      R => '0'
    );
\p_term_interim_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => sys_clk(0),
      CE => '1',
      D => p_term0_n_94,
      Q => p_term_interim_reg_0(11),
      R => '0'
    );
\p_term_interim_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => sys_clk(0),
      CE => '1',
      D => p_term0_n_93,
      Q => p_term_interim_reg_0(12),
      R => '0'
    );
\p_term_interim_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => sys_clk(0),
      CE => '1',
      D => p_term0_n_92,
      Q => p_term_interim_reg_0(13),
      R => '0'
    );
\p_term_interim_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => sys_clk(0),
      CE => '1',
      D => p_term0_n_91,
      Q => p_term_interim_reg_0(14),
      R => '0'
    );
\p_term_interim_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => sys_clk(0),
      CE => '1',
      D => p_term0_n_90,
      Q => p_term_interim_reg_0(15),
      R => '0'
    );
\p_term_interim_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => sys_clk(0),
      CE => '1',
      D => p_term0_n_89,
      Q => p_term_interim_reg_0(16),
      R => '0'
    );
\p_term_interim_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => sys_clk(0),
      CE => '1',
      D => p_term0_n_104,
      Q => p_term_interim_reg_0(1),
      R => '0'
    );
\p_term_interim_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => sys_clk(0),
      CE => '1',
      D => p_term0_n_103,
      Q => p_term_interim_reg_0(2),
      R => '0'
    );
\p_term_interim_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => sys_clk(0),
      CE => '1',
      D => p_term0_n_102,
      Q => p_term_interim_reg_0(3),
      R => '0'
    );
\p_term_interim_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => sys_clk(0),
      CE => '1',
      D => p_term0_n_101,
      Q => p_term_interim_reg_0(4),
      R => '0'
    );
\p_term_interim_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => sys_clk(0),
      CE => '1',
      D => p_term0_n_100,
      Q => p_term_interim_reg_0(5),
      R => '0'
    );
\p_term_interim_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => sys_clk(0),
      CE => '1',
      D => p_term0_n_99,
      Q => p_term_interim_reg_0(6),
      R => '0'
    );
\p_term_interim_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => sys_clk(0),
      CE => '1',
      D => p_term0_n_98,
      Q => p_term_interim_reg_0(7),
      R => '0'
    );
\p_term_interim_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => sys_clk(0),
      CE => '1',
      D => p_term0_n_97,
      Q => p_term_interim_reg_0(8),
      R => '0'
    );
\p_term_interim_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => sys_clk(0),
      CE => '1',
      D => p_term0_n_96,
      Q => p_term_interim_reg_0(9),
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_velocity_calculation is
  port (
    new_velocity_available_0 : out STD_LOGIC_VECTOR ( 0 to 0 );
    Q : out STD_LOGIC_VECTOR ( 31 downto 0 );
    sys_clk : in STD_LOGIC_VECTOR ( 0 to 0 );
    \interim_reg[31]_0\ : in STD_LOGIC_VECTOR ( 31 downto 0 );
    \interim_reg[31]_1\ : in STD_LOGIC_VECTOR ( 31 downto 0 );
    \interim_reg[31]_2\ : in STD_LOGIC_VECTOR ( 31 downto 0 );
    ps_ready_0 : in STD_LOGIC
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_velocity_calculation;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_velocity_calculation is
  signal \^q\ : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \i__carry__0_i_1__0_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_1_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_2__0_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_2_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_3__0_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_3_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_4__0_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_4_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_5_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_6_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_7_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_8_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_1__0_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_1_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_2__0_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_2_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_3__0_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_3_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_4__0_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_4_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_5_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_6_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_7_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_8_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_1__0_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_1_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_2__0_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_2_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_3__0_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_3_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_4__0_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_4_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_5_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_6_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_7_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_8_n_0\ : STD_LOGIC;
  signal \i__carry__3_i_1_n_0\ : STD_LOGIC;
  signal \i__carry__3_i_2_n_0\ : STD_LOGIC;
  signal \i__carry__3_i_3_n_0\ : STD_LOGIC;
  signal \i__carry__3_i_4_n_0\ : STD_LOGIC;
  signal \i__carry__4_i_1_n_0\ : STD_LOGIC;
  signal \i__carry__4_i_2_n_0\ : STD_LOGIC;
  signal \i__carry__4_i_3_n_0\ : STD_LOGIC;
  signal \i__carry__4_i_4_n_0\ : STD_LOGIC;
  signal \i__carry__5_i_1_n_0\ : STD_LOGIC;
  signal \i__carry__5_i_2_n_0\ : STD_LOGIC;
  signal \i__carry__5_i_3_n_0\ : STD_LOGIC;
  signal \i__carry__5_i_4_n_0\ : STD_LOGIC;
  signal \i__carry__6_i_1_n_0\ : STD_LOGIC;
  signal \i__carry__6_i_2_n_0\ : STD_LOGIC;
  signal \i__carry__6_i_3_n_0\ : STD_LOGIC;
  signal \i__carry__6_i_4_n_0\ : STD_LOGIC;
  signal \i__carry_i_1__0_n_0\ : STD_LOGIC;
  signal \i__carry_i_1_n_0\ : STD_LOGIC;
  signal \i__carry_i_2__0_n_0\ : STD_LOGIC;
  signal \i__carry_i_2_n_0\ : STD_LOGIC;
  signal \i__carry_i_3__0_n_0\ : STD_LOGIC;
  signal \i__carry_i_3_n_0\ : STD_LOGIC;
  signal \i__carry_i_4__0_n_0\ : STD_LOGIC;
  signal \i__carry_i_4_n_0\ : STD_LOGIC;
  signal \i__carry_i_5_n_0\ : STD_LOGIC;
  signal \i__carry_i_6_n_0\ : STD_LOGIC;
  signal \i__carry_i_7_n_0\ : STD_LOGIC;
  signal interim : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \interim[11]_i_2_n_0\ : STD_LOGIC;
  signal \interim[11]_i_3_n_0\ : STD_LOGIC;
  signal \interim[11]_i_4_n_0\ : STD_LOGIC;
  signal \interim[11]_i_5_n_0\ : STD_LOGIC;
  signal \interim[11]_i_6_n_0\ : STD_LOGIC;
  signal \interim[11]_i_7_n_0\ : STD_LOGIC;
  signal \interim[11]_i_8_n_0\ : STD_LOGIC;
  signal \interim[11]_i_9_n_0\ : STD_LOGIC;
  signal \interim[15]_i_2_n_0\ : STD_LOGIC;
  signal \interim[15]_i_3_n_0\ : STD_LOGIC;
  signal \interim[15]_i_4_n_0\ : STD_LOGIC;
  signal \interim[15]_i_5_n_0\ : STD_LOGIC;
  signal \interim[15]_i_6_n_0\ : STD_LOGIC;
  signal \interim[15]_i_7_n_0\ : STD_LOGIC;
  signal \interim[15]_i_8_n_0\ : STD_LOGIC;
  signal \interim[15]_i_9_n_0\ : STD_LOGIC;
  signal \interim[19]_i_2_n_0\ : STD_LOGIC;
  signal \interim[19]_i_3_n_0\ : STD_LOGIC;
  signal \interim[19]_i_4_n_0\ : STD_LOGIC;
  signal \interim[19]_i_5_n_0\ : STD_LOGIC;
  signal \interim[19]_i_6_n_0\ : STD_LOGIC;
  signal \interim[19]_i_7_n_0\ : STD_LOGIC;
  signal \interim[19]_i_8_n_0\ : STD_LOGIC;
  signal \interim[19]_i_9_n_0\ : STD_LOGIC;
  signal \interim[23]_i_2_n_0\ : STD_LOGIC;
  signal \interim[23]_i_3_n_0\ : STD_LOGIC;
  signal \interim[23]_i_4_n_0\ : STD_LOGIC;
  signal \interim[23]_i_5_n_0\ : STD_LOGIC;
  signal \interim[23]_i_6_n_0\ : STD_LOGIC;
  signal \interim[23]_i_7_n_0\ : STD_LOGIC;
  signal \interim[23]_i_8_n_0\ : STD_LOGIC;
  signal \interim[23]_i_9_n_0\ : STD_LOGIC;
  signal \interim[27]_i_2_n_0\ : STD_LOGIC;
  signal \interim[27]_i_3_n_0\ : STD_LOGIC;
  signal \interim[27]_i_4_n_0\ : STD_LOGIC;
  signal \interim[27]_i_5_n_0\ : STD_LOGIC;
  signal \interim[27]_i_6_n_0\ : STD_LOGIC;
  signal \interim[27]_i_7_n_0\ : STD_LOGIC;
  signal \interim[27]_i_8_n_0\ : STD_LOGIC;
  signal \interim[27]_i_9_n_0\ : STD_LOGIC;
  signal \interim[31]_i_2_n_0\ : STD_LOGIC;
  signal \interim[31]_i_3_n_0\ : STD_LOGIC;
  signal \interim[31]_i_4_n_0\ : STD_LOGIC;
  signal \interim[31]_i_5_n_0\ : STD_LOGIC;
  signal \interim[31]_i_6_n_0\ : STD_LOGIC;
  signal \interim[31]_i_7_n_0\ : STD_LOGIC;
  signal \interim[31]_i_8_n_0\ : STD_LOGIC;
  signal \interim[3]_i_2_n_0\ : STD_LOGIC;
  signal \interim[3]_i_3_n_0\ : STD_LOGIC;
  signal \interim[3]_i_4_n_0\ : STD_LOGIC;
  signal \interim[3]_i_5_n_0\ : STD_LOGIC;
  signal \interim[3]_i_6_n_0\ : STD_LOGIC;
  signal \interim[3]_i_7_n_0\ : STD_LOGIC;
  signal \interim[3]_i_8_n_0\ : STD_LOGIC;
  signal \interim[7]_i_2_n_0\ : STD_LOGIC;
  signal \interim[7]_i_3_n_0\ : STD_LOGIC;
  signal \interim[7]_i_4_n_0\ : STD_LOGIC;
  signal \interim[7]_i_5_n_0\ : STD_LOGIC;
  signal \interim[7]_i_6_n_0\ : STD_LOGIC;
  signal \interim[7]_i_7_n_0\ : STD_LOGIC;
  signal \interim[7]_i_8_n_0\ : STD_LOGIC;
  signal \interim[7]_i_9_n_0\ : STD_LOGIC;
  signal \interim_reg[11]_i_1_n_0\ : STD_LOGIC;
  signal \interim_reg[11]_i_1_n_1\ : STD_LOGIC;
  signal \interim_reg[11]_i_1_n_2\ : STD_LOGIC;
  signal \interim_reg[11]_i_1_n_3\ : STD_LOGIC;
  signal \interim_reg[11]_i_1_n_4\ : STD_LOGIC;
  signal \interim_reg[11]_i_1_n_5\ : STD_LOGIC;
  signal \interim_reg[11]_i_1_n_6\ : STD_LOGIC;
  signal \interim_reg[11]_i_1_n_7\ : STD_LOGIC;
  signal \interim_reg[15]_i_1_n_0\ : STD_LOGIC;
  signal \interim_reg[15]_i_1_n_1\ : STD_LOGIC;
  signal \interim_reg[15]_i_1_n_2\ : STD_LOGIC;
  signal \interim_reg[15]_i_1_n_3\ : STD_LOGIC;
  signal \interim_reg[15]_i_1_n_4\ : STD_LOGIC;
  signal \interim_reg[15]_i_1_n_5\ : STD_LOGIC;
  signal \interim_reg[15]_i_1_n_6\ : STD_LOGIC;
  signal \interim_reg[15]_i_1_n_7\ : STD_LOGIC;
  signal \interim_reg[19]_i_1_n_0\ : STD_LOGIC;
  signal \interim_reg[19]_i_1_n_1\ : STD_LOGIC;
  signal \interim_reg[19]_i_1_n_2\ : STD_LOGIC;
  signal \interim_reg[19]_i_1_n_3\ : STD_LOGIC;
  signal \interim_reg[19]_i_1_n_4\ : STD_LOGIC;
  signal \interim_reg[19]_i_1_n_5\ : STD_LOGIC;
  signal \interim_reg[19]_i_1_n_6\ : STD_LOGIC;
  signal \interim_reg[19]_i_1_n_7\ : STD_LOGIC;
  signal \interim_reg[23]_i_1_n_0\ : STD_LOGIC;
  signal \interim_reg[23]_i_1_n_1\ : STD_LOGIC;
  signal \interim_reg[23]_i_1_n_2\ : STD_LOGIC;
  signal \interim_reg[23]_i_1_n_3\ : STD_LOGIC;
  signal \interim_reg[23]_i_1_n_4\ : STD_LOGIC;
  signal \interim_reg[23]_i_1_n_5\ : STD_LOGIC;
  signal \interim_reg[23]_i_1_n_6\ : STD_LOGIC;
  signal \interim_reg[23]_i_1_n_7\ : STD_LOGIC;
  signal \interim_reg[27]_i_1_n_0\ : STD_LOGIC;
  signal \interim_reg[27]_i_1_n_1\ : STD_LOGIC;
  signal \interim_reg[27]_i_1_n_2\ : STD_LOGIC;
  signal \interim_reg[27]_i_1_n_3\ : STD_LOGIC;
  signal \interim_reg[27]_i_1_n_4\ : STD_LOGIC;
  signal \interim_reg[27]_i_1_n_5\ : STD_LOGIC;
  signal \interim_reg[27]_i_1_n_6\ : STD_LOGIC;
  signal \interim_reg[27]_i_1_n_7\ : STD_LOGIC;
  signal \interim_reg[31]_i_1_n_1\ : STD_LOGIC;
  signal \interim_reg[31]_i_1_n_2\ : STD_LOGIC;
  signal \interim_reg[31]_i_1_n_3\ : STD_LOGIC;
  signal \interim_reg[31]_i_1_n_4\ : STD_LOGIC;
  signal \interim_reg[31]_i_1_n_5\ : STD_LOGIC;
  signal \interim_reg[31]_i_1_n_6\ : STD_LOGIC;
  signal \interim_reg[31]_i_1_n_7\ : STD_LOGIC;
  signal \interim_reg[3]_i_1_n_0\ : STD_LOGIC;
  signal \interim_reg[3]_i_1_n_1\ : STD_LOGIC;
  signal \interim_reg[3]_i_1_n_2\ : STD_LOGIC;
  signal \interim_reg[3]_i_1_n_3\ : STD_LOGIC;
  signal \interim_reg[3]_i_1_n_4\ : STD_LOGIC;
  signal \interim_reg[3]_i_1_n_5\ : STD_LOGIC;
  signal \interim_reg[3]_i_1_n_6\ : STD_LOGIC;
  signal \interim_reg[3]_i_1_n_7\ : STD_LOGIC;
  signal \interim_reg[7]_i_1_n_0\ : STD_LOGIC;
  signal \interim_reg[7]_i_1_n_1\ : STD_LOGIC;
  signal \interim_reg[7]_i_1_n_2\ : STD_LOGIC;
  signal \interim_reg[7]_i_1_n_3\ : STD_LOGIC;
  signal \interim_reg[7]_i_1_n_4\ : STD_LOGIC;
  signal \interim_reg[7]_i_1_n_5\ : STD_LOGIC;
  signal \interim_reg[7]_i_1_n_6\ : STD_LOGIC;
  signal \interim_reg[7]_i_1_n_7\ : STD_LOGIC;
  signal \^new_velocity_available_0\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal nv_flag_i_1_n_0 : STD_LOGIC;
  signal velocity0 : STD_LOGIC;
  signal \velocity1_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \velocity1_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \velocity1_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \velocity1_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \velocity1_carry__0_i_5_n_0\ : STD_LOGIC;
  signal \velocity1_carry__0_i_6_n_0\ : STD_LOGIC;
  signal \velocity1_carry__0_i_7_n_0\ : STD_LOGIC;
  signal \velocity1_carry__0_i_8_n_0\ : STD_LOGIC;
  signal \velocity1_carry__0_n_0\ : STD_LOGIC;
  signal \velocity1_carry__0_n_1\ : STD_LOGIC;
  signal \velocity1_carry__0_n_2\ : STD_LOGIC;
  signal \velocity1_carry__0_n_3\ : STD_LOGIC;
  signal \velocity1_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \velocity1_carry__1_i_2_n_0\ : STD_LOGIC;
  signal \velocity1_carry__1_i_3_n_0\ : STD_LOGIC;
  signal \velocity1_carry__1_i_4_n_0\ : STD_LOGIC;
  signal \velocity1_carry__1_i_5_n_0\ : STD_LOGIC;
  signal \velocity1_carry__1_i_6_n_0\ : STD_LOGIC;
  signal \velocity1_carry__1_i_7_n_0\ : STD_LOGIC;
  signal \velocity1_carry__1_i_8_n_0\ : STD_LOGIC;
  signal \velocity1_carry__1_n_0\ : STD_LOGIC;
  signal \velocity1_carry__1_n_1\ : STD_LOGIC;
  signal \velocity1_carry__1_n_2\ : STD_LOGIC;
  signal \velocity1_carry__1_n_3\ : STD_LOGIC;
  signal \velocity1_carry__2_i_1_n_0\ : STD_LOGIC;
  signal \velocity1_carry__2_i_2_n_0\ : STD_LOGIC;
  signal \velocity1_carry__2_i_3_n_0\ : STD_LOGIC;
  signal \velocity1_carry__2_i_4_n_0\ : STD_LOGIC;
  signal \velocity1_carry__2_i_5_n_0\ : STD_LOGIC;
  signal \velocity1_carry__2_i_6_n_0\ : STD_LOGIC;
  signal \velocity1_carry__2_i_7_n_0\ : STD_LOGIC;
  signal \velocity1_carry__2_i_8_n_0\ : STD_LOGIC;
  signal \velocity1_carry__2_n_0\ : STD_LOGIC;
  signal \velocity1_carry__2_n_1\ : STD_LOGIC;
  signal \velocity1_carry__2_n_2\ : STD_LOGIC;
  signal \velocity1_carry__2_n_3\ : STD_LOGIC;
  signal velocity1_carry_i_1_n_0 : STD_LOGIC;
  signal velocity1_carry_i_2_n_0 : STD_LOGIC;
  signal velocity1_carry_i_3_n_0 : STD_LOGIC;
  signal velocity1_carry_i_4_n_0 : STD_LOGIC;
  signal velocity1_carry_i_5_n_0 : STD_LOGIC;
  signal velocity1_carry_i_6_n_0 : STD_LOGIC;
  signal velocity1_carry_i_7_n_0 : STD_LOGIC;
  signal velocity1_carry_n_0 : STD_LOGIC;
  signal velocity1_carry_n_1 : STD_LOGIC;
  signal velocity1_carry_n_2 : STD_LOGIC;
  signal velocity1_carry_n_3 : STD_LOGIC;
  signal \velocity1_inferred__0/i__carry__0_n_0\ : STD_LOGIC;
  signal \velocity1_inferred__0/i__carry__0_n_1\ : STD_LOGIC;
  signal \velocity1_inferred__0/i__carry__0_n_2\ : STD_LOGIC;
  signal \velocity1_inferred__0/i__carry__0_n_3\ : STD_LOGIC;
  signal \velocity1_inferred__0/i__carry__1_n_0\ : STD_LOGIC;
  signal \velocity1_inferred__0/i__carry__1_n_1\ : STD_LOGIC;
  signal \velocity1_inferred__0/i__carry__1_n_2\ : STD_LOGIC;
  signal \velocity1_inferred__0/i__carry__1_n_3\ : STD_LOGIC;
  signal \velocity1_inferred__0/i__carry__2_n_0\ : STD_LOGIC;
  signal \velocity1_inferred__0/i__carry__2_n_1\ : STD_LOGIC;
  signal \velocity1_inferred__0/i__carry__2_n_2\ : STD_LOGIC;
  signal \velocity1_inferred__0/i__carry__2_n_3\ : STD_LOGIC;
  signal \velocity1_inferred__0/i__carry_n_0\ : STD_LOGIC;
  signal \velocity1_inferred__0/i__carry_n_1\ : STD_LOGIC;
  signal \velocity1_inferred__0/i__carry_n_2\ : STD_LOGIC;
  signal \velocity1_inferred__0/i__carry_n_3\ : STD_LOGIC;
  signal velocity2 : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \velocity2_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \velocity2_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \velocity2_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \velocity2_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \velocity2_carry__0_n_0\ : STD_LOGIC;
  signal \velocity2_carry__0_n_1\ : STD_LOGIC;
  signal \velocity2_carry__0_n_2\ : STD_LOGIC;
  signal \velocity2_carry__0_n_3\ : STD_LOGIC;
  signal \velocity2_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \velocity2_carry__1_i_2_n_0\ : STD_LOGIC;
  signal \velocity2_carry__1_i_3_n_0\ : STD_LOGIC;
  signal \velocity2_carry__1_i_4_n_0\ : STD_LOGIC;
  signal \velocity2_carry__1_n_0\ : STD_LOGIC;
  signal \velocity2_carry__1_n_1\ : STD_LOGIC;
  signal \velocity2_carry__1_n_2\ : STD_LOGIC;
  signal \velocity2_carry__1_n_3\ : STD_LOGIC;
  signal \velocity2_carry__2_i_1_n_0\ : STD_LOGIC;
  signal \velocity2_carry__2_i_2_n_0\ : STD_LOGIC;
  signal \velocity2_carry__2_i_3_n_0\ : STD_LOGIC;
  signal \velocity2_carry__2_i_4_n_0\ : STD_LOGIC;
  signal \velocity2_carry__2_n_0\ : STD_LOGIC;
  signal \velocity2_carry__2_n_1\ : STD_LOGIC;
  signal \velocity2_carry__2_n_2\ : STD_LOGIC;
  signal \velocity2_carry__2_n_3\ : STD_LOGIC;
  signal \velocity2_carry__3_i_1_n_0\ : STD_LOGIC;
  signal \velocity2_carry__3_i_2_n_0\ : STD_LOGIC;
  signal \velocity2_carry__3_i_3_n_0\ : STD_LOGIC;
  signal \velocity2_carry__3_i_4_n_0\ : STD_LOGIC;
  signal \velocity2_carry__3_n_0\ : STD_LOGIC;
  signal \velocity2_carry__3_n_1\ : STD_LOGIC;
  signal \velocity2_carry__3_n_2\ : STD_LOGIC;
  signal \velocity2_carry__3_n_3\ : STD_LOGIC;
  signal \velocity2_carry__4_i_1_n_0\ : STD_LOGIC;
  signal \velocity2_carry__4_i_2_n_0\ : STD_LOGIC;
  signal \velocity2_carry__4_i_3_n_0\ : STD_LOGIC;
  signal \velocity2_carry__4_i_4_n_0\ : STD_LOGIC;
  signal \velocity2_carry__4_n_0\ : STD_LOGIC;
  signal \velocity2_carry__4_n_1\ : STD_LOGIC;
  signal \velocity2_carry__4_n_2\ : STD_LOGIC;
  signal \velocity2_carry__4_n_3\ : STD_LOGIC;
  signal \velocity2_carry__5_i_1_n_0\ : STD_LOGIC;
  signal \velocity2_carry__5_i_2_n_0\ : STD_LOGIC;
  signal \velocity2_carry__5_i_3_n_0\ : STD_LOGIC;
  signal \velocity2_carry__5_i_4_n_0\ : STD_LOGIC;
  signal \velocity2_carry__5_n_0\ : STD_LOGIC;
  signal \velocity2_carry__5_n_1\ : STD_LOGIC;
  signal \velocity2_carry__5_n_2\ : STD_LOGIC;
  signal \velocity2_carry__5_n_3\ : STD_LOGIC;
  signal \velocity2_carry__6_i_1_n_0\ : STD_LOGIC;
  signal \velocity2_carry__6_i_2_n_0\ : STD_LOGIC;
  signal \velocity2_carry__6_i_3_n_0\ : STD_LOGIC;
  signal \velocity2_carry__6_i_4_n_0\ : STD_LOGIC;
  signal \velocity2_carry__6_n_1\ : STD_LOGIC;
  signal \velocity2_carry__6_n_2\ : STD_LOGIC;
  signal \velocity2_carry__6_n_3\ : STD_LOGIC;
  signal velocity2_carry_i_1_n_0 : STD_LOGIC;
  signal velocity2_carry_i_2_n_0 : STD_LOGIC;
  signal velocity2_carry_i_3_n_0 : STD_LOGIC;
  signal velocity2_carry_i_4_n_0 : STD_LOGIC;
  signal velocity2_carry_n_0 : STD_LOGIC;
  signal velocity2_carry_n_1 : STD_LOGIC;
  signal velocity2_carry_n_2 : STD_LOGIC;
  signal velocity2_carry_n_3 : STD_LOGIC;
  signal \velocity2_inferred__0/i__carry__0_n_0\ : STD_LOGIC;
  signal \velocity2_inferred__0/i__carry__0_n_1\ : STD_LOGIC;
  signal \velocity2_inferred__0/i__carry__0_n_2\ : STD_LOGIC;
  signal \velocity2_inferred__0/i__carry__0_n_3\ : STD_LOGIC;
  signal \velocity2_inferred__0/i__carry__0_n_4\ : STD_LOGIC;
  signal \velocity2_inferred__0/i__carry__0_n_5\ : STD_LOGIC;
  signal \velocity2_inferred__0/i__carry__0_n_6\ : STD_LOGIC;
  signal \velocity2_inferred__0/i__carry__0_n_7\ : STD_LOGIC;
  signal \velocity2_inferred__0/i__carry__1_n_0\ : STD_LOGIC;
  signal \velocity2_inferred__0/i__carry__1_n_1\ : STD_LOGIC;
  signal \velocity2_inferred__0/i__carry__1_n_2\ : STD_LOGIC;
  signal \velocity2_inferred__0/i__carry__1_n_3\ : STD_LOGIC;
  signal \velocity2_inferred__0/i__carry__1_n_4\ : STD_LOGIC;
  signal \velocity2_inferred__0/i__carry__1_n_5\ : STD_LOGIC;
  signal \velocity2_inferred__0/i__carry__1_n_6\ : STD_LOGIC;
  signal \velocity2_inferred__0/i__carry__1_n_7\ : STD_LOGIC;
  signal \velocity2_inferred__0/i__carry__2_n_0\ : STD_LOGIC;
  signal \velocity2_inferred__0/i__carry__2_n_1\ : STD_LOGIC;
  signal \velocity2_inferred__0/i__carry__2_n_2\ : STD_LOGIC;
  signal \velocity2_inferred__0/i__carry__2_n_3\ : STD_LOGIC;
  signal \velocity2_inferred__0/i__carry__2_n_4\ : STD_LOGIC;
  signal \velocity2_inferred__0/i__carry__2_n_5\ : STD_LOGIC;
  signal \velocity2_inferred__0/i__carry__2_n_6\ : STD_LOGIC;
  signal \velocity2_inferred__0/i__carry__2_n_7\ : STD_LOGIC;
  signal \velocity2_inferred__0/i__carry__3_n_0\ : STD_LOGIC;
  signal \velocity2_inferred__0/i__carry__3_n_1\ : STD_LOGIC;
  signal \velocity2_inferred__0/i__carry__3_n_2\ : STD_LOGIC;
  signal \velocity2_inferred__0/i__carry__3_n_3\ : STD_LOGIC;
  signal \velocity2_inferred__0/i__carry__3_n_4\ : STD_LOGIC;
  signal \velocity2_inferred__0/i__carry__3_n_5\ : STD_LOGIC;
  signal \velocity2_inferred__0/i__carry__3_n_6\ : STD_LOGIC;
  signal \velocity2_inferred__0/i__carry__3_n_7\ : STD_LOGIC;
  signal \velocity2_inferred__0/i__carry__4_n_0\ : STD_LOGIC;
  signal \velocity2_inferred__0/i__carry__4_n_1\ : STD_LOGIC;
  signal \velocity2_inferred__0/i__carry__4_n_2\ : STD_LOGIC;
  signal \velocity2_inferred__0/i__carry__4_n_3\ : STD_LOGIC;
  signal \velocity2_inferred__0/i__carry__4_n_4\ : STD_LOGIC;
  signal \velocity2_inferred__0/i__carry__4_n_5\ : STD_LOGIC;
  signal \velocity2_inferred__0/i__carry__4_n_6\ : STD_LOGIC;
  signal \velocity2_inferred__0/i__carry__4_n_7\ : STD_LOGIC;
  signal \velocity2_inferred__0/i__carry__5_n_0\ : STD_LOGIC;
  signal \velocity2_inferred__0/i__carry__5_n_1\ : STD_LOGIC;
  signal \velocity2_inferred__0/i__carry__5_n_2\ : STD_LOGIC;
  signal \velocity2_inferred__0/i__carry__5_n_3\ : STD_LOGIC;
  signal \velocity2_inferred__0/i__carry__5_n_4\ : STD_LOGIC;
  signal \velocity2_inferred__0/i__carry__5_n_5\ : STD_LOGIC;
  signal \velocity2_inferred__0/i__carry__5_n_6\ : STD_LOGIC;
  signal \velocity2_inferred__0/i__carry__5_n_7\ : STD_LOGIC;
  signal \velocity2_inferred__0/i__carry__6_n_1\ : STD_LOGIC;
  signal \velocity2_inferred__0/i__carry__6_n_2\ : STD_LOGIC;
  signal \velocity2_inferred__0/i__carry__6_n_3\ : STD_LOGIC;
  signal \velocity2_inferred__0/i__carry__6_n_4\ : STD_LOGIC;
  signal \velocity2_inferred__0/i__carry__6_n_5\ : STD_LOGIC;
  signal \velocity2_inferred__0/i__carry__6_n_6\ : STD_LOGIC;
  signal \velocity2_inferred__0/i__carry__6_n_7\ : STD_LOGIC;
  signal \velocity2_inferred__0/i__carry_n_0\ : STD_LOGIC;
  signal \velocity2_inferred__0/i__carry_n_1\ : STD_LOGIC;
  signal \velocity2_inferred__0/i__carry_n_2\ : STD_LOGIC;
  signal \velocity2_inferred__0/i__carry_n_3\ : STD_LOGIC;
  signal \velocity2_inferred__0/i__carry_n_4\ : STD_LOGIC;
  signal \velocity2_inferred__0/i__carry_n_5\ : STD_LOGIC;
  signal \velocity2_inferred__0/i__carry_n_6\ : STD_LOGIC;
  signal \velocity2_inferred__0/i__carry_n_7\ : STD_LOGIC;
  signal \NLW_interim_reg[31]_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal NLW_velocity1_carry_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_velocity1_carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_velocity1_carry__1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_velocity1_carry__2_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_velocity1_inferred__0/i__carry_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_velocity1_inferred__0/i__carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_velocity1_inferred__0/i__carry__1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_velocity1_inferred__0/i__carry__2_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_velocity2_carry__6_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_velocity2_inferred__0/i__carry__6_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  attribute HLUTNM : string;
  attribute HLUTNM of \interim[11]_i_2\ : label is "lutpair10";
  attribute HLUTNM of \interim[11]_i_3\ : label is "lutpair9";
  attribute HLUTNM of \interim[11]_i_4\ : label is "lutpair8";
  attribute HLUTNM of \interim[11]_i_5\ : label is "lutpair7";
  attribute HLUTNM of \interim[11]_i_6\ : label is "lutpair11";
  attribute HLUTNM of \interim[11]_i_7\ : label is "lutpair10";
  attribute HLUTNM of \interim[11]_i_8\ : label is "lutpair9";
  attribute HLUTNM of \interim[11]_i_9\ : label is "lutpair8";
  attribute HLUTNM of \interim[15]_i_2\ : label is "lutpair14";
  attribute HLUTNM of \interim[15]_i_3\ : label is "lutpair13";
  attribute HLUTNM of \interim[15]_i_4\ : label is "lutpair12";
  attribute HLUTNM of \interim[15]_i_5\ : label is "lutpair11";
  attribute HLUTNM of \interim[15]_i_6\ : label is "lutpair15";
  attribute HLUTNM of \interim[15]_i_7\ : label is "lutpair14";
  attribute HLUTNM of \interim[15]_i_8\ : label is "lutpair13";
  attribute HLUTNM of \interim[15]_i_9\ : label is "lutpair12";
  attribute HLUTNM of \interim[19]_i_2\ : label is "lutpair18";
  attribute HLUTNM of \interim[19]_i_3\ : label is "lutpair17";
  attribute HLUTNM of \interim[19]_i_4\ : label is "lutpair16";
  attribute HLUTNM of \interim[19]_i_5\ : label is "lutpair15";
  attribute HLUTNM of \interim[19]_i_6\ : label is "lutpair19";
  attribute HLUTNM of \interim[19]_i_7\ : label is "lutpair18";
  attribute HLUTNM of \interim[19]_i_8\ : label is "lutpair17";
  attribute HLUTNM of \interim[19]_i_9\ : label is "lutpair16";
  attribute HLUTNM of \interim[23]_i_2\ : label is "lutpair22";
  attribute HLUTNM of \interim[23]_i_3\ : label is "lutpair21";
  attribute HLUTNM of \interim[23]_i_4\ : label is "lutpair20";
  attribute HLUTNM of \interim[23]_i_5\ : label is "lutpair19";
  attribute HLUTNM of \interim[23]_i_6\ : label is "lutpair23";
  attribute HLUTNM of \interim[23]_i_7\ : label is "lutpair22";
  attribute HLUTNM of \interim[23]_i_8\ : label is "lutpair21";
  attribute HLUTNM of \interim[23]_i_9\ : label is "lutpair20";
  attribute HLUTNM of \interim[27]_i_2\ : label is "lutpair26";
  attribute HLUTNM of \interim[27]_i_3\ : label is "lutpair25";
  attribute HLUTNM of \interim[27]_i_4\ : label is "lutpair24";
  attribute HLUTNM of \interim[27]_i_5\ : label is "lutpair23";
  attribute HLUTNM of \interim[27]_i_6\ : label is "lutpair27";
  attribute HLUTNM of \interim[27]_i_7\ : label is "lutpair26";
  attribute HLUTNM of \interim[27]_i_8\ : label is "lutpair25";
  attribute HLUTNM of \interim[27]_i_9\ : label is "lutpair24";
  attribute HLUTNM of \interim[31]_i_2\ : label is "lutpair29";
  attribute HLUTNM of \interim[31]_i_3\ : label is "lutpair28";
  attribute HLUTNM of \interim[31]_i_4\ : label is "lutpair27";
  attribute HLUTNM of \interim[31]_i_7\ : label is "lutpair29";
  attribute HLUTNM of \interim[31]_i_8\ : label is "lutpair28";
  attribute HLUTNM of \interim[3]_i_2\ : label is "lutpair2";
  attribute HLUTNM of \interim[3]_i_3\ : label is "lutpair1";
  attribute HLUTNM of \interim[3]_i_4\ : label is "lutpair0";
  attribute HLUTNM of \interim[3]_i_5\ : label is "lutpair3";
  attribute HLUTNM of \interim[3]_i_6\ : label is "lutpair2";
  attribute HLUTNM of \interim[3]_i_7\ : label is "lutpair1";
  attribute HLUTNM of \interim[3]_i_8\ : label is "lutpair0";
  attribute HLUTNM of \interim[7]_i_2\ : label is "lutpair6";
  attribute HLUTNM of \interim[7]_i_3\ : label is "lutpair5";
  attribute HLUTNM of \interim[7]_i_4\ : label is "lutpair4";
  attribute HLUTNM of \interim[7]_i_5\ : label is "lutpair3";
  attribute HLUTNM of \interim[7]_i_6\ : label is "lutpair7";
  attribute HLUTNM of \interim[7]_i_7\ : label is "lutpair6";
  attribute HLUTNM of \interim[7]_i_8\ : label is "lutpair5";
  attribute HLUTNM of \interim[7]_i_9\ : label is "lutpair4";
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of \interim_reg[11]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \interim_reg[15]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \interim_reg[19]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \interim_reg[23]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \interim_reg[27]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \interim_reg[31]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \interim_reg[3]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \interim_reg[7]_i_1\ : label is 35;
  attribute COMPARATOR_THRESHOLD : integer;
  attribute COMPARATOR_THRESHOLD of velocity1_carry : label is 11;
  attribute COMPARATOR_THRESHOLD of \velocity1_carry__0\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \velocity1_carry__1\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \velocity1_carry__2\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \velocity1_inferred__0/i__carry\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \velocity1_inferred__0/i__carry__0\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \velocity1_inferred__0/i__carry__1\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \velocity1_inferred__0/i__carry__2\ : label is 11;
  attribute ADDER_THRESHOLD of velocity2_carry : label is 35;
  attribute ADDER_THRESHOLD of \velocity2_carry__0\ : label is 35;
  attribute ADDER_THRESHOLD of \velocity2_carry__1\ : label is 35;
  attribute ADDER_THRESHOLD of \velocity2_carry__2\ : label is 35;
  attribute ADDER_THRESHOLD of \velocity2_carry__3\ : label is 35;
  attribute ADDER_THRESHOLD of \velocity2_carry__4\ : label is 35;
  attribute ADDER_THRESHOLD of \velocity2_carry__5\ : label is 35;
  attribute ADDER_THRESHOLD of \velocity2_carry__6\ : label is 35;
  attribute ADDER_THRESHOLD of \velocity2_inferred__0/i__carry\ : label is 35;
  attribute ADDER_THRESHOLD of \velocity2_inferred__0/i__carry__0\ : label is 35;
  attribute ADDER_THRESHOLD of \velocity2_inferred__0/i__carry__1\ : label is 35;
  attribute ADDER_THRESHOLD of \velocity2_inferred__0/i__carry__2\ : label is 35;
  attribute ADDER_THRESHOLD of \velocity2_inferred__0/i__carry__3\ : label is 35;
  attribute ADDER_THRESHOLD of \velocity2_inferred__0/i__carry__4\ : label is 35;
  attribute ADDER_THRESHOLD of \velocity2_inferred__0/i__carry__5\ : label is 35;
  attribute ADDER_THRESHOLD of \velocity2_inferred__0/i__carry__6\ : label is 35;
begin
  Q(31 downto 0) <= \^q\(31 downto 0);
  new_velocity_available_0(0) <= \^new_velocity_available_0\(0);
\i__carry__0_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => \velocity2_inferred__0/i__carry__2_n_5\,
      I1 => \velocity2_inferred__0/i__carry__2_n_4\,
      O => \i__carry__0_i_1_n_0\
    );
\i__carry__0_i_1__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(7),
      I1 => interim(7),
      O => \i__carry__0_i_1__0_n_0\
    );
\i__carry__0_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => \velocity2_inferred__0/i__carry__2_n_7\,
      I1 => \velocity2_inferred__0/i__carry__2_n_6\,
      O => \i__carry__0_i_2_n_0\
    );
\i__carry__0_i_2__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(6),
      I1 => interim(6),
      O => \i__carry__0_i_2__0_n_0\
    );
\i__carry__0_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => \velocity2_inferred__0/i__carry__1_n_5\,
      I1 => \velocity2_inferred__0/i__carry__1_n_4\,
      O => \i__carry__0_i_3_n_0\
    );
\i__carry__0_i_3__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(5),
      I1 => interim(5),
      O => \i__carry__0_i_3__0_n_0\
    );
\i__carry__0_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => \velocity2_inferred__0/i__carry__1_n_7\,
      I1 => \velocity2_inferred__0/i__carry__1_n_6\,
      O => \i__carry__0_i_4_n_0\
    );
\i__carry__0_i_4__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(4),
      I1 => interim(4),
      O => \i__carry__0_i_4__0_n_0\
    );
\i__carry__0_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \velocity2_inferred__0/i__carry__2_n_5\,
      I1 => \velocity2_inferred__0/i__carry__2_n_4\,
      O => \i__carry__0_i_5_n_0\
    );
\i__carry__0_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \velocity2_inferred__0/i__carry__2_n_7\,
      I1 => \velocity2_inferred__0/i__carry__2_n_6\,
      O => \i__carry__0_i_6_n_0\
    );
\i__carry__0_i_7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \velocity2_inferred__0/i__carry__1_n_5\,
      I1 => \velocity2_inferred__0/i__carry__1_n_4\,
      O => \i__carry__0_i_7_n_0\
    );
\i__carry__0_i_8\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \velocity2_inferred__0/i__carry__1_n_7\,
      I1 => \velocity2_inferred__0/i__carry__1_n_6\,
      O => \i__carry__0_i_8_n_0\
    );
\i__carry__1_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => \velocity2_inferred__0/i__carry__4_n_5\,
      I1 => \velocity2_inferred__0/i__carry__4_n_4\,
      O => \i__carry__1_i_1_n_0\
    );
\i__carry__1_i_1__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(11),
      I1 => interim(11),
      O => \i__carry__1_i_1__0_n_0\
    );
\i__carry__1_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => \velocity2_inferred__0/i__carry__4_n_7\,
      I1 => \velocity2_inferred__0/i__carry__4_n_6\,
      O => \i__carry__1_i_2_n_0\
    );
\i__carry__1_i_2__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(10),
      I1 => interim(10),
      O => \i__carry__1_i_2__0_n_0\
    );
\i__carry__1_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => \velocity2_inferred__0/i__carry__3_n_5\,
      I1 => \velocity2_inferred__0/i__carry__3_n_4\,
      O => \i__carry__1_i_3_n_0\
    );
\i__carry__1_i_3__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(9),
      I1 => interim(9),
      O => \i__carry__1_i_3__0_n_0\
    );
\i__carry__1_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => \velocity2_inferred__0/i__carry__3_n_7\,
      I1 => \velocity2_inferred__0/i__carry__3_n_6\,
      O => \i__carry__1_i_4_n_0\
    );
\i__carry__1_i_4__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(8),
      I1 => interim(8),
      O => \i__carry__1_i_4__0_n_0\
    );
\i__carry__1_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \velocity2_inferred__0/i__carry__4_n_5\,
      I1 => \velocity2_inferred__0/i__carry__4_n_4\,
      O => \i__carry__1_i_5_n_0\
    );
\i__carry__1_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \velocity2_inferred__0/i__carry__4_n_7\,
      I1 => \velocity2_inferred__0/i__carry__4_n_6\,
      O => \i__carry__1_i_6_n_0\
    );
\i__carry__1_i_7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \velocity2_inferred__0/i__carry__3_n_5\,
      I1 => \velocity2_inferred__0/i__carry__3_n_4\,
      O => \i__carry__1_i_7_n_0\
    );
\i__carry__1_i_8\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \velocity2_inferred__0/i__carry__3_n_7\,
      I1 => \velocity2_inferred__0/i__carry__3_n_6\,
      O => \i__carry__1_i_8_n_0\
    );
\i__carry__2_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \velocity2_inferred__0/i__carry__6_n_5\,
      I1 => \velocity2_inferred__0/i__carry__6_n_4\,
      O => \i__carry__2_i_1_n_0\
    );
\i__carry__2_i_1__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(15),
      I1 => interim(15),
      O => \i__carry__2_i_1__0_n_0\
    );
\i__carry__2_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => \velocity2_inferred__0/i__carry__6_n_7\,
      I1 => \velocity2_inferred__0/i__carry__6_n_6\,
      O => \i__carry__2_i_2_n_0\
    );
\i__carry__2_i_2__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(14),
      I1 => interim(14),
      O => \i__carry__2_i_2__0_n_0\
    );
\i__carry__2_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => \velocity2_inferred__0/i__carry__5_n_5\,
      I1 => \velocity2_inferred__0/i__carry__5_n_4\,
      O => \i__carry__2_i_3_n_0\
    );
\i__carry__2_i_3__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(13),
      I1 => interim(13),
      O => \i__carry__2_i_3__0_n_0\
    );
\i__carry__2_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => \velocity2_inferred__0/i__carry__5_n_7\,
      I1 => \velocity2_inferred__0/i__carry__5_n_6\,
      O => \i__carry__2_i_4_n_0\
    );
\i__carry__2_i_4__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(12),
      I1 => interim(12),
      O => \i__carry__2_i_4__0_n_0\
    );
\i__carry__2_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \velocity2_inferred__0/i__carry__6_n_5\,
      I1 => \velocity2_inferred__0/i__carry__6_n_4\,
      O => \i__carry__2_i_5_n_0\
    );
\i__carry__2_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \velocity2_inferred__0/i__carry__6_n_7\,
      I1 => \velocity2_inferred__0/i__carry__6_n_6\,
      O => \i__carry__2_i_6_n_0\
    );
\i__carry__2_i_7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \velocity2_inferred__0/i__carry__5_n_5\,
      I1 => \velocity2_inferred__0/i__carry__5_n_4\,
      O => \i__carry__2_i_7_n_0\
    );
\i__carry__2_i_8\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \velocity2_inferred__0/i__carry__5_n_7\,
      I1 => \velocity2_inferred__0/i__carry__5_n_6\,
      O => \i__carry__2_i_8_n_0\
    );
\i__carry__3_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(19),
      I1 => interim(19),
      O => \i__carry__3_i_1_n_0\
    );
\i__carry__3_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(18),
      I1 => interim(18),
      O => \i__carry__3_i_2_n_0\
    );
\i__carry__3_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(17),
      I1 => interim(17),
      O => \i__carry__3_i_3_n_0\
    );
\i__carry__3_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(16),
      I1 => interim(16),
      O => \i__carry__3_i_4_n_0\
    );
\i__carry__4_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(23),
      I1 => interim(23),
      O => \i__carry__4_i_1_n_0\
    );
\i__carry__4_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(22),
      I1 => interim(22),
      O => \i__carry__4_i_2_n_0\
    );
\i__carry__4_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(21),
      I1 => interim(21),
      O => \i__carry__4_i_3_n_0\
    );
\i__carry__4_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(20),
      I1 => interim(20),
      O => \i__carry__4_i_4_n_0\
    );
\i__carry__5_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(27),
      I1 => interim(27),
      O => \i__carry__5_i_1_n_0\
    );
\i__carry__5_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(26),
      I1 => interim(26),
      O => \i__carry__5_i_2_n_0\
    );
\i__carry__5_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(25),
      I1 => interim(25),
      O => \i__carry__5_i_3_n_0\
    );
\i__carry__5_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(24),
      I1 => interim(24),
      O => \i__carry__5_i_4_n_0\
    );
\i__carry__6_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(31),
      I1 => interim(31),
      O => \i__carry__6_i_1_n_0\
    );
\i__carry__6_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(30),
      I1 => interim(30),
      O => \i__carry__6_i_2_n_0\
    );
\i__carry__6_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(29),
      I1 => interim(29),
      O => \i__carry__6_i_3_n_0\
    );
\i__carry__6_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(28),
      I1 => interim(28),
      O => \i__carry__6_i_4_n_0\
    );
\i__carry_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => \velocity2_inferred__0/i__carry__0_n_5\,
      I1 => \velocity2_inferred__0/i__carry__0_n_4\,
      O => \i__carry_i_1_n_0\
    );
\i__carry_i_1__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(3),
      I1 => interim(3),
      O => \i__carry_i_1__0_n_0\
    );
\i__carry_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => \velocity2_inferred__0/i__carry_n_5\,
      I1 => \velocity2_inferred__0/i__carry_n_4\,
      O => \i__carry_i_2_n_0\
    );
\i__carry_i_2__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(2),
      I1 => interim(2),
      O => \i__carry_i_2__0_n_0\
    );
\i__carry_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => \velocity2_inferred__0/i__carry_n_7\,
      I1 => \velocity2_inferred__0/i__carry_n_6\,
      O => \i__carry_i_3_n_0\
    );
\i__carry_i_3__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(1),
      I1 => interim(1),
      O => \i__carry_i_3__0_n_0\
    );
\i__carry_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \velocity2_inferred__0/i__carry__0_n_5\,
      I1 => \velocity2_inferred__0/i__carry__0_n_4\,
      O => \i__carry_i_4_n_0\
    );
\i__carry_i_4__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(0),
      I1 => interim(0),
      O => \i__carry_i_4__0_n_0\
    );
\i__carry_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \velocity2_inferred__0/i__carry__0_n_7\,
      I1 => \velocity2_inferred__0/i__carry__0_n_6\,
      O => \i__carry_i_5_n_0\
    );
\i__carry_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \velocity2_inferred__0/i__carry_n_5\,
      I1 => \velocity2_inferred__0/i__carry_n_4\,
      O => \i__carry_i_6_n_0\
    );
\i__carry_i_7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \velocity2_inferred__0/i__carry_n_7\,
      I1 => \velocity2_inferred__0/i__carry_n_6\,
      O => \i__carry_i_7_n_0\
    );
\interim[11]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \interim_reg[31]_1\(10),
      I1 => \interim_reg[31]_0\(10),
      I2 => \interim_reg[31]_2\(10),
      O => \interim[11]_i_2_n_0\
    );
\interim[11]_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \interim_reg[31]_1\(9),
      I1 => \interim_reg[31]_0\(9),
      I2 => \interim_reg[31]_2\(9),
      O => \interim[11]_i_3_n_0\
    );
\interim[11]_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \interim_reg[31]_1\(8),
      I1 => \interim_reg[31]_0\(8),
      I2 => \interim_reg[31]_2\(8),
      O => \interim[11]_i_4_n_0\
    );
\interim[11]_i_5\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \interim_reg[31]_1\(7),
      I1 => \interim_reg[31]_0\(7),
      I2 => \interim_reg[31]_2\(7),
      O => \interim[11]_i_5_n_0\
    );
\interim[11]_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \interim_reg[31]_1\(11),
      I1 => \interim_reg[31]_0\(11),
      I2 => \interim_reg[31]_2\(11),
      I3 => \interim[11]_i_2_n_0\,
      O => \interim[11]_i_6_n_0\
    );
\interim[11]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \interim_reg[31]_1\(10),
      I1 => \interim_reg[31]_0\(10),
      I2 => \interim_reg[31]_2\(10),
      I3 => \interim[11]_i_3_n_0\,
      O => \interim[11]_i_7_n_0\
    );
\interim[11]_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \interim_reg[31]_1\(9),
      I1 => \interim_reg[31]_0\(9),
      I2 => \interim_reg[31]_2\(9),
      I3 => \interim[11]_i_4_n_0\,
      O => \interim[11]_i_8_n_0\
    );
\interim[11]_i_9\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \interim_reg[31]_1\(8),
      I1 => \interim_reg[31]_0\(8),
      I2 => \interim_reg[31]_2\(8),
      I3 => \interim[11]_i_5_n_0\,
      O => \interim[11]_i_9_n_0\
    );
\interim[15]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \interim_reg[31]_1\(14),
      I1 => \interim_reg[31]_0\(14),
      I2 => \interim_reg[31]_2\(14),
      O => \interim[15]_i_2_n_0\
    );
\interim[15]_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \interim_reg[31]_1\(13),
      I1 => \interim_reg[31]_0\(13),
      I2 => \interim_reg[31]_2\(13),
      O => \interim[15]_i_3_n_0\
    );
\interim[15]_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \interim_reg[31]_1\(12),
      I1 => \interim_reg[31]_0\(12),
      I2 => \interim_reg[31]_2\(12),
      O => \interim[15]_i_4_n_0\
    );
\interim[15]_i_5\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \interim_reg[31]_1\(11),
      I1 => \interim_reg[31]_0\(11),
      I2 => \interim_reg[31]_2\(11),
      O => \interim[15]_i_5_n_0\
    );
\interim[15]_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \interim_reg[31]_1\(15),
      I1 => \interim_reg[31]_0\(15),
      I2 => \interim_reg[31]_2\(15),
      I3 => \interim[15]_i_2_n_0\,
      O => \interim[15]_i_6_n_0\
    );
\interim[15]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \interim_reg[31]_1\(14),
      I1 => \interim_reg[31]_0\(14),
      I2 => \interim_reg[31]_2\(14),
      I3 => \interim[15]_i_3_n_0\,
      O => \interim[15]_i_7_n_0\
    );
\interim[15]_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \interim_reg[31]_1\(13),
      I1 => \interim_reg[31]_0\(13),
      I2 => \interim_reg[31]_2\(13),
      I3 => \interim[15]_i_4_n_0\,
      O => \interim[15]_i_8_n_0\
    );
\interim[15]_i_9\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \interim_reg[31]_1\(12),
      I1 => \interim_reg[31]_0\(12),
      I2 => \interim_reg[31]_2\(12),
      I3 => \interim[15]_i_5_n_0\,
      O => \interim[15]_i_9_n_0\
    );
\interim[19]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \interim_reg[31]_1\(18),
      I1 => \interim_reg[31]_0\(18),
      I2 => \interim_reg[31]_2\(18),
      O => \interim[19]_i_2_n_0\
    );
\interim[19]_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \interim_reg[31]_1\(17),
      I1 => \interim_reg[31]_0\(17),
      I2 => \interim_reg[31]_2\(17),
      O => \interim[19]_i_3_n_0\
    );
\interim[19]_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \interim_reg[31]_1\(16),
      I1 => \interim_reg[31]_0\(16),
      I2 => \interim_reg[31]_2\(16),
      O => \interim[19]_i_4_n_0\
    );
\interim[19]_i_5\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \interim_reg[31]_1\(15),
      I1 => \interim_reg[31]_0\(15),
      I2 => \interim_reg[31]_2\(15),
      O => \interim[19]_i_5_n_0\
    );
\interim[19]_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \interim_reg[31]_1\(19),
      I1 => \interim_reg[31]_0\(19),
      I2 => \interim_reg[31]_2\(19),
      I3 => \interim[19]_i_2_n_0\,
      O => \interim[19]_i_6_n_0\
    );
\interim[19]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \interim_reg[31]_1\(18),
      I1 => \interim_reg[31]_0\(18),
      I2 => \interim_reg[31]_2\(18),
      I3 => \interim[19]_i_3_n_0\,
      O => \interim[19]_i_7_n_0\
    );
\interim[19]_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \interim_reg[31]_1\(17),
      I1 => \interim_reg[31]_0\(17),
      I2 => \interim_reg[31]_2\(17),
      I3 => \interim[19]_i_4_n_0\,
      O => \interim[19]_i_8_n_0\
    );
\interim[19]_i_9\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \interim_reg[31]_1\(16),
      I1 => \interim_reg[31]_0\(16),
      I2 => \interim_reg[31]_2\(16),
      I3 => \interim[19]_i_5_n_0\,
      O => \interim[19]_i_9_n_0\
    );
\interim[23]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \interim_reg[31]_1\(22),
      I1 => \interim_reg[31]_0\(22),
      I2 => \interim_reg[31]_2\(22),
      O => \interim[23]_i_2_n_0\
    );
\interim[23]_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \interim_reg[31]_1\(21),
      I1 => \interim_reg[31]_0\(21),
      I2 => \interim_reg[31]_2\(21),
      O => \interim[23]_i_3_n_0\
    );
\interim[23]_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \interim_reg[31]_1\(20),
      I1 => \interim_reg[31]_0\(20),
      I2 => \interim_reg[31]_2\(20),
      O => \interim[23]_i_4_n_0\
    );
\interim[23]_i_5\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \interim_reg[31]_1\(19),
      I1 => \interim_reg[31]_0\(19),
      I2 => \interim_reg[31]_2\(19),
      O => \interim[23]_i_5_n_0\
    );
\interim[23]_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \interim_reg[31]_1\(23),
      I1 => \interim_reg[31]_0\(23),
      I2 => \interim_reg[31]_2\(23),
      I3 => \interim[23]_i_2_n_0\,
      O => \interim[23]_i_6_n_0\
    );
\interim[23]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \interim_reg[31]_1\(22),
      I1 => \interim_reg[31]_0\(22),
      I2 => \interim_reg[31]_2\(22),
      I3 => \interim[23]_i_3_n_0\,
      O => \interim[23]_i_7_n_0\
    );
\interim[23]_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \interim_reg[31]_1\(21),
      I1 => \interim_reg[31]_0\(21),
      I2 => \interim_reg[31]_2\(21),
      I3 => \interim[23]_i_4_n_0\,
      O => \interim[23]_i_8_n_0\
    );
\interim[23]_i_9\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \interim_reg[31]_1\(20),
      I1 => \interim_reg[31]_0\(20),
      I2 => \interim_reg[31]_2\(20),
      I3 => \interim[23]_i_5_n_0\,
      O => \interim[23]_i_9_n_0\
    );
\interim[27]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \interim_reg[31]_1\(26),
      I1 => \interim_reg[31]_0\(26),
      I2 => \interim_reg[31]_2\(26),
      O => \interim[27]_i_2_n_0\
    );
\interim[27]_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \interim_reg[31]_1\(25),
      I1 => \interim_reg[31]_0\(25),
      I2 => \interim_reg[31]_2\(25),
      O => \interim[27]_i_3_n_0\
    );
\interim[27]_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \interim_reg[31]_1\(24),
      I1 => \interim_reg[31]_0\(24),
      I2 => \interim_reg[31]_2\(24),
      O => \interim[27]_i_4_n_0\
    );
\interim[27]_i_5\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \interim_reg[31]_1\(23),
      I1 => \interim_reg[31]_0\(23),
      I2 => \interim_reg[31]_2\(23),
      O => \interim[27]_i_5_n_0\
    );
\interim[27]_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \interim_reg[31]_1\(27),
      I1 => \interim_reg[31]_0\(27),
      I2 => \interim_reg[31]_2\(27),
      I3 => \interim[27]_i_2_n_0\,
      O => \interim[27]_i_6_n_0\
    );
\interim[27]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \interim_reg[31]_1\(26),
      I1 => \interim_reg[31]_0\(26),
      I2 => \interim_reg[31]_2\(26),
      I3 => \interim[27]_i_3_n_0\,
      O => \interim[27]_i_7_n_0\
    );
\interim[27]_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \interim_reg[31]_1\(25),
      I1 => \interim_reg[31]_0\(25),
      I2 => \interim_reg[31]_2\(25),
      I3 => \interim[27]_i_4_n_0\,
      O => \interim[27]_i_8_n_0\
    );
\interim[27]_i_9\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \interim_reg[31]_1\(24),
      I1 => \interim_reg[31]_0\(24),
      I2 => \interim_reg[31]_2\(24),
      I3 => \interim[27]_i_5_n_0\,
      O => \interim[27]_i_9_n_0\
    );
\interim[31]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \interim_reg[31]_1\(29),
      I1 => \interim_reg[31]_0\(29),
      I2 => \interim_reg[31]_2\(29),
      O => \interim[31]_i_2_n_0\
    );
\interim[31]_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \interim_reg[31]_1\(28),
      I1 => \interim_reg[31]_0\(28),
      I2 => \interim_reg[31]_2\(28),
      O => \interim[31]_i_3_n_0\
    );
\interim[31]_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \interim_reg[31]_1\(27),
      I1 => \interim_reg[31]_0\(27),
      I2 => \interim_reg[31]_2\(27),
      O => \interim[31]_i_4_n_0\
    );
\interim[31]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"17E8E817E81717E8"
    )
        port map (
      I0 => \interim_reg[31]_2\(30),
      I1 => \interim_reg[31]_0\(30),
      I2 => \interim_reg[31]_1\(30),
      I3 => \interim_reg[31]_0\(31),
      I4 => \interim_reg[31]_1\(31),
      I5 => \interim_reg[31]_2\(31),
      O => \interim[31]_i_5_n_0\
    );
\interim[31]_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \interim[31]_i_2_n_0\,
      I1 => \interim_reg[31]_0\(30),
      I2 => \interim_reg[31]_1\(30),
      I3 => \interim_reg[31]_2\(30),
      O => \interim[31]_i_6_n_0\
    );
\interim[31]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \interim_reg[31]_1\(29),
      I1 => \interim_reg[31]_0\(29),
      I2 => \interim_reg[31]_2\(29),
      I3 => \interim[31]_i_3_n_0\,
      O => \interim[31]_i_7_n_0\
    );
\interim[31]_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \interim_reg[31]_1\(28),
      I1 => \interim_reg[31]_0\(28),
      I2 => \interim_reg[31]_2\(28),
      I3 => \interim[31]_i_4_n_0\,
      O => \interim[31]_i_8_n_0\
    );
\interim[3]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \interim_reg[31]_1\(2),
      I1 => \interim_reg[31]_0\(2),
      I2 => \interim_reg[31]_2\(2),
      O => \interim[3]_i_2_n_0\
    );
\interim[3]_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \interim_reg[31]_1\(1),
      I1 => \interim_reg[31]_0\(1),
      I2 => \interim_reg[31]_2\(1),
      O => \interim[3]_i_3_n_0\
    );
\interim[3]_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \interim_reg[31]_1\(0),
      I1 => \interim_reg[31]_0\(0),
      I2 => \interim_reg[31]_2\(0),
      O => \interim[3]_i_4_n_0\
    );
\interim[3]_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \interim_reg[31]_1\(3),
      I1 => \interim_reg[31]_0\(3),
      I2 => \interim_reg[31]_2\(3),
      I3 => \interim[3]_i_2_n_0\,
      O => \interim[3]_i_5_n_0\
    );
\interim[3]_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \interim_reg[31]_1\(2),
      I1 => \interim_reg[31]_0\(2),
      I2 => \interim_reg[31]_2\(2),
      I3 => \interim[3]_i_3_n_0\,
      O => \interim[3]_i_6_n_0\
    );
\interim[3]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \interim_reg[31]_1\(1),
      I1 => \interim_reg[31]_0\(1),
      I2 => \interim_reg[31]_2\(1),
      I3 => \interim[3]_i_4_n_0\,
      O => \interim[3]_i_7_n_0\
    );
\interim[3]_i_8\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \interim_reg[31]_1\(0),
      I1 => \interim_reg[31]_0\(0),
      I2 => \interim_reg[31]_2\(0),
      O => \interim[3]_i_8_n_0\
    );
\interim[7]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \interim_reg[31]_1\(6),
      I1 => \interim_reg[31]_0\(6),
      I2 => \interim_reg[31]_2\(6),
      O => \interim[7]_i_2_n_0\
    );
\interim[7]_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \interim_reg[31]_1\(5),
      I1 => \interim_reg[31]_0\(5),
      I2 => \interim_reg[31]_2\(5),
      O => \interim[7]_i_3_n_0\
    );
\interim[7]_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \interim_reg[31]_1\(4),
      I1 => \interim_reg[31]_0\(4),
      I2 => \interim_reg[31]_2\(4),
      O => \interim[7]_i_4_n_0\
    );
\interim[7]_i_5\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \interim_reg[31]_1\(3),
      I1 => \interim_reg[31]_0\(3),
      I2 => \interim_reg[31]_2\(3),
      O => \interim[7]_i_5_n_0\
    );
\interim[7]_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \interim_reg[31]_1\(7),
      I1 => \interim_reg[31]_0\(7),
      I2 => \interim_reg[31]_2\(7),
      I3 => \interim[7]_i_2_n_0\,
      O => \interim[7]_i_6_n_0\
    );
\interim[7]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \interim_reg[31]_1\(6),
      I1 => \interim_reg[31]_0\(6),
      I2 => \interim_reg[31]_2\(6),
      I3 => \interim[7]_i_3_n_0\,
      O => \interim[7]_i_7_n_0\
    );
\interim[7]_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \interim_reg[31]_1\(5),
      I1 => \interim_reg[31]_0\(5),
      I2 => \interim_reg[31]_2\(5),
      I3 => \interim[7]_i_4_n_0\,
      O => \interim[7]_i_8_n_0\
    );
\interim[7]_i_9\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \interim_reg[31]_1\(4),
      I1 => \interim_reg[31]_0\(4),
      I2 => \interim_reg[31]_2\(4),
      I3 => \interim[7]_i_5_n_0\,
      O => \interim[7]_i_9_n_0\
    );
\interim_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \interim_reg[3]_i_1_n_7\,
      Q => interim(0),
      R => '0'
    );
\interim_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \interim_reg[11]_i_1_n_5\,
      Q => interim(10),
      R => '0'
    );
\interim_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \interim_reg[11]_i_1_n_4\,
      Q => interim(11),
      R => '0'
    );
\interim_reg[11]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \interim_reg[7]_i_1_n_0\,
      CO(3) => \interim_reg[11]_i_1_n_0\,
      CO(2) => \interim_reg[11]_i_1_n_1\,
      CO(1) => \interim_reg[11]_i_1_n_2\,
      CO(0) => \interim_reg[11]_i_1_n_3\,
      CYINIT => '0',
      DI(3) => \interim[11]_i_2_n_0\,
      DI(2) => \interim[11]_i_3_n_0\,
      DI(1) => \interim[11]_i_4_n_0\,
      DI(0) => \interim[11]_i_5_n_0\,
      O(3) => \interim_reg[11]_i_1_n_4\,
      O(2) => \interim_reg[11]_i_1_n_5\,
      O(1) => \interim_reg[11]_i_1_n_6\,
      O(0) => \interim_reg[11]_i_1_n_7\,
      S(3) => \interim[11]_i_6_n_0\,
      S(2) => \interim[11]_i_7_n_0\,
      S(1) => \interim[11]_i_8_n_0\,
      S(0) => \interim[11]_i_9_n_0\
    );
\interim_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \interim_reg[15]_i_1_n_7\,
      Q => interim(12),
      R => '0'
    );
\interim_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \interim_reg[15]_i_1_n_6\,
      Q => interim(13),
      R => '0'
    );
\interim_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \interim_reg[15]_i_1_n_5\,
      Q => interim(14),
      R => '0'
    );
\interim_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \interim_reg[15]_i_1_n_4\,
      Q => interim(15),
      R => '0'
    );
\interim_reg[15]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \interim_reg[11]_i_1_n_0\,
      CO(3) => \interim_reg[15]_i_1_n_0\,
      CO(2) => \interim_reg[15]_i_1_n_1\,
      CO(1) => \interim_reg[15]_i_1_n_2\,
      CO(0) => \interim_reg[15]_i_1_n_3\,
      CYINIT => '0',
      DI(3) => \interim[15]_i_2_n_0\,
      DI(2) => \interim[15]_i_3_n_0\,
      DI(1) => \interim[15]_i_4_n_0\,
      DI(0) => \interim[15]_i_5_n_0\,
      O(3) => \interim_reg[15]_i_1_n_4\,
      O(2) => \interim_reg[15]_i_1_n_5\,
      O(1) => \interim_reg[15]_i_1_n_6\,
      O(0) => \interim_reg[15]_i_1_n_7\,
      S(3) => \interim[15]_i_6_n_0\,
      S(2) => \interim[15]_i_7_n_0\,
      S(1) => \interim[15]_i_8_n_0\,
      S(0) => \interim[15]_i_9_n_0\
    );
\interim_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \interim_reg[19]_i_1_n_7\,
      Q => interim(16),
      R => '0'
    );
\interim_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \interim_reg[19]_i_1_n_6\,
      Q => interim(17),
      R => '0'
    );
\interim_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \interim_reg[19]_i_1_n_5\,
      Q => interim(18),
      R => '0'
    );
\interim_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \interim_reg[19]_i_1_n_4\,
      Q => interim(19),
      R => '0'
    );
\interim_reg[19]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \interim_reg[15]_i_1_n_0\,
      CO(3) => \interim_reg[19]_i_1_n_0\,
      CO(2) => \interim_reg[19]_i_1_n_1\,
      CO(1) => \interim_reg[19]_i_1_n_2\,
      CO(0) => \interim_reg[19]_i_1_n_3\,
      CYINIT => '0',
      DI(3) => \interim[19]_i_2_n_0\,
      DI(2) => \interim[19]_i_3_n_0\,
      DI(1) => \interim[19]_i_4_n_0\,
      DI(0) => \interim[19]_i_5_n_0\,
      O(3) => \interim_reg[19]_i_1_n_4\,
      O(2) => \interim_reg[19]_i_1_n_5\,
      O(1) => \interim_reg[19]_i_1_n_6\,
      O(0) => \interim_reg[19]_i_1_n_7\,
      S(3) => \interim[19]_i_6_n_0\,
      S(2) => \interim[19]_i_7_n_0\,
      S(1) => \interim[19]_i_8_n_0\,
      S(0) => \interim[19]_i_9_n_0\
    );
\interim_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \interim_reg[3]_i_1_n_6\,
      Q => interim(1),
      R => '0'
    );
\interim_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \interim_reg[23]_i_1_n_7\,
      Q => interim(20),
      R => '0'
    );
\interim_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \interim_reg[23]_i_1_n_6\,
      Q => interim(21),
      R => '0'
    );
\interim_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \interim_reg[23]_i_1_n_5\,
      Q => interim(22),
      R => '0'
    );
\interim_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \interim_reg[23]_i_1_n_4\,
      Q => interim(23),
      R => '0'
    );
\interim_reg[23]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \interim_reg[19]_i_1_n_0\,
      CO(3) => \interim_reg[23]_i_1_n_0\,
      CO(2) => \interim_reg[23]_i_1_n_1\,
      CO(1) => \interim_reg[23]_i_1_n_2\,
      CO(0) => \interim_reg[23]_i_1_n_3\,
      CYINIT => '0',
      DI(3) => \interim[23]_i_2_n_0\,
      DI(2) => \interim[23]_i_3_n_0\,
      DI(1) => \interim[23]_i_4_n_0\,
      DI(0) => \interim[23]_i_5_n_0\,
      O(3) => \interim_reg[23]_i_1_n_4\,
      O(2) => \interim_reg[23]_i_1_n_5\,
      O(1) => \interim_reg[23]_i_1_n_6\,
      O(0) => \interim_reg[23]_i_1_n_7\,
      S(3) => \interim[23]_i_6_n_0\,
      S(2) => \interim[23]_i_7_n_0\,
      S(1) => \interim[23]_i_8_n_0\,
      S(0) => \interim[23]_i_9_n_0\
    );
\interim_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \interim_reg[27]_i_1_n_7\,
      Q => interim(24),
      R => '0'
    );
\interim_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \interim_reg[27]_i_1_n_6\,
      Q => interim(25),
      R => '0'
    );
\interim_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \interim_reg[27]_i_1_n_5\,
      Q => interim(26),
      R => '0'
    );
\interim_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \interim_reg[27]_i_1_n_4\,
      Q => interim(27),
      R => '0'
    );
\interim_reg[27]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \interim_reg[23]_i_1_n_0\,
      CO(3) => \interim_reg[27]_i_1_n_0\,
      CO(2) => \interim_reg[27]_i_1_n_1\,
      CO(1) => \interim_reg[27]_i_1_n_2\,
      CO(0) => \interim_reg[27]_i_1_n_3\,
      CYINIT => '0',
      DI(3) => \interim[27]_i_2_n_0\,
      DI(2) => \interim[27]_i_3_n_0\,
      DI(1) => \interim[27]_i_4_n_0\,
      DI(0) => \interim[27]_i_5_n_0\,
      O(3) => \interim_reg[27]_i_1_n_4\,
      O(2) => \interim_reg[27]_i_1_n_5\,
      O(1) => \interim_reg[27]_i_1_n_6\,
      O(0) => \interim_reg[27]_i_1_n_7\,
      S(3) => \interim[27]_i_6_n_0\,
      S(2) => \interim[27]_i_7_n_0\,
      S(1) => \interim[27]_i_8_n_0\,
      S(0) => \interim[27]_i_9_n_0\
    );
\interim_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \interim_reg[31]_i_1_n_7\,
      Q => interim(28),
      R => '0'
    );
\interim_reg[29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \interim_reg[31]_i_1_n_6\,
      Q => interim(29),
      R => '0'
    );
\interim_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \interim_reg[3]_i_1_n_5\,
      Q => interim(2),
      R => '0'
    );
\interim_reg[30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \interim_reg[31]_i_1_n_5\,
      Q => interim(30),
      R => '0'
    );
\interim_reg[31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \interim_reg[31]_i_1_n_4\,
      Q => interim(31),
      R => '0'
    );
\interim_reg[31]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \interim_reg[27]_i_1_n_0\,
      CO(3) => \NLW_interim_reg[31]_i_1_CO_UNCONNECTED\(3),
      CO(2) => \interim_reg[31]_i_1_n_1\,
      CO(1) => \interim_reg[31]_i_1_n_2\,
      CO(0) => \interim_reg[31]_i_1_n_3\,
      CYINIT => '0',
      DI(3) => '0',
      DI(2) => \interim[31]_i_2_n_0\,
      DI(1) => \interim[31]_i_3_n_0\,
      DI(0) => \interim[31]_i_4_n_0\,
      O(3) => \interim_reg[31]_i_1_n_4\,
      O(2) => \interim_reg[31]_i_1_n_5\,
      O(1) => \interim_reg[31]_i_1_n_6\,
      O(0) => \interim_reg[31]_i_1_n_7\,
      S(3) => \interim[31]_i_5_n_0\,
      S(2) => \interim[31]_i_6_n_0\,
      S(1) => \interim[31]_i_7_n_0\,
      S(0) => \interim[31]_i_8_n_0\
    );
\interim_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \interim_reg[3]_i_1_n_4\,
      Q => interim(3),
      R => '0'
    );
\interim_reg[3]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \interim_reg[3]_i_1_n_0\,
      CO(2) => \interim_reg[3]_i_1_n_1\,
      CO(1) => \interim_reg[3]_i_1_n_2\,
      CO(0) => \interim_reg[3]_i_1_n_3\,
      CYINIT => '0',
      DI(3) => \interim[3]_i_2_n_0\,
      DI(2) => \interim[3]_i_3_n_0\,
      DI(1) => \interim[3]_i_4_n_0\,
      DI(0) => '0',
      O(3) => \interim_reg[3]_i_1_n_4\,
      O(2) => \interim_reg[3]_i_1_n_5\,
      O(1) => \interim_reg[3]_i_1_n_6\,
      O(0) => \interim_reg[3]_i_1_n_7\,
      S(3) => \interim[3]_i_5_n_0\,
      S(2) => \interim[3]_i_6_n_0\,
      S(1) => \interim[3]_i_7_n_0\,
      S(0) => \interim[3]_i_8_n_0\
    );
\interim_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \interim_reg[7]_i_1_n_7\,
      Q => interim(4),
      R => '0'
    );
\interim_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \interim_reg[7]_i_1_n_6\,
      Q => interim(5),
      R => '0'
    );
\interim_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \interim_reg[7]_i_1_n_5\,
      Q => interim(6),
      R => '0'
    );
\interim_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \interim_reg[7]_i_1_n_4\,
      Q => interim(7),
      R => '0'
    );
\interim_reg[7]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \interim_reg[3]_i_1_n_0\,
      CO(3) => \interim_reg[7]_i_1_n_0\,
      CO(2) => \interim_reg[7]_i_1_n_1\,
      CO(1) => \interim_reg[7]_i_1_n_2\,
      CO(0) => \interim_reg[7]_i_1_n_3\,
      CYINIT => '0',
      DI(3) => \interim[7]_i_2_n_0\,
      DI(2) => \interim[7]_i_3_n_0\,
      DI(1) => \interim[7]_i_4_n_0\,
      DI(0) => \interim[7]_i_5_n_0\,
      O(3) => \interim_reg[7]_i_1_n_4\,
      O(2) => \interim_reg[7]_i_1_n_5\,
      O(1) => \interim_reg[7]_i_1_n_6\,
      O(0) => \interim_reg[7]_i_1_n_7\,
      S(3) => \interim[7]_i_6_n_0\,
      S(2) => \interim[7]_i_7_n_0\,
      S(1) => \interim[7]_i_8_n_0\,
      S(0) => \interim[7]_i_9_n_0\
    );
\interim_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \interim_reg[11]_i_1_n_7\,
      Q => interim(8),
      R => '0'
    );
\interim_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => \interim_reg[11]_i_1_n_6\,
      Q => interim(9),
      R => '0'
    );
nv_flag_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"EEE8"
    )
        port map (
      I0 => \^new_velocity_available_0\(0),
      I1 => ps_ready_0,
      I2 => \velocity1_inferred__0/i__carry__2_n_0\,
      I3 => \velocity1_carry__2_n_0\,
      O => nv_flag_i_1_n_0
    );
nv_flag_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => '1',
      D => nv_flag_i_1_n_0,
      Q => \^new_velocity_available_0\(0),
      R => '0'
    );
velocity1_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => velocity1_carry_n_0,
      CO(2) => velocity1_carry_n_1,
      CO(1) => velocity1_carry_n_2,
      CO(0) => velocity1_carry_n_3,
      CYINIT => '0',
      DI(3) => velocity1_carry_i_1_n_0,
      DI(2) => velocity2(5),
      DI(1) => velocity1_carry_i_2_n_0,
      DI(0) => velocity1_carry_i_3_n_0,
      O(3 downto 0) => NLW_velocity1_carry_O_UNCONNECTED(3 downto 0),
      S(3) => velocity1_carry_i_4_n_0,
      S(2) => velocity1_carry_i_5_n_0,
      S(1) => velocity1_carry_i_6_n_0,
      S(0) => velocity1_carry_i_7_n_0
    );
\velocity1_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => velocity1_carry_n_0,
      CO(3) => \velocity1_carry__0_n_0\,
      CO(2) => \velocity1_carry__0_n_1\,
      CO(1) => \velocity1_carry__0_n_2\,
      CO(0) => \velocity1_carry__0_n_3\,
      CYINIT => '0',
      DI(3) => \velocity1_carry__0_i_1_n_0\,
      DI(2) => \velocity1_carry__0_i_2_n_0\,
      DI(1) => \velocity1_carry__0_i_3_n_0\,
      DI(0) => \velocity1_carry__0_i_4_n_0\,
      O(3 downto 0) => \NLW_velocity1_carry__0_O_UNCONNECTED\(3 downto 0),
      S(3) => \velocity1_carry__0_i_5_n_0\,
      S(2) => \velocity1_carry__0_i_6_n_0\,
      S(1) => \velocity1_carry__0_i_7_n_0\,
      S(0) => \velocity1_carry__0_i_8_n_0\
    );
\velocity1_carry__0_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => velocity2(14),
      I1 => velocity2(15),
      O => \velocity1_carry__0_i_1_n_0\
    );
\velocity1_carry__0_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => velocity2(12),
      I1 => velocity2(13),
      O => \velocity1_carry__0_i_2_n_0\
    );
\velocity1_carry__0_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => velocity2(10),
      I1 => velocity2(11),
      O => \velocity1_carry__0_i_3_n_0\
    );
\velocity1_carry__0_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => velocity2(8),
      I1 => velocity2(9),
      O => \velocity1_carry__0_i_4_n_0\
    );
\velocity1_carry__0_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => velocity2(14),
      I1 => velocity2(15),
      O => \velocity1_carry__0_i_5_n_0\
    );
\velocity1_carry__0_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => velocity2(12),
      I1 => velocity2(13),
      O => \velocity1_carry__0_i_6_n_0\
    );
\velocity1_carry__0_i_7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => velocity2(10),
      I1 => velocity2(11),
      O => \velocity1_carry__0_i_7_n_0\
    );
\velocity1_carry__0_i_8\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => velocity2(8),
      I1 => velocity2(9),
      O => \velocity1_carry__0_i_8_n_0\
    );
\velocity1_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \velocity1_carry__0_n_0\,
      CO(3) => \velocity1_carry__1_n_0\,
      CO(2) => \velocity1_carry__1_n_1\,
      CO(1) => \velocity1_carry__1_n_2\,
      CO(0) => \velocity1_carry__1_n_3\,
      CYINIT => '0',
      DI(3) => \velocity1_carry__1_i_1_n_0\,
      DI(2) => \velocity1_carry__1_i_2_n_0\,
      DI(1) => \velocity1_carry__1_i_3_n_0\,
      DI(0) => \velocity1_carry__1_i_4_n_0\,
      O(3 downto 0) => \NLW_velocity1_carry__1_O_UNCONNECTED\(3 downto 0),
      S(3) => \velocity1_carry__1_i_5_n_0\,
      S(2) => \velocity1_carry__1_i_6_n_0\,
      S(1) => \velocity1_carry__1_i_7_n_0\,
      S(0) => \velocity1_carry__1_i_8_n_0\
    );
\velocity1_carry__1_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => velocity2(22),
      I1 => velocity2(23),
      O => \velocity1_carry__1_i_1_n_0\
    );
\velocity1_carry__1_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => velocity2(20),
      I1 => velocity2(21),
      O => \velocity1_carry__1_i_2_n_0\
    );
\velocity1_carry__1_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => velocity2(18),
      I1 => velocity2(19),
      O => \velocity1_carry__1_i_3_n_0\
    );
\velocity1_carry__1_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => velocity2(16),
      I1 => velocity2(17),
      O => \velocity1_carry__1_i_4_n_0\
    );
\velocity1_carry__1_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => velocity2(22),
      I1 => velocity2(23),
      O => \velocity1_carry__1_i_5_n_0\
    );
\velocity1_carry__1_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => velocity2(20),
      I1 => velocity2(21),
      O => \velocity1_carry__1_i_6_n_0\
    );
\velocity1_carry__1_i_7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => velocity2(18),
      I1 => velocity2(19),
      O => \velocity1_carry__1_i_7_n_0\
    );
\velocity1_carry__1_i_8\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => velocity2(16),
      I1 => velocity2(17),
      O => \velocity1_carry__1_i_8_n_0\
    );
\velocity1_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \velocity1_carry__1_n_0\,
      CO(3) => \velocity1_carry__2_n_0\,
      CO(2) => \velocity1_carry__2_n_1\,
      CO(1) => \velocity1_carry__2_n_2\,
      CO(0) => \velocity1_carry__2_n_3\,
      CYINIT => '0',
      DI(3) => \velocity1_carry__2_i_1_n_0\,
      DI(2) => \velocity1_carry__2_i_2_n_0\,
      DI(1) => \velocity1_carry__2_i_3_n_0\,
      DI(0) => \velocity1_carry__2_i_4_n_0\,
      O(3 downto 0) => \NLW_velocity1_carry__2_O_UNCONNECTED\(3 downto 0),
      S(3) => \velocity1_carry__2_i_5_n_0\,
      S(2) => \velocity1_carry__2_i_6_n_0\,
      S(1) => \velocity1_carry__2_i_7_n_0\,
      S(0) => \velocity1_carry__2_i_8_n_0\
    );
\velocity1_carry__2_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => velocity2(30),
      I1 => velocity2(31),
      O => \velocity1_carry__2_i_1_n_0\
    );
\velocity1_carry__2_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => velocity2(28),
      I1 => velocity2(29),
      O => \velocity1_carry__2_i_2_n_0\
    );
\velocity1_carry__2_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => velocity2(26),
      I1 => velocity2(27),
      O => \velocity1_carry__2_i_3_n_0\
    );
\velocity1_carry__2_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => velocity2(24),
      I1 => velocity2(25),
      O => \velocity1_carry__2_i_4_n_0\
    );
\velocity1_carry__2_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => velocity2(30),
      I1 => velocity2(31),
      O => \velocity1_carry__2_i_5_n_0\
    );
\velocity1_carry__2_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => velocity2(28),
      I1 => velocity2(29),
      O => \velocity1_carry__2_i_6_n_0\
    );
\velocity1_carry__2_i_7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => velocity2(26),
      I1 => velocity2(27),
      O => \velocity1_carry__2_i_7_n_0\
    );
\velocity1_carry__2_i_8\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => velocity2(24),
      I1 => velocity2(25),
      O => \velocity1_carry__2_i_8_n_0\
    );
velocity1_carry_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => velocity2(6),
      I1 => velocity2(7),
      O => velocity1_carry_i_1_n_0
    );
velocity1_carry_i_2: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => velocity2(2),
      I1 => velocity2(3),
      O => velocity1_carry_i_2_n_0
    );
velocity1_carry_i_3: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => velocity2(0),
      I1 => velocity2(1),
      O => velocity1_carry_i_3_n_0
    );
velocity1_carry_i_4: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => velocity2(6),
      I1 => velocity2(7),
      O => velocity1_carry_i_4_n_0
    );
velocity1_carry_i_5: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => velocity2(4),
      I1 => velocity2(5),
      O => velocity1_carry_i_5_n_0
    );
velocity1_carry_i_6: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => velocity2(2),
      I1 => velocity2(3),
      O => velocity1_carry_i_6_n_0
    );
velocity1_carry_i_7: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => velocity2(0),
      I1 => velocity2(1),
      O => velocity1_carry_i_7_n_0
    );
\velocity1_inferred__0/i__carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \velocity1_inferred__0/i__carry_n_0\,
      CO(2) => \velocity1_inferred__0/i__carry_n_1\,
      CO(1) => \velocity1_inferred__0/i__carry_n_2\,
      CO(0) => \velocity1_inferred__0/i__carry_n_3\,
      CYINIT => '0',
      DI(3) => \i__carry_i_1_n_0\,
      DI(2) => \velocity2_inferred__0/i__carry__0_n_6\,
      DI(1) => \i__carry_i_2_n_0\,
      DI(0) => \i__carry_i_3_n_0\,
      O(3 downto 0) => \NLW_velocity1_inferred__0/i__carry_O_UNCONNECTED\(3 downto 0),
      S(3) => \i__carry_i_4_n_0\,
      S(2) => \i__carry_i_5_n_0\,
      S(1) => \i__carry_i_6_n_0\,
      S(0) => \i__carry_i_7_n_0\
    );
\velocity1_inferred__0/i__carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \velocity1_inferred__0/i__carry_n_0\,
      CO(3) => \velocity1_inferred__0/i__carry__0_n_0\,
      CO(2) => \velocity1_inferred__0/i__carry__0_n_1\,
      CO(1) => \velocity1_inferred__0/i__carry__0_n_2\,
      CO(0) => \velocity1_inferred__0/i__carry__0_n_3\,
      CYINIT => '0',
      DI(3) => \i__carry__0_i_1_n_0\,
      DI(2) => \i__carry__0_i_2_n_0\,
      DI(1) => \i__carry__0_i_3_n_0\,
      DI(0) => \i__carry__0_i_4_n_0\,
      O(3 downto 0) => \NLW_velocity1_inferred__0/i__carry__0_O_UNCONNECTED\(3 downto 0),
      S(3) => \i__carry__0_i_5_n_0\,
      S(2) => \i__carry__0_i_6_n_0\,
      S(1) => \i__carry__0_i_7_n_0\,
      S(0) => \i__carry__0_i_8_n_0\
    );
\velocity1_inferred__0/i__carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \velocity1_inferred__0/i__carry__0_n_0\,
      CO(3) => \velocity1_inferred__0/i__carry__1_n_0\,
      CO(2) => \velocity1_inferred__0/i__carry__1_n_1\,
      CO(1) => \velocity1_inferred__0/i__carry__1_n_2\,
      CO(0) => \velocity1_inferred__0/i__carry__1_n_3\,
      CYINIT => '0',
      DI(3) => \i__carry__1_i_1_n_0\,
      DI(2) => \i__carry__1_i_2_n_0\,
      DI(1) => \i__carry__1_i_3_n_0\,
      DI(0) => \i__carry__1_i_4_n_0\,
      O(3 downto 0) => \NLW_velocity1_inferred__0/i__carry__1_O_UNCONNECTED\(3 downto 0),
      S(3) => \i__carry__1_i_5_n_0\,
      S(2) => \i__carry__1_i_6_n_0\,
      S(1) => \i__carry__1_i_7_n_0\,
      S(0) => \i__carry__1_i_8_n_0\
    );
\velocity1_inferred__0/i__carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \velocity1_inferred__0/i__carry__1_n_0\,
      CO(3) => \velocity1_inferred__0/i__carry__2_n_0\,
      CO(2) => \velocity1_inferred__0/i__carry__2_n_1\,
      CO(1) => \velocity1_inferred__0/i__carry__2_n_2\,
      CO(0) => \velocity1_inferred__0/i__carry__2_n_3\,
      CYINIT => '0',
      DI(3) => \i__carry__2_i_1_n_0\,
      DI(2) => \i__carry__2_i_2_n_0\,
      DI(1) => \i__carry__2_i_3_n_0\,
      DI(0) => \i__carry__2_i_4_n_0\,
      O(3 downto 0) => \NLW_velocity1_inferred__0/i__carry__2_O_UNCONNECTED\(3 downto 0),
      S(3) => \i__carry__2_i_5_n_0\,
      S(2) => \i__carry__2_i_6_n_0\,
      S(1) => \i__carry__2_i_7_n_0\,
      S(0) => \i__carry__2_i_8_n_0\
    );
velocity2_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => velocity2_carry_n_0,
      CO(2) => velocity2_carry_n_1,
      CO(1) => velocity2_carry_n_2,
      CO(0) => velocity2_carry_n_3,
      CYINIT => '1',
      DI(3 downto 0) => interim(3 downto 0),
      O(3 downto 0) => velocity2(3 downto 0),
      S(3) => velocity2_carry_i_1_n_0,
      S(2) => velocity2_carry_i_2_n_0,
      S(1) => velocity2_carry_i_3_n_0,
      S(0) => velocity2_carry_i_4_n_0
    );
\velocity2_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => velocity2_carry_n_0,
      CO(3) => \velocity2_carry__0_n_0\,
      CO(2) => \velocity2_carry__0_n_1\,
      CO(1) => \velocity2_carry__0_n_2\,
      CO(0) => \velocity2_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => interim(7 downto 4),
      O(3 downto 0) => velocity2(7 downto 4),
      S(3) => \velocity2_carry__0_i_1_n_0\,
      S(2) => \velocity2_carry__0_i_2_n_0\,
      S(1) => \velocity2_carry__0_i_3_n_0\,
      S(0) => \velocity2_carry__0_i_4_n_0\
    );
\velocity2_carry__0_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => interim(7),
      I1 => \^q\(7),
      O => \velocity2_carry__0_i_1_n_0\
    );
\velocity2_carry__0_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => interim(6),
      I1 => \^q\(6),
      O => \velocity2_carry__0_i_2_n_0\
    );
\velocity2_carry__0_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => interim(5),
      I1 => \^q\(5),
      O => \velocity2_carry__0_i_3_n_0\
    );
\velocity2_carry__0_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => interim(4),
      I1 => \^q\(4),
      O => \velocity2_carry__0_i_4_n_0\
    );
\velocity2_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \velocity2_carry__0_n_0\,
      CO(3) => \velocity2_carry__1_n_0\,
      CO(2) => \velocity2_carry__1_n_1\,
      CO(1) => \velocity2_carry__1_n_2\,
      CO(0) => \velocity2_carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => interim(11 downto 8),
      O(3 downto 0) => velocity2(11 downto 8),
      S(3) => \velocity2_carry__1_i_1_n_0\,
      S(2) => \velocity2_carry__1_i_2_n_0\,
      S(1) => \velocity2_carry__1_i_3_n_0\,
      S(0) => \velocity2_carry__1_i_4_n_0\
    );
\velocity2_carry__1_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => interim(11),
      I1 => \^q\(11),
      O => \velocity2_carry__1_i_1_n_0\
    );
\velocity2_carry__1_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => interim(10),
      I1 => \^q\(10),
      O => \velocity2_carry__1_i_2_n_0\
    );
\velocity2_carry__1_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => interim(9),
      I1 => \^q\(9),
      O => \velocity2_carry__1_i_3_n_0\
    );
\velocity2_carry__1_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => interim(8),
      I1 => \^q\(8),
      O => \velocity2_carry__1_i_4_n_0\
    );
\velocity2_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \velocity2_carry__1_n_0\,
      CO(3) => \velocity2_carry__2_n_0\,
      CO(2) => \velocity2_carry__2_n_1\,
      CO(1) => \velocity2_carry__2_n_2\,
      CO(0) => \velocity2_carry__2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => interim(15 downto 12),
      O(3 downto 0) => velocity2(15 downto 12),
      S(3) => \velocity2_carry__2_i_1_n_0\,
      S(2) => \velocity2_carry__2_i_2_n_0\,
      S(1) => \velocity2_carry__2_i_3_n_0\,
      S(0) => \velocity2_carry__2_i_4_n_0\
    );
\velocity2_carry__2_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => interim(15),
      I1 => \^q\(15),
      O => \velocity2_carry__2_i_1_n_0\
    );
\velocity2_carry__2_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => interim(14),
      I1 => \^q\(14),
      O => \velocity2_carry__2_i_2_n_0\
    );
\velocity2_carry__2_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => interim(13),
      I1 => \^q\(13),
      O => \velocity2_carry__2_i_3_n_0\
    );
\velocity2_carry__2_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => interim(12),
      I1 => \^q\(12),
      O => \velocity2_carry__2_i_4_n_0\
    );
\velocity2_carry__3\: unisim.vcomponents.CARRY4
     port map (
      CI => \velocity2_carry__2_n_0\,
      CO(3) => \velocity2_carry__3_n_0\,
      CO(2) => \velocity2_carry__3_n_1\,
      CO(1) => \velocity2_carry__3_n_2\,
      CO(0) => \velocity2_carry__3_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => interim(19 downto 16),
      O(3 downto 0) => velocity2(19 downto 16),
      S(3) => \velocity2_carry__3_i_1_n_0\,
      S(2) => \velocity2_carry__3_i_2_n_0\,
      S(1) => \velocity2_carry__3_i_3_n_0\,
      S(0) => \velocity2_carry__3_i_4_n_0\
    );
\velocity2_carry__3_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => interim(19),
      I1 => \^q\(19),
      O => \velocity2_carry__3_i_1_n_0\
    );
\velocity2_carry__3_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => interim(18),
      I1 => \^q\(18),
      O => \velocity2_carry__3_i_2_n_0\
    );
\velocity2_carry__3_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => interim(17),
      I1 => \^q\(17),
      O => \velocity2_carry__3_i_3_n_0\
    );
\velocity2_carry__3_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => interim(16),
      I1 => \^q\(16),
      O => \velocity2_carry__3_i_4_n_0\
    );
\velocity2_carry__4\: unisim.vcomponents.CARRY4
     port map (
      CI => \velocity2_carry__3_n_0\,
      CO(3) => \velocity2_carry__4_n_0\,
      CO(2) => \velocity2_carry__4_n_1\,
      CO(1) => \velocity2_carry__4_n_2\,
      CO(0) => \velocity2_carry__4_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => interim(23 downto 20),
      O(3 downto 0) => velocity2(23 downto 20),
      S(3) => \velocity2_carry__4_i_1_n_0\,
      S(2) => \velocity2_carry__4_i_2_n_0\,
      S(1) => \velocity2_carry__4_i_3_n_0\,
      S(0) => \velocity2_carry__4_i_4_n_0\
    );
\velocity2_carry__4_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => interim(23),
      I1 => \^q\(23),
      O => \velocity2_carry__4_i_1_n_0\
    );
\velocity2_carry__4_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => interim(22),
      I1 => \^q\(22),
      O => \velocity2_carry__4_i_2_n_0\
    );
\velocity2_carry__4_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => interim(21),
      I1 => \^q\(21),
      O => \velocity2_carry__4_i_3_n_0\
    );
\velocity2_carry__4_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => interim(20),
      I1 => \^q\(20),
      O => \velocity2_carry__4_i_4_n_0\
    );
\velocity2_carry__5\: unisim.vcomponents.CARRY4
     port map (
      CI => \velocity2_carry__4_n_0\,
      CO(3) => \velocity2_carry__5_n_0\,
      CO(2) => \velocity2_carry__5_n_1\,
      CO(1) => \velocity2_carry__5_n_2\,
      CO(0) => \velocity2_carry__5_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => interim(27 downto 24),
      O(3 downto 0) => velocity2(27 downto 24),
      S(3) => \velocity2_carry__5_i_1_n_0\,
      S(2) => \velocity2_carry__5_i_2_n_0\,
      S(1) => \velocity2_carry__5_i_3_n_0\,
      S(0) => \velocity2_carry__5_i_4_n_0\
    );
\velocity2_carry__5_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => interim(27),
      I1 => \^q\(27),
      O => \velocity2_carry__5_i_1_n_0\
    );
\velocity2_carry__5_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => interim(26),
      I1 => \^q\(26),
      O => \velocity2_carry__5_i_2_n_0\
    );
\velocity2_carry__5_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => interim(25),
      I1 => \^q\(25),
      O => \velocity2_carry__5_i_3_n_0\
    );
\velocity2_carry__5_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => interim(24),
      I1 => \^q\(24),
      O => \velocity2_carry__5_i_4_n_0\
    );
\velocity2_carry__6\: unisim.vcomponents.CARRY4
     port map (
      CI => \velocity2_carry__5_n_0\,
      CO(3) => \NLW_velocity2_carry__6_CO_UNCONNECTED\(3),
      CO(2) => \velocity2_carry__6_n_1\,
      CO(1) => \velocity2_carry__6_n_2\,
      CO(0) => \velocity2_carry__6_n_3\,
      CYINIT => '0',
      DI(3) => '0',
      DI(2 downto 0) => interim(30 downto 28),
      O(3 downto 0) => velocity2(31 downto 28),
      S(3) => \velocity2_carry__6_i_1_n_0\,
      S(2) => \velocity2_carry__6_i_2_n_0\,
      S(1) => \velocity2_carry__6_i_3_n_0\,
      S(0) => \velocity2_carry__6_i_4_n_0\
    );
\velocity2_carry__6_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => interim(31),
      I1 => \^q\(31),
      O => \velocity2_carry__6_i_1_n_0\
    );
\velocity2_carry__6_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => interim(30),
      I1 => \^q\(30),
      O => \velocity2_carry__6_i_2_n_0\
    );
\velocity2_carry__6_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => interim(29),
      I1 => \^q\(29),
      O => \velocity2_carry__6_i_3_n_0\
    );
\velocity2_carry__6_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => interim(28),
      I1 => \^q\(28),
      O => \velocity2_carry__6_i_4_n_0\
    );
velocity2_carry_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => interim(3),
      I1 => \^q\(3),
      O => velocity2_carry_i_1_n_0
    );
velocity2_carry_i_2: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => interim(2),
      I1 => \^q\(2),
      O => velocity2_carry_i_2_n_0
    );
velocity2_carry_i_3: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => interim(1),
      I1 => \^q\(1),
      O => velocity2_carry_i_3_n_0
    );
velocity2_carry_i_4: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => interim(0),
      I1 => \^q\(0),
      O => velocity2_carry_i_4_n_0
    );
\velocity2_inferred__0/i__carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \velocity2_inferred__0/i__carry_n_0\,
      CO(2) => \velocity2_inferred__0/i__carry_n_1\,
      CO(1) => \velocity2_inferred__0/i__carry_n_2\,
      CO(0) => \velocity2_inferred__0/i__carry_n_3\,
      CYINIT => '1',
      DI(3 downto 0) => \^q\(3 downto 0),
      O(3) => \velocity2_inferred__0/i__carry_n_4\,
      O(2) => \velocity2_inferred__0/i__carry_n_5\,
      O(1) => \velocity2_inferred__0/i__carry_n_6\,
      O(0) => \velocity2_inferred__0/i__carry_n_7\,
      S(3) => \i__carry_i_1__0_n_0\,
      S(2) => \i__carry_i_2__0_n_0\,
      S(1) => \i__carry_i_3__0_n_0\,
      S(0) => \i__carry_i_4__0_n_0\
    );
\velocity2_inferred__0/i__carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \velocity2_inferred__0/i__carry_n_0\,
      CO(3) => \velocity2_inferred__0/i__carry__0_n_0\,
      CO(2) => \velocity2_inferred__0/i__carry__0_n_1\,
      CO(1) => \velocity2_inferred__0/i__carry__0_n_2\,
      CO(0) => \velocity2_inferred__0/i__carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \^q\(7 downto 4),
      O(3) => \velocity2_inferred__0/i__carry__0_n_4\,
      O(2) => \velocity2_inferred__0/i__carry__0_n_5\,
      O(1) => \velocity2_inferred__0/i__carry__0_n_6\,
      O(0) => \velocity2_inferred__0/i__carry__0_n_7\,
      S(3) => \i__carry__0_i_1__0_n_0\,
      S(2) => \i__carry__0_i_2__0_n_0\,
      S(1) => \i__carry__0_i_3__0_n_0\,
      S(0) => \i__carry__0_i_4__0_n_0\
    );
\velocity2_inferred__0/i__carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \velocity2_inferred__0/i__carry__0_n_0\,
      CO(3) => \velocity2_inferred__0/i__carry__1_n_0\,
      CO(2) => \velocity2_inferred__0/i__carry__1_n_1\,
      CO(1) => \velocity2_inferred__0/i__carry__1_n_2\,
      CO(0) => \velocity2_inferred__0/i__carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \^q\(11 downto 8),
      O(3) => \velocity2_inferred__0/i__carry__1_n_4\,
      O(2) => \velocity2_inferred__0/i__carry__1_n_5\,
      O(1) => \velocity2_inferred__0/i__carry__1_n_6\,
      O(0) => \velocity2_inferred__0/i__carry__1_n_7\,
      S(3) => \i__carry__1_i_1__0_n_0\,
      S(2) => \i__carry__1_i_2__0_n_0\,
      S(1) => \i__carry__1_i_3__0_n_0\,
      S(0) => \i__carry__1_i_4__0_n_0\
    );
\velocity2_inferred__0/i__carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \velocity2_inferred__0/i__carry__1_n_0\,
      CO(3) => \velocity2_inferred__0/i__carry__2_n_0\,
      CO(2) => \velocity2_inferred__0/i__carry__2_n_1\,
      CO(1) => \velocity2_inferred__0/i__carry__2_n_2\,
      CO(0) => \velocity2_inferred__0/i__carry__2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \^q\(15 downto 12),
      O(3) => \velocity2_inferred__0/i__carry__2_n_4\,
      O(2) => \velocity2_inferred__0/i__carry__2_n_5\,
      O(1) => \velocity2_inferred__0/i__carry__2_n_6\,
      O(0) => \velocity2_inferred__0/i__carry__2_n_7\,
      S(3) => \i__carry__2_i_1__0_n_0\,
      S(2) => \i__carry__2_i_2__0_n_0\,
      S(1) => \i__carry__2_i_3__0_n_0\,
      S(0) => \i__carry__2_i_4__0_n_0\
    );
\velocity2_inferred__0/i__carry__3\: unisim.vcomponents.CARRY4
     port map (
      CI => \velocity2_inferred__0/i__carry__2_n_0\,
      CO(3) => \velocity2_inferred__0/i__carry__3_n_0\,
      CO(2) => \velocity2_inferred__0/i__carry__3_n_1\,
      CO(1) => \velocity2_inferred__0/i__carry__3_n_2\,
      CO(0) => \velocity2_inferred__0/i__carry__3_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \^q\(19 downto 16),
      O(3) => \velocity2_inferred__0/i__carry__3_n_4\,
      O(2) => \velocity2_inferred__0/i__carry__3_n_5\,
      O(1) => \velocity2_inferred__0/i__carry__3_n_6\,
      O(0) => \velocity2_inferred__0/i__carry__3_n_7\,
      S(3) => \i__carry__3_i_1_n_0\,
      S(2) => \i__carry__3_i_2_n_0\,
      S(1) => \i__carry__3_i_3_n_0\,
      S(0) => \i__carry__3_i_4_n_0\
    );
\velocity2_inferred__0/i__carry__4\: unisim.vcomponents.CARRY4
     port map (
      CI => \velocity2_inferred__0/i__carry__3_n_0\,
      CO(3) => \velocity2_inferred__0/i__carry__4_n_0\,
      CO(2) => \velocity2_inferred__0/i__carry__4_n_1\,
      CO(1) => \velocity2_inferred__0/i__carry__4_n_2\,
      CO(0) => \velocity2_inferred__0/i__carry__4_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \^q\(23 downto 20),
      O(3) => \velocity2_inferred__0/i__carry__4_n_4\,
      O(2) => \velocity2_inferred__0/i__carry__4_n_5\,
      O(1) => \velocity2_inferred__0/i__carry__4_n_6\,
      O(0) => \velocity2_inferred__0/i__carry__4_n_7\,
      S(3) => \i__carry__4_i_1_n_0\,
      S(2) => \i__carry__4_i_2_n_0\,
      S(1) => \i__carry__4_i_3_n_0\,
      S(0) => \i__carry__4_i_4_n_0\
    );
\velocity2_inferred__0/i__carry__5\: unisim.vcomponents.CARRY4
     port map (
      CI => \velocity2_inferred__0/i__carry__4_n_0\,
      CO(3) => \velocity2_inferred__0/i__carry__5_n_0\,
      CO(2) => \velocity2_inferred__0/i__carry__5_n_1\,
      CO(1) => \velocity2_inferred__0/i__carry__5_n_2\,
      CO(0) => \velocity2_inferred__0/i__carry__5_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \^q\(27 downto 24),
      O(3) => \velocity2_inferred__0/i__carry__5_n_4\,
      O(2) => \velocity2_inferred__0/i__carry__5_n_5\,
      O(1) => \velocity2_inferred__0/i__carry__5_n_6\,
      O(0) => \velocity2_inferred__0/i__carry__5_n_7\,
      S(3) => \i__carry__5_i_1_n_0\,
      S(2) => \i__carry__5_i_2_n_0\,
      S(1) => \i__carry__5_i_3_n_0\,
      S(0) => \i__carry__5_i_4_n_0\
    );
\velocity2_inferred__0/i__carry__6\: unisim.vcomponents.CARRY4
     port map (
      CI => \velocity2_inferred__0/i__carry__5_n_0\,
      CO(3) => \NLW_velocity2_inferred__0/i__carry__6_CO_UNCONNECTED\(3),
      CO(2) => \velocity2_inferred__0/i__carry__6_n_1\,
      CO(1) => \velocity2_inferred__0/i__carry__6_n_2\,
      CO(0) => \velocity2_inferred__0/i__carry__6_n_3\,
      CYINIT => '0',
      DI(3) => '0',
      DI(2 downto 0) => \^q\(30 downto 28),
      O(3) => \velocity2_inferred__0/i__carry__6_n_4\,
      O(2) => \velocity2_inferred__0/i__carry__6_n_5\,
      O(1) => \velocity2_inferred__0/i__carry__6_n_6\,
      O(0) => \velocity2_inferred__0/i__carry__6_n_7\,
      S(3) => \i__carry__6_i_1_n_0\,
      S(2) => \i__carry__6_i_2_n_0\,
      S(1) => \i__carry__6_i_3_n_0\,
      S(0) => \i__carry__6_i_4_n_0\
    );
\velocity[31]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => \velocity1_inferred__0/i__carry__2_n_0\,
      I1 => \velocity1_carry__2_n_0\,
      O => velocity0
    );
\velocity_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => velocity0,
      D => interim(0),
      Q => \^q\(0),
      R => '0'
    );
\velocity_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => velocity0,
      D => interim(10),
      Q => \^q\(10),
      R => '0'
    );
\velocity_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => velocity0,
      D => interim(11),
      Q => \^q\(11),
      R => '0'
    );
\velocity_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => velocity0,
      D => interim(12),
      Q => \^q\(12),
      R => '0'
    );
\velocity_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => velocity0,
      D => interim(13),
      Q => \^q\(13),
      R => '0'
    );
\velocity_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => velocity0,
      D => interim(14),
      Q => \^q\(14),
      R => '0'
    );
\velocity_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => velocity0,
      D => interim(15),
      Q => \^q\(15),
      R => '0'
    );
\velocity_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => velocity0,
      D => interim(16),
      Q => \^q\(16),
      R => '0'
    );
\velocity_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => velocity0,
      D => interim(17),
      Q => \^q\(17),
      R => '0'
    );
\velocity_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => velocity0,
      D => interim(18),
      Q => \^q\(18),
      R => '0'
    );
\velocity_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => velocity0,
      D => interim(19),
      Q => \^q\(19),
      R => '0'
    );
\velocity_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => velocity0,
      D => interim(1),
      Q => \^q\(1),
      R => '0'
    );
\velocity_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => velocity0,
      D => interim(20),
      Q => \^q\(20),
      R => '0'
    );
\velocity_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => velocity0,
      D => interim(21),
      Q => \^q\(21),
      R => '0'
    );
\velocity_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => velocity0,
      D => interim(22),
      Q => \^q\(22),
      R => '0'
    );
\velocity_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => velocity0,
      D => interim(23),
      Q => \^q\(23),
      R => '0'
    );
\velocity_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => velocity0,
      D => interim(24),
      Q => \^q\(24),
      R => '0'
    );
\velocity_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => velocity0,
      D => interim(25),
      Q => \^q\(25),
      R => '0'
    );
\velocity_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => velocity0,
      D => interim(26),
      Q => \^q\(26),
      R => '0'
    );
\velocity_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => velocity0,
      D => interim(27),
      Q => \^q\(27),
      R => '0'
    );
\velocity_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => velocity0,
      D => interim(28),
      Q => \^q\(28),
      R => '0'
    );
\velocity_reg[29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => velocity0,
      D => interim(29),
      Q => \^q\(29),
      R => '0'
    );
\velocity_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => velocity0,
      D => interim(2),
      Q => \^q\(2),
      R => '0'
    );
\velocity_reg[30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => velocity0,
      D => interim(30),
      Q => \^q\(30),
      R => '0'
    );
\velocity_reg[31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => velocity0,
      D => interim(31),
      Q => \^q\(31),
      R => '0'
    );
\velocity_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => velocity0,
      D => interim(3),
      Q => \^q\(3),
      R => '0'
    );
\velocity_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => velocity0,
      D => interim(4),
      Q => \^q\(4),
      R => '0'
    );
\velocity_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => velocity0,
      D => interim(5),
      Q => \^q\(5),
      R => '0'
    );
\velocity_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => velocity0,
      D => interim(6),
      Q => \^q\(6),
      R => '0'
    );
\velocity_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => velocity0,
      D => interim(7),
      Q => \^q\(7),
      R => '0'
    );
\velocity_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => velocity0,
      D => interim(8),
      Q => \^q\(8),
      R => '0'
    );
\velocity_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk(0),
      CE => velocity0,
      D => interim(9),
      Q => \^q\(9),
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_pid_reexpanded_initial_math_0_0 is
  port (
    D : out STD_LOGIC_VECTOR ( 31 downto 0 );
    p_0_in : out STD_LOGIC_VECTOR ( 26 downto 0 );
    Q : out STD_LOGIC_VECTOR ( 30 downto 0 );
    E : out STD_LOGIC_VECTOR ( 0 to 0 );
    SR : out STD_LOGIC_VECTOR ( 0 to 0 );
    angle_out_0 : out STD_LOGIC_VECTOR ( 31 downto 0 );
    \saved_target_angle_reg[30]\ : out STD_LOGIC_VECTOR ( 31 downto 0 );
    \integral_reg[31]\ : out STD_LOGIC_VECTOR ( 31 downto 0 );
    DI : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \integral_reg[7]\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \integral_reg[7]_0\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \integral_reg[11]\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \integral_reg[11]_0\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \integral_reg[15]\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \integral_reg[15]_0\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \integral_reg[19]\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \integral_reg[19]_0\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \integral_reg[23]\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \integral_reg[23]_0\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \integral_reg[27]\ : in STD_LOGIC_VECTOR ( 1 downto 0 );
    \integral_reg[27]_0\ : in STD_LOGIC_VECTOR ( 1 downto 0 );
    \integral_reg[31]_0\ : in STD_LOGIC_VECTOR ( 2 downto 0 );
    \integral_reg[31]_1\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    sys_clk : in STD_LOGIC_VECTOR ( 0 to 0 );
    new_target_angle_available_0 : in STD_LOGIC_VECTOR ( 0 to 0 );
    angle_0 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    d_term_interim_reg : in STD_LOGIC_VECTOR ( 26 downto 0 );
    \integral_reg[27]_1\ : in STD_LOGIC;
    target_angle_0 : in STD_LOGIC_VECTOR ( 31 downto 0 )
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_pid_reexpanded_initial_math_0_0;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_pid_reexpanded_initial_math_0_0 is
begin
inst: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_initial_math
     port map (
      D(31 downto 0) => D(31 downto 0),
      DI(3 downto 0) => DI(3 downto 0),
      E(0) => E(0),
      Q(30 downto 0) => Q(30 downto 0),
      S(3 downto 0) => S(3 downto 0),
      SR(0) => SR(0),
      angle_0(31 downto 0) => angle_0(31 downto 0),
      angle_out_0(31 downto 0) => angle_out_0(31 downto 0),
      d_term_interim_reg(26 downto 0) => d_term_interim_reg(26 downto 0),
      \integral_reg[11]_0\(3 downto 0) => \integral_reg[11]\(3 downto 0),
      \integral_reg[11]_1\(3 downto 0) => \integral_reg[11]_0\(3 downto 0),
      \integral_reg[15]_0\(3 downto 0) => \integral_reg[15]\(3 downto 0),
      \integral_reg[15]_1\(3 downto 0) => \integral_reg[15]_0\(3 downto 0),
      \integral_reg[19]_0\(3 downto 0) => \integral_reg[19]\(3 downto 0),
      \integral_reg[19]_1\(3 downto 0) => \integral_reg[19]_0\(3 downto 0),
      \integral_reg[23]_0\(3 downto 0) => \integral_reg[23]\(3 downto 0),
      \integral_reg[23]_1\(3 downto 0) => \integral_reg[23]_0\(3 downto 0),
      \integral_reg[27]_0\(1 downto 0) => \integral_reg[27]\(1 downto 0),
      \integral_reg[27]_1\(1 downto 0) => \integral_reg[27]_0\(1 downto 0),
      \integral_reg[27]_2\ => \integral_reg[27]_1\,
      \integral_reg[31]_0\(31 downto 0) => \integral_reg[31]\(31 downto 0),
      \integral_reg[31]_1\(2 downto 0) => \integral_reg[31]_0\(2 downto 0),
      \integral_reg[31]_2\(3 downto 0) => \integral_reg[31]_1\(3 downto 0),
      \integral_reg[7]_0\(3 downto 0) => \integral_reg[7]\(3 downto 0),
      \integral_reg[7]_1\(3 downto 0) => \integral_reg[7]_0\(3 downto 0),
      new_target_angle_available_0(0) => new_target_angle_available_0(0),
      p_0_in(26 downto 0) => p_0_in(26 downto 0),
      \saved_target_angle_reg[30]_0\(31 downto 0) => \saved_target_angle_reg[30]\(31 downto 0),
      sys_clk(0) => sys_clk(0),
      target_angle_0(31 downto 0) => target_angle_0(31 downto 0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_pid_reexpanded_prev_value_flip_flop_0_0 is
  port (
    \integral_reg[30]\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \integral_reg[29]\ : out STD_LOGIC_VECTOR ( 2 downto 0 );
    S : out STD_LOGIC_VECTOR ( 3 downto 0 );
    DI : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \integral_reg[7]\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \integral_reg[7]_0\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \integral_reg[11]\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \integral_reg[11]_0\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \integral_reg[15]\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \integral_reg[15]_0\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \integral_reg[19]\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \integral_reg[19]_0\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \integral_reg[23]\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \integral_reg[23]_0\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \integral_reg[25]\ : out STD_LOGIC_VECTOR ( 1 downto 0 );
    \integral_reg[25]_0\ : out STD_LOGIC_VECTOR ( 1 downto 0 );
    \integral_reg[26]\ : out STD_LOGIC;
    \error_reg[26]\ : out STD_LOGIC_VECTOR ( 26 downto 0 );
    Q : in STD_LOGIC_VECTOR ( 30 downto 0 );
    new_target_angle_available_0 : in STD_LOGIC_VECTOR ( 0 to 0 );
    \integral_reg[31]\ : in STD_LOGIC_VECTOR ( 31 downto 0 );
    sys_clk : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_pid_reexpanded_prev_value_flip_flop_0_0;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_pid_reexpanded_prev_value_flip_flop_0_0 is
begin
inst: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_prev_value_flip_flop
     port map (
      DI(3 downto 0) => DI(3 downto 0),
      Q(30 downto 0) => Q(30 downto 0),
      S(3 downto 0) => S(3 downto 0),
      \error_reg[26]_0\(26 downto 0) => \error_reg[26]\(26 downto 0),
      \integral_reg[11]_0\(3 downto 0) => \integral_reg[11]\(3 downto 0),
      \integral_reg[11]_1\(3 downto 0) => \integral_reg[11]_0\(3 downto 0),
      \integral_reg[15]_0\(3 downto 0) => \integral_reg[15]\(3 downto 0),
      \integral_reg[15]_1\(3 downto 0) => \integral_reg[15]_0\(3 downto 0),
      \integral_reg[19]_0\(3 downto 0) => \integral_reg[19]\(3 downto 0),
      \integral_reg[19]_1\(3 downto 0) => \integral_reg[19]_0\(3 downto 0),
      \integral_reg[23]_0\(3 downto 0) => \integral_reg[23]\(3 downto 0),
      \integral_reg[23]_1\(3 downto 0) => \integral_reg[23]_0\(3 downto 0),
      \integral_reg[25]_0\(1 downto 0) => \integral_reg[25]\(1 downto 0),
      \integral_reg[25]_1\(1 downto 0) => \integral_reg[25]_0\(1 downto 0),
      \integral_reg[26]_0\ => \integral_reg[26]\,
      \integral_reg[29]_0\(2 downto 0) => \integral_reg[29]\(2 downto 0),
      \integral_reg[30]_0\(3 downto 0) => \integral_reg[30]\(3 downto 0),
      \integral_reg[31]_0\(31 downto 0) => \integral_reg[31]\(31 downto 0),
      \integral_reg[7]_0\(3 downto 0) => \integral_reg[7]\(3 downto 0),
      \integral_reg[7]_1\(3 downto 0) => \integral_reg[7]_0\(3 downto 0),
      new_target_angle_available_0(0) => new_target_angle_available_0(0),
      sys_clk(0) => sys_clk(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_pid_reexpanded_term_calculation_0_0 is
  port (
    i_term_interim_reg : out STD_LOGIC_VECTOR ( 31 downto 0 );
    d_term_interim_reg : out STD_LOGIC_VECTOR ( 31 downto 0 );
    p_term_interim_reg : out STD_LOGIC_VECTOR ( 31 downto 0 );
    sys_clk : in STD_LOGIC_VECTOR ( 0 to 0 );
    SR : in STD_LOGIC_VECTOR ( 0 to 0 );
    ki_in_0 : in STD_LOGIC_VECTOR ( 7 downto 0 );
    D : in STD_LOGIC_VECTOR ( 31 downto 0 );
    E : in STD_LOGIC_VECTOR ( 0 to 0 );
    kd_in_0 : in STD_LOGIC_VECTOR ( 7 downto 0 );
    p_0_in : in STD_LOGIC_VECTOR ( 26 downto 0 );
    kp_in_0 : in STD_LOGIC_VECTOR ( 7 downto 0 );
    p_term_interim_reg_0 : in STD_LOGIC_VECTOR ( 31 downto 0 )
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_pid_reexpanded_term_calculation_0_0;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_pid_reexpanded_term_calculation_0_0 is
begin
inst: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_term_calculation
     port map (
      D(31 downto 0) => D(31 downto 0),
      E(0) => E(0),
      SR(0) => SR(0),
      d_term_interim_reg_0(31 downto 0) => d_term_interim_reg(31 downto 0),
      i_term_interim_reg_0(31 downto 0) => i_term_interim_reg(31 downto 0),
      kd_in_0(7 downto 0) => kd_in_0(7 downto 0),
      ki_in_0(7 downto 0) => ki_in_0(7 downto 0),
      kp_in_0(7 downto 0) => kp_in_0(7 downto 0),
      p_0_in(26 downto 0) => p_0_in(26 downto 0),
      p_term_interim_reg_0(31 downto 0) => p_term_interim_reg(31 downto 0),
      p_term_interim_reg_1(31 downto 0) => p_term_interim_reg_0(31 downto 0),
      sys_clk(0) => sys_clk(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_pid_reexpanded_velocity_calculation_0_0 is
  port (
    new_velocity_available_0 : out STD_LOGIC_VECTOR ( 0 to 0 );
    Q : out STD_LOGIC_VECTOR ( 31 downto 0 );
    sys_clk : in STD_LOGIC_VECTOR ( 0 to 0 );
    \interim_reg[31]\ : in STD_LOGIC_VECTOR ( 31 downto 0 );
    \interim_reg[31]_0\ : in STD_LOGIC_VECTOR ( 31 downto 0 );
    \interim_reg[31]_1\ : in STD_LOGIC_VECTOR ( 31 downto 0 );
    ps_ready_0 : in STD_LOGIC
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_pid_reexpanded_velocity_calculation_0_0;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_pid_reexpanded_velocity_calculation_0_0 is
begin
inst: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_velocity_calculation
     port map (
      Q(31 downto 0) => Q(31 downto 0),
      \interim_reg[31]_0\(31 downto 0) => \interim_reg[31]\(31 downto 0),
      \interim_reg[31]_1\(31 downto 0) => \interim_reg[31]_0\(31 downto 0),
      \interim_reg[31]_2\(31 downto 0) => \interim_reg[31]_1\(31 downto 0),
      new_velocity_available_0(0) => new_velocity_available_0(0),
      ps_ready_0 => ps_ready_0,
      sys_clk(0) => sys_clk(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_pid_reexpanded is
  port (
    output_velocity_0 : out STD_LOGIC_VECTOR ( 31 downto 0 );
    angle_out_0 : out STD_LOGIC_VECTOR ( 31 downto 0 );
    new_velocity_available_0 : out STD_LOGIC_VECTOR ( 0 to 0 );
    new_target_angle_available_0 : in STD_LOGIC_VECTOR ( 0 to 0 );
    angle_0 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    sys_clk : in STD_LOGIC_VECTOR ( 0 to 0 );
    target_angle_0 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    ki_in_0 : in STD_LOGIC_VECTOR ( 7 downto 0 );
    kd_in_0 : in STD_LOGIC_VECTOR ( 7 downto 0 );
    kp_in_0 : in STD_LOGIC_VECTOR ( 7 downto 0 );
    ps_ready_0 : in STD_LOGIC
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_pid_reexpanded;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_pid_reexpanded is
  signal error0 : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal initial_math_0_n_0 : STD_LOGIC;
  signal initial_math_0_n_1 : STD_LOGIC;
  signal initial_math_0_n_10 : STD_LOGIC;
  signal initial_math_0_n_11 : STD_LOGIC;
  signal initial_math_0_n_12 : STD_LOGIC;
  signal initial_math_0_n_13 : STD_LOGIC;
  signal initial_math_0_n_14 : STD_LOGIC;
  signal initial_math_0_n_15 : STD_LOGIC;
  signal initial_math_0_n_16 : STD_LOGIC;
  signal initial_math_0_n_17 : STD_LOGIC;
  signal initial_math_0_n_18 : STD_LOGIC;
  signal initial_math_0_n_19 : STD_LOGIC;
  signal initial_math_0_n_2 : STD_LOGIC;
  signal initial_math_0_n_20 : STD_LOGIC;
  signal initial_math_0_n_21 : STD_LOGIC;
  signal initial_math_0_n_22 : STD_LOGIC;
  signal initial_math_0_n_23 : STD_LOGIC;
  signal initial_math_0_n_24 : STD_LOGIC;
  signal initial_math_0_n_25 : STD_LOGIC;
  signal initial_math_0_n_26 : STD_LOGIC;
  signal initial_math_0_n_27 : STD_LOGIC;
  signal initial_math_0_n_28 : STD_LOGIC;
  signal initial_math_0_n_29 : STD_LOGIC;
  signal initial_math_0_n_3 : STD_LOGIC;
  signal initial_math_0_n_30 : STD_LOGIC;
  signal initial_math_0_n_31 : STD_LOGIC;
  signal initial_math_0_n_4 : STD_LOGIC;
  signal initial_math_0_n_5 : STD_LOGIC;
  signal initial_math_0_n_59 : STD_LOGIC;
  signal initial_math_0_n_6 : STD_LOGIC;
  signal initial_math_0_n_60 : STD_LOGIC;
  signal initial_math_0_n_61 : STD_LOGIC;
  signal initial_math_0_n_62 : STD_LOGIC;
  signal initial_math_0_n_63 : STD_LOGIC;
  signal initial_math_0_n_64 : STD_LOGIC;
  signal initial_math_0_n_65 : STD_LOGIC;
  signal initial_math_0_n_66 : STD_LOGIC;
  signal initial_math_0_n_67 : STD_LOGIC;
  signal initial_math_0_n_68 : STD_LOGIC;
  signal initial_math_0_n_69 : STD_LOGIC;
  signal initial_math_0_n_7 : STD_LOGIC;
  signal initial_math_0_n_70 : STD_LOGIC;
  signal initial_math_0_n_71 : STD_LOGIC;
  signal initial_math_0_n_72 : STD_LOGIC;
  signal initial_math_0_n_73 : STD_LOGIC;
  signal initial_math_0_n_74 : STD_LOGIC;
  signal initial_math_0_n_75 : STD_LOGIC;
  signal initial_math_0_n_76 : STD_LOGIC;
  signal initial_math_0_n_77 : STD_LOGIC;
  signal initial_math_0_n_78 : STD_LOGIC;
  signal initial_math_0_n_79 : STD_LOGIC;
  signal initial_math_0_n_8 : STD_LOGIC;
  signal initial_math_0_n_80 : STD_LOGIC;
  signal initial_math_0_n_81 : STD_LOGIC;
  signal initial_math_0_n_82 : STD_LOGIC;
  signal initial_math_0_n_83 : STD_LOGIC;
  signal initial_math_0_n_84 : STD_LOGIC;
  signal initial_math_0_n_85 : STD_LOGIC;
  signal initial_math_0_n_86 : STD_LOGIC;
  signal initial_math_0_n_87 : STD_LOGIC;
  signal initial_math_0_n_88 : STD_LOGIC;
  signal initial_math_0_n_89 : STD_LOGIC;
  signal initial_math_0_n_9 : STD_LOGIC;
  signal initial_math_0_n_90 : STD_LOGIC;
  signal initial_math_0_n_91 : STD_LOGIC;
  signal \inst/d_term_interim_reg\ : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \inst/i_term_interim_reg\ : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \inst/p_term_interim_reg\ : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal integral : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal p_0_in : STD_LOGIC_VECTOR ( 31 downto 5 );
  signal prev_value_flip_flop_0_n_0 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_1 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_10 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_11 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_12 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_13 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_14 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_15 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_16 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_17 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_18 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_19 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_2 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_20 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_21 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_22 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_23 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_24 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_25 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_26 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_27 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_28 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_29 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_3 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_30 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_31 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_32 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_33 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_34 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_35 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_36 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_37 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_38 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_39 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_4 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_40 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_41 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_42 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_43 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_44 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_45 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_46 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_47 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_48 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_49 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_5 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_50 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_51 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_52 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_53 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_54 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_55 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_56 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_57 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_58 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_59 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_6 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_60 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_61 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_62 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_63 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_64 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_65 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_66 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_67 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_68 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_69 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_7 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_70 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_71 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_72 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_73 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_74 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_75 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_76 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_77 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_78 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_79 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_8 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_80 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_81 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_82 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_83 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_84 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_85 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_86 : STD_LOGIC;
  signal prev_value_flip_flop_0_n_9 : STD_LOGIC;
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of initial_math_0 : label is "initial_math,Vivado 2021.1";
  attribute X_CORE_INFO of prev_value_flip_flop_0 : label is "prev_value_flip_flop,Vivado 2021.1";
  attribute X_CORE_INFO of term_calculation_0 : label is "term_calculation,Vivado 2021.1";
  attribute X_CORE_INFO of velocity_calculation_0 : label is "velocity_calculation,Vivado 2021.1";
begin
initial_math_0: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_pid_reexpanded_initial_math_0_0
     port map (
      D(31) => initial_math_0_n_0,
      D(30) => initial_math_0_n_1,
      D(29) => initial_math_0_n_2,
      D(28) => initial_math_0_n_3,
      D(27) => initial_math_0_n_4,
      D(26) => initial_math_0_n_5,
      D(25) => initial_math_0_n_6,
      D(24) => initial_math_0_n_7,
      D(23) => initial_math_0_n_8,
      D(22) => initial_math_0_n_9,
      D(21) => initial_math_0_n_10,
      D(20) => initial_math_0_n_11,
      D(19) => initial_math_0_n_12,
      D(18) => initial_math_0_n_13,
      D(17) => initial_math_0_n_14,
      D(16) => initial_math_0_n_15,
      D(15) => initial_math_0_n_16,
      D(14) => initial_math_0_n_17,
      D(13) => initial_math_0_n_18,
      D(12) => initial_math_0_n_19,
      D(11) => initial_math_0_n_20,
      D(10) => initial_math_0_n_21,
      D(9) => initial_math_0_n_22,
      D(8) => initial_math_0_n_23,
      D(7) => initial_math_0_n_24,
      D(6) => initial_math_0_n_25,
      D(5) => initial_math_0_n_26,
      D(4) => initial_math_0_n_27,
      D(3) => initial_math_0_n_28,
      D(2) => initial_math_0_n_29,
      D(1) => initial_math_0_n_30,
      D(0) => initial_math_0_n_31,
      DI(3) => prev_value_flip_flop_0_n_11,
      DI(2) => prev_value_flip_flop_0_n_12,
      DI(1) => prev_value_flip_flop_0_n_13,
      DI(0) => prev_value_flip_flop_0_n_14,
      E(0) => initial_math_0_n_90,
      Q(30) => initial_math_0_n_59,
      Q(29) => initial_math_0_n_60,
      Q(28) => initial_math_0_n_61,
      Q(27) => initial_math_0_n_62,
      Q(26) => initial_math_0_n_63,
      Q(25) => initial_math_0_n_64,
      Q(24) => initial_math_0_n_65,
      Q(23) => initial_math_0_n_66,
      Q(22) => initial_math_0_n_67,
      Q(21) => initial_math_0_n_68,
      Q(20) => initial_math_0_n_69,
      Q(19) => initial_math_0_n_70,
      Q(18) => initial_math_0_n_71,
      Q(17) => initial_math_0_n_72,
      Q(16) => initial_math_0_n_73,
      Q(15) => initial_math_0_n_74,
      Q(14) => initial_math_0_n_75,
      Q(13) => initial_math_0_n_76,
      Q(12) => initial_math_0_n_77,
      Q(11) => initial_math_0_n_78,
      Q(10) => initial_math_0_n_79,
      Q(9) => initial_math_0_n_80,
      Q(8) => initial_math_0_n_81,
      Q(7) => initial_math_0_n_82,
      Q(6) => initial_math_0_n_83,
      Q(5) => initial_math_0_n_84,
      Q(4) => initial_math_0_n_85,
      Q(3) => initial_math_0_n_86,
      Q(2) => initial_math_0_n_87,
      Q(1) => initial_math_0_n_88,
      Q(0) => initial_math_0_n_89,
      S(3) => prev_value_flip_flop_0_n_7,
      S(2) => prev_value_flip_flop_0_n_8,
      S(1) => prev_value_flip_flop_0_n_9,
      S(0) => prev_value_flip_flop_0_n_10,
      SR(0) => initial_math_0_n_91,
      angle_0(31 downto 0) => angle_0(31 downto 0),
      angle_out_0(31 downto 0) => angle_out_0(31 downto 0),
      d_term_interim_reg(26) => prev_value_flip_flop_0_n_60,
      d_term_interim_reg(25) => prev_value_flip_flop_0_n_61,
      d_term_interim_reg(24) => prev_value_flip_flop_0_n_62,
      d_term_interim_reg(23) => prev_value_flip_flop_0_n_63,
      d_term_interim_reg(22) => prev_value_flip_flop_0_n_64,
      d_term_interim_reg(21) => prev_value_flip_flop_0_n_65,
      d_term_interim_reg(20) => prev_value_flip_flop_0_n_66,
      d_term_interim_reg(19) => prev_value_flip_flop_0_n_67,
      d_term_interim_reg(18) => prev_value_flip_flop_0_n_68,
      d_term_interim_reg(17) => prev_value_flip_flop_0_n_69,
      d_term_interim_reg(16) => prev_value_flip_flop_0_n_70,
      d_term_interim_reg(15) => prev_value_flip_flop_0_n_71,
      d_term_interim_reg(14) => prev_value_flip_flop_0_n_72,
      d_term_interim_reg(13) => prev_value_flip_flop_0_n_73,
      d_term_interim_reg(12) => prev_value_flip_flop_0_n_74,
      d_term_interim_reg(11) => prev_value_flip_flop_0_n_75,
      d_term_interim_reg(10) => prev_value_flip_flop_0_n_76,
      d_term_interim_reg(9) => prev_value_flip_flop_0_n_77,
      d_term_interim_reg(8) => prev_value_flip_flop_0_n_78,
      d_term_interim_reg(7) => prev_value_flip_flop_0_n_79,
      d_term_interim_reg(6) => prev_value_flip_flop_0_n_80,
      d_term_interim_reg(5) => prev_value_flip_flop_0_n_81,
      d_term_interim_reg(4) => prev_value_flip_flop_0_n_82,
      d_term_interim_reg(3) => prev_value_flip_flop_0_n_83,
      d_term_interim_reg(2) => prev_value_flip_flop_0_n_84,
      d_term_interim_reg(1) => prev_value_flip_flop_0_n_85,
      d_term_interim_reg(0) => prev_value_flip_flop_0_n_86,
      \integral_reg[11]\(3) => prev_value_flip_flop_0_n_27,
      \integral_reg[11]\(2) => prev_value_flip_flop_0_n_28,
      \integral_reg[11]\(1) => prev_value_flip_flop_0_n_29,
      \integral_reg[11]\(0) => prev_value_flip_flop_0_n_30,
      \integral_reg[11]_0\(3) => prev_value_flip_flop_0_n_23,
      \integral_reg[11]_0\(2) => prev_value_flip_flop_0_n_24,
      \integral_reg[11]_0\(1) => prev_value_flip_flop_0_n_25,
      \integral_reg[11]_0\(0) => prev_value_flip_flop_0_n_26,
      \integral_reg[15]\(3) => prev_value_flip_flop_0_n_35,
      \integral_reg[15]\(2) => prev_value_flip_flop_0_n_36,
      \integral_reg[15]\(1) => prev_value_flip_flop_0_n_37,
      \integral_reg[15]\(0) => prev_value_flip_flop_0_n_38,
      \integral_reg[15]_0\(3) => prev_value_flip_flop_0_n_31,
      \integral_reg[15]_0\(2) => prev_value_flip_flop_0_n_32,
      \integral_reg[15]_0\(1) => prev_value_flip_flop_0_n_33,
      \integral_reg[15]_0\(0) => prev_value_flip_flop_0_n_34,
      \integral_reg[19]\(3) => prev_value_flip_flop_0_n_43,
      \integral_reg[19]\(2) => prev_value_flip_flop_0_n_44,
      \integral_reg[19]\(1) => prev_value_flip_flop_0_n_45,
      \integral_reg[19]\(0) => prev_value_flip_flop_0_n_46,
      \integral_reg[19]_0\(3) => prev_value_flip_flop_0_n_39,
      \integral_reg[19]_0\(2) => prev_value_flip_flop_0_n_40,
      \integral_reg[19]_0\(1) => prev_value_flip_flop_0_n_41,
      \integral_reg[19]_0\(0) => prev_value_flip_flop_0_n_42,
      \integral_reg[23]\(3) => prev_value_flip_flop_0_n_51,
      \integral_reg[23]\(2) => prev_value_flip_flop_0_n_52,
      \integral_reg[23]\(1) => prev_value_flip_flop_0_n_53,
      \integral_reg[23]\(0) => prev_value_flip_flop_0_n_54,
      \integral_reg[23]_0\(3) => prev_value_flip_flop_0_n_47,
      \integral_reg[23]_0\(2) => prev_value_flip_flop_0_n_48,
      \integral_reg[23]_0\(1) => prev_value_flip_flop_0_n_49,
      \integral_reg[23]_0\(0) => prev_value_flip_flop_0_n_50,
      \integral_reg[27]\(1) => prev_value_flip_flop_0_n_57,
      \integral_reg[27]\(0) => prev_value_flip_flop_0_n_58,
      \integral_reg[27]_0\(1) => prev_value_flip_flop_0_n_55,
      \integral_reg[27]_0\(0) => prev_value_flip_flop_0_n_56,
      \integral_reg[27]_1\ => prev_value_flip_flop_0_n_59,
      \integral_reg[31]\(31 downto 0) => integral(31 downto 0),
      \integral_reg[31]_0\(2) => prev_value_flip_flop_0_n_4,
      \integral_reg[31]_0\(1) => prev_value_flip_flop_0_n_5,
      \integral_reg[31]_0\(0) => prev_value_flip_flop_0_n_6,
      \integral_reg[31]_1\(3) => prev_value_flip_flop_0_n_0,
      \integral_reg[31]_1\(2) => prev_value_flip_flop_0_n_1,
      \integral_reg[31]_1\(1) => prev_value_flip_flop_0_n_2,
      \integral_reg[31]_1\(0) => prev_value_flip_flop_0_n_3,
      \integral_reg[7]\(3) => prev_value_flip_flop_0_n_19,
      \integral_reg[7]\(2) => prev_value_flip_flop_0_n_20,
      \integral_reg[7]\(1) => prev_value_flip_flop_0_n_21,
      \integral_reg[7]\(0) => prev_value_flip_flop_0_n_22,
      \integral_reg[7]_0\(3) => prev_value_flip_flop_0_n_15,
      \integral_reg[7]_0\(2) => prev_value_flip_flop_0_n_16,
      \integral_reg[7]_0\(1) => prev_value_flip_flop_0_n_17,
      \integral_reg[7]_0\(0) => prev_value_flip_flop_0_n_18,
      new_target_angle_available_0(0) => new_target_angle_available_0(0),
      p_0_in(26 downto 0) => p_0_in(31 downto 5),
      \saved_target_angle_reg[30]\(31 downto 0) => error0(31 downto 0),
      sys_clk(0) => sys_clk(0),
      target_angle_0(31 downto 0) => target_angle_0(31 downto 0)
    );
prev_value_flip_flop_0: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_pid_reexpanded_prev_value_flip_flop_0_0
     port map (
      DI(3) => prev_value_flip_flop_0_n_11,
      DI(2) => prev_value_flip_flop_0_n_12,
      DI(1) => prev_value_flip_flop_0_n_13,
      DI(0) => prev_value_flip_flop_0_n_14,
      Q(30) => initial_math_0_n_59,
      Q(29) => initial_math_0_n_60,
      Q(28) => initial_math_0_n_61,
      Q(27) => initial_math_0_n_62,
      Q(26) => initial_math_0_n_63,
      Q(25) => initial_math_0_n_64,
      Q(24) => initial_math_0_n_65,
      Q(23) => initial_math_0_n_66,
      Q(22) => initial_math_0_n_67,
      Q(21) => initial_math_0_n_68,
      Q(20) => initial_math_0_n_69,
      Q(19) => initial_math_0_n_70,
      Q(18) => initial_math_0_n_71,
      Q(17) => initial_math_0_n_72,
      Q(16) => initial_math_0_n_73,
      Q(15) => initial_math_0_n_74,
      Q(14) => initial_math_0_n_75,
      Q(13) => initial_math_0_n_76,
      Q(12) => initial_math_0_n_77,
      Q(11) => initial_math_0_n_78,
      Q(10) => initial_math_0_n_79,
      Q(9) => initial_math_0_n_80,
      Q(8) => initial_math_0_n_81,
      Q(7) => initial_math_0_n_82,
      Q(6) => initial_math_0_n_83,
      Q(5) => initial_math_0_n_84,
      Q(4) => initial_math_0_n_85,
      Q(3) => initial_math_0_n_86,
      Q(2) => initial_math_0_n_87,
      Q(1) => initial_math_0_n_88,
      Q(0) => initial_math_0_n_89,
      S(3) => prev_value_flip_flop_0_n_7,
      S(2) => prev_value_flip_flop_0_n_8,
      S(1) => prev_value_flip_flop_0_n_9,
      S(0) => prev_value_flip_flop_0_n_10,
      \error_reg[26]\(26) => prev_value_flip_flop_0_n_60,
      \error_reg[26]\(25) => prev_value_flip_flop_0_n_61,
      \error_reg[26]\(24) => prev_value_flip_flop_0_n_62,
      \error_reg[26]\(23) => prev_value_flip_flop_0_n_63,
      \error_reg[26]\(22) => prev_value_flip_flop_0_n_64,
      \error_reg[26]\(21) => prev_value_flip_flop_0_n_65,
      \error_reg[26]\(20) => prev_value_flip_flop_0_n_66,
      \error_reg[26]\(19) => prev_value_flip_flop_0_n_67,
      \error_reg[26]\(18) => prev_value_flip_flop_0_n_68,
      \error_reg[26]\(17) => prev_value_flip_flop_0_n_69,
      \error_reg[26]\(16) => prev_value_flip_flop_0_n_70,
      \error_reg[26]\(15) => prev_value_flip_flop_0_n_71,
      \error_reg[26]\(14) => prev_value_flip_flop_0_n_72,
      \error_reg[26]\(13) => prev_value_flip_flop_0_n_73,
      \error_reg[26]\(12) => prev_value_flip_flop_0_n_74,
      \error_reg[26]\(11) => prev_value_flip_flop_0_n_75,
      \error_reg[26]\(10) => prev_value_flip_flop_0_n_76,
      \error_reg[26]\(9) => prev_value_flip_flop_0_n_77,
      \error_reg[26]\(8) => prev_value_flip_flop_0_n_78,
      \error_reg[26]\(7) => prev_value_flip_flop_0_n_79,
      \error_reg[26]\(6) => prev_value_flip_flop_0_n_80,
      \error_reg[26]\(5) => prev_value_flip_flop_0_n_81,
      \error_reg[26]\(4) => prev_value_flip_flop_0_n_82,
      \error_reg[26]\(3) => prev_value_flip_flop_0_n_83,
      \error_reg[26]\(2) => prev_value_flip_flop_0_n_84,
      \error_reg[26]\(1) => prev_value_flip_flop_0_n_85,
      \error_reg[26]\(0) => prev_value_flip_flop_0_n_86,
      \integral_reg[11]\(3) => prev_value_flip_flop_0_n_23,
      \integral_reg[11]\(2) => prev_value_flip_flop_0_n_24,
      \integral_reg[11]\(1) => prev_value_flip_flop_0_n_25,
      \integral_reg[11]\(0) => prev_value_flip_flop_0_n_26,
      \integral_reg[11]_0\(3) => prev_value_flip_flop_0_n_27,
      \integral_reg[11]_0\(2) => prev_value_flip_flop_0_n_28,
      \integral_reg[11]_0\(1) => prev_value_flip_flop_0_n_29,
      \integral_reg[11]_0\(0) => prev_value_flip_flop_0_n_30,
      \integral_reg[15]\(3) => prev_value_flip_flop_0_n_31,
      \integral_reg[15]\(2) => prev_value_flip_flop_0_n_32,
      \integral_reg[15]\(1) => prev_value_flip_flop_0_n_33,
      \integral_reg[15]\(0) => prev_value_flip_flop_0_n_34,
      \integral_reg[15]_0\(3) => prev_value_flip_flop_0_n_35,
      \integral_reg[15]_0\(2) => prev_value_flip_flop_0_n_36,
      \integral_reg[15]_0\(1) => prev_value_flip_flop_0_n_37,
      \integral_reg[15]_0\(0) => prev_value_flip_flop_0_n_38,
      \integral_reg[19]\(3) => prev_value_flip_flop_0_n_39,
      \integral_reg[19]\(2) => prev_value_flip_flop_0_n_40,
      \integral_reg[19]\(1) => prev_value_flip_flop_0_n_41,
      \integral_reg[19]\(0) => prev_value_flip_flop_0_n_42,
      \integral_reg[19]_0\(3) => prev_value_flip_flop_0_n_43,
      \integral_reg[19]_0\(2) => prev_value_flip_flop_0_n_44,
      \integral_reg[19]_0\(1) => prev_value_flip_flop_0_n_45,
      \integral_reg[19]_0\(0) => prev_value_flip_flop_0_n_46,
      \integral_reg[23]\(3) => prev_value_flip_flop_0_n_47,
      \integral_reg[23]\(2) => prev_value_flip_flop_0_n_48,
      \integral_reg[23]\(1) => prev_value_flip_flop_0_n_49,
      \integral_reg[23]\(0) => prev_value_flip_flop_0_n_50,
      \integral_reg[23]_0\(3) => prev_value_flip_flop_0_n_51,
      \integral_reg[23]_0\(2) => prev_value_flip_flop_0_n_52,
      \integral_reg[23]_0\(1) => prev_value_flip_flop_0_n_53,
      \integral_reg[23]_0\(0) => prev_value_flip_flop_0_n_54,
      \integral_reg[25]\(1) => prev_value_flip_flop_0_n_55,
      \integral_reg[25]\(0) => prev_value_flip_flop_0_n_56,
      \integral_reg[25]_0\(1) => prev_value_flip_flop_0_n_57,
      \integral_reg[25]_0\(0) => prev_value_flip_flop_0_n_58,
      \integral_reg[26]\ => prev_value_flip_flop_0_n_59,
      \integral_reg[29]\(2) => prev_value_flip_flop_0_n_4,
      \integral_reg[29]\(1) => prev_value_flip_flop_0_n_5,
      \integral_reg[29]\(0) => prev_value_flip_flop_0_n_6,
      \integral_reg[30]\(3) => prev_value_flip_flop_0_n_0,
      \integral_reg[30]\(2) => prev_value_flip_flop_0_n_1,
      \integral_reg[30]\(1) => prev_value_flip_flop_0_n_2,
      \integral_reg[30]\(0) => prev_value_flip_flop_0_n_3,
      \integral_reg[31]\(31 downto 0) => integral(31 downto 0),
      \integral_reg[7]\(3) => prev_value_flip_flop_0_n_15,
      \integral_reg[7]\(2) => prev_value_flip_flop_0_n_16,
      \integral_reg[7]\(1) => prev_value_flip_flop_0_n_17,
      \integral_reg[7]\(0) => prev_value_flip_flop_0_n_18,
      \integral_reg[7]_0\(3) => prev_value_flip_flop_0_n_19,
      \integral_reg[7]_0\(2) => prev_value_flip_flop_0_n_20,
      \integral_reg[7]_0\(1) => prev_value_flip_flop_0_n_21,
      \integral_reg[7]_0\(0) => prev_value_flip_flop_0_n_22,
      new_target_angle_available_0(0) => new_target_angle_available_0(0),
      sys_clk(0) => sys_clk(0)
    );
term_calculation_0: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_pid_reexpanded_term_calculation_0_0
     port map (
      D(31) => initial_math_0_n_0,
      D(30) => initial_math_0_n_1,
      D(29) => initial_math_0_n_2,
      D(28) => initial_math_0_n_3,
      D(27) => initial_math_0_n_4,
      D(26) => initial_math_0_n_5,
      D(25) => initial_math_0_n_6,
      D(24) => initial_math_0_n_7,
      D(23) => initial_math_0_n_8,
      D(22) => initial_math_0_n_9,
      D(21) => initial_math_0_n_10,
      D(20) => initial_math_0_n_11,
      D(19) => initial_math_0_n_12,
      D(18) => initial_math_0_n_13,
      D(17) => initial_math_0_n_14,
      D(16) => initial_math_0_n_15,
      D(15) => initial_math_0_n_16,
      D(14) => initial_math_0_n_17,
      D(13) => initial_math_0_n_18,
      D(12) => initial_math_0_n_19,
      D(11) => initial_math_0_n_20,
      D(10) => initial_math_0_n_21,
      D(9) => initial_math_0_n_22,
      D(8) => initial_math_0_n_23,
      D(7) => initial_math_0_n_24,
      D(6) => initial_math_0_n_25,
      D(5) => initial_math_0_n_26,
      D(4) => initial_math_0_n_27,
      D(3) => initial_math_0_n_28,
      D(2) => initial_math_0_n_29,
      D(1) => initial_math_0_n_30,
      D(0) => initial_math_0_n_31,
      E(0) => initial_math_0_n_90,
      SR(0) => initial_math_0_n_91,
      d_term_interim_reg(31 downto 0) => \inst/d_term_interim_reg\(31 downto 0),
      i_term_interim_reg(31 downto 0) => \inst/i_term_interim_reg\(31 downto 0),
      kd_in_0(7 downto 0) => kd_in_0(7 downto 0),
      ki_in_0(7 downto 0) => ki_in_0(7 downto 0),
      kp_in_0(7 downto 0) => kp_in_0(7 downto 0),
      p_0_in(26 downto 0) => p_0_in(31 downto 5),
      p_term_interim_reg(31 downto 0) => \inst/p_term_interim_reg\(31 downto 0),
      p_term_interim_reg_0(31 downto 0) => error0(31 downto 0),
      sys_clk(0) => sys_clk(0)
    );
velocity_calculation_0: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_pid_reexpanded_velocity_calculation_0_0
     port map (
      Q(31 downto 0) => output_velocity_0(31 downto 0),
      \interim_reg[31]\(31 downto 0) => \inst/d_term_interim_reg\(31 downto 0),
      \interim_reg[31]_0\(31 downto 0) => \inst/i_term_interim_reg\(31 downto 0),
      \interim_reg[31]_1\(31 downto 0) => \inst/p_term_interim_reg\(31 downto 0),
      new_velocity_available_0(0) => new_velocity_available_0(0),
      ps_ready_0 => ps_ready_0,
      sys_clk(0) => sys_clk(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_pid_reexpanded_wrapper is
  port (
    output_velocity_0 : out STD_LOGIC_VECTOR ( 31 downto 0 );
    angle_out_0 : out STD_LOGIC_VECTOR ( 31 downto 0 );
    new_velocity_available_0 : out STD_LOGIC_VECTOR ( 0 to 0 );
    new_target_angle_available_0 : in STD_LOGIC_VECTOR ( 0 to 0 );
    angle_0 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    sys_clk : in STD_LOGIC_VECTOR ( 0 to 0 );
    target_angle_0 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    ki_in_0 : in STD_LOGIC_VECTOR ( 7 downto 0 );
    kd_in_0 : in STD_LOGIC_VECTOR ( 7 downto 0 );
    kp_in_0 : in STD_LOGIC_VECTOR ( 7 downto 0 );
    ps_ready_0 : in STD_LOGIC
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_pid_reexpanded_wrapper;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_pid_reexpanded_wrapper is
begin
pid_reexpanded_i: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_pid_reexpanded
     port map (
      angle_0(31 downto 0) => angle_0(31 downto 0),
      angle_out_0(31 downto 0) => angle_out_0(31 downto 0),
      kd_in_0(7 downto 0) => kd_in_0(7 downto 0),
      ki_in_0(7 downto 0) => ki_in_0(7 downto 0),
      kp_in_0(7 downto 0) => kp_in_0(7 downto 0),
      new_target_angle_available_0(0) => new_target_angle_available_0(0),
      new_velocity_available_0(0) => new_velocity_available_0(0),
      output_velocity_0(31 downto 0) => output_velocity_0(31 downto 0),
      ps_ready_0 => ps_ready_0,
      sys_clk(0) => sys_clk(0),
      target_angle_0(31 downto 0) => target_angle_0(31 downto 0)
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
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of sys_clk : signal is "xilinx.com:signal:clock:1.0 sys_clk CLK";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of sys_clk : signal is "XIL_INTERFACENAME sys_clk, FREQ_HZ 50000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, INSERT_VIP 0";
begin
inst: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_pid_reexpanded_wrapper
     port map (
      angle_0(31 downto 0) => angle_0(31 downto 0),
      angle_out_0(31 downto 0) => angle_out_0(31 downto 0),
      kd_in_0(7 downto 0) => kd_in_0(11 downto 4),
      ki_in_0(7 downto 0) => ki_in_0(11 downto 4),
      kp_in_0(7 downto 0) => kp_in_0(11 downto 4),
      new_target_angle_available_0(0) => new_target_angle_available_0(0),
      new_velocity_available_0(0) => new_velocity_available_0(0),
      output_velocity_0(31 downto 0) => output_velocity_0(31 downto 0),
      ps_ready_0 => ps_ready_0,
      sys_clk(0) => sys_clk(0),
      target_angle_0(31 downto 0) => target_angle_0(31 downto 0)
    );
end STRUCTURE;
