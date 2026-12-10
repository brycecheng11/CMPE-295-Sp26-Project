// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.1 (lin64) Build 3247384 Thu Jun 10 19:36:07 MDT 2021
// Date        : Tue Nov 10 11:39:17 2026
// Host        : kenny-ThinkPad-T480s running 64-bit Linux Mint 22.1
// Command     : write_verilog -force -mode funcsim
//               /home/kenny/Downloads/can_communication/can_communication.gen/sources_1/bd/design_1/ip/design_1_pid_expand_time_wrap_0_0/design_1_pid_expand_time_wrap_0_0_sim_netlist.v
// Design      : design_1_pid_expand_time_wrap_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "design_1_pid_expand_time_wrap_0_0,pid_expand_time_wrapper,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "package_project" *) 
(* X_CORE_INFO = "pid_expand_time_wrapper,Vivado 2021.1" *) 
(* NotValidForBitStream *)
module design_1_pid_expand_time_wrap_0_0
   (angle_0,
    d_term_0,
    i_term_0,
    kd_in_0,
    ki_in_0,
    kp_in_0,
    new_target_angle_available_0,
    new_velocity_available_0,
    output_velocity_0,
    p_term_0,
    ps_ready_0,
    sys_clk,
    target_angle_0,
    timestamp_new_0);
  input [31:0]angle_0;
  output [31:0]d_term_0;
  output [31:0]i_term_0;
  input [11:0]kd_in_0;
  input [11:0]ki_in_0;
  input [11:0]kp_in_0;
  input new_target_angle_available_0;
  output new_velocity_available_0;
  output [31:0]output_velocity_0;
  output [31:0]p_term_0;
  input ps_ready_0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 sys_clk CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME sys_clk, FREQ_HZ 50000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, INSERT_VIP 0" *) input sys_clk;
  input [31:0]target_angle_0;
  input [31:0]timestamp_new_0;

  wire \<const0> ;
  wire [31:0]angle_0;
  wire [31:0]d_term_0;
  wire [31:0]i_term_0;
  wire [11:0]kd_in_0;
  wire [11:0]ki_in_0;
  wire [11:0]kp_in_0;
  wire new_target_angle_available_0;
  wire new_velocity_available_0;
  wire [31:0]output_velocity_0;
  wire [31:7]\^p_term_0 ;
  wire ps_ready_0;
  wire sys_clk;
  wire [31:0]target_angle_0;
  wire [31:0]timestamp_new_0;

  assign p_term_0[31:7] = \^p_term_0 [31:7];
  assign p_term_0[6] = \<const0> ;
  assign p_term_0[5] = \<const0> ;
  assign p_term_0[4] = \<const0> ;
  assign p_term_0[3] = \<const0> ;
  assign p_term_0[2] = \<const0> ;
  assign p_term_0[1] = \<const0> ;
  assign p_term_0[0] = \<const0> ;
  GND GND
       (.G(\<const0> ));
  design_1_pid_expand_time_wrap_0_0_pid_expand_time_wrapper inst
       (.Q(d_term_0[16:0]),
        .angle_0(angle_0),
        .d_term_0(d_term_0[31:17]),
        .i_term_0(i_term_0[31:17]),
        .\i_term_interim_reg[16] (i_term_0[16:0]),
        .kd_in_0(kd_in_0[11:4]),
        .ki_in_0(ki_in_0[11:4]),
        .kp_in_0(kp_in_0[11:4]),
        .new_target_angle_available_0(new_target_angle_available_0),
        .new_velocity_available_0(new_velocity_available_0),
        .output_velocity_0(output_velocity_0),
        .p_term_0(\^p_term_0 ),
        .ps_ready_0(ps_ready_0),
        .sys_clk(sys_clk),
        .target_angle_0(target_angle_0),
        .timestamp_new_0(timestamp_new_0));
endmodule

(* ORIG_REF_NAME = "initial_math" *) 
module design_1_pid_expand_time_wrap_0_0_initial_math
   (E,
    ps_ready_reg_0,
    I2,
    P,
    O,
    integral1__1_0,
    integral1__1_1,
    integral1__1_2,
    D,
    CO,
    \timestamp_new_0[30] ,
    Q,
    integral1__1_i_22_0,
    integral1_i_38_0,
    integral1_i_33_0,
    integral1_i_29_0,
    integral1_i_25_0,
    integral1__1_i_34_0,
    integral1__1_i_30_0,
    dt0,
    derivative1_i_13_0,
    derivative1_i_13_1,
    derivative,
    ps_ready_reg_1,
    SR,
    \integral_reg[31]_0 ,
    \timestamp_saved_reg[31]_0 ,
    ps_ready_0,
    sys_clk,
    B,
    prev_value_flip_flop_0_integral_out,
    S,
    \integral_reg[7]_0 ,
    \integral_reg[11]_0 ,
    \integral_reg[15]_0 ,
    \integral_reg[19]_0 ,
    \integral_reg[23]_0 ,
    \integral_reg[27]_0 ,
    \integral_reg[31]_1 ,
    DI,
    derivative1__15_0,
    dt1_carry__0_0,
    dt1_carry__0_1,
    dt1_carry__1_0,
    dt1_carry__1_1,
    dt1_carry__2_0,
    dt1_carry__2_1,
    integral1__0_0,
    integral1__0_1,
    timestamp_new_0,
    integral1__0_2,
    integral1__0_3,
    integral1__0_4,
    integral1__0_5,
    integral1__1_3,
    integral1__1_4,
    integral1__1_5,
    integral1__1_6,
    new_target_angle_available_0,
    angle_0,
    error,
    derivative1_i_3__5_0,
    d_term0,
    d_term0_0,
    d_term0_1,
    d_term0_2,
    d_term0_3,
    d_term0_4,
    derivative1__15_1,
    derivative1__15_2,
    derivative1__15_3,
    derivative1__16_0,
    target_angle_0);
  output [0:0]E;
  output [0:0]ps_ready_reg_0;
  output [31:0]I2;
  output [15:0]P;
  output [3:0]O;
  output [3:0]integral1__1_0;
  output [3:0]integral1__1_1;
  output [3:0]integral1__1_2;
  output [31:0]D;
  output [0:0]CO;
  output [3:0]\timestamp_new_0[30] ;
  output [24:0]Q;
  output [2:0]integral1__1_i_22_0;
  output [3:0]integral1_i_38_0;
  output [3:0]integral1_i_33_0;
  output [3:0]integral1_i_29_0;
  output [3:0]integral1_i_25_0;
  output [3:0]integral1__1_i_34_0;
  output [3:0]integral1__1_i_30_0;
  output [3:0]dt0;
  output [0:0]derivative1_i_13_0;
  output [0:0]derivative1_i_13_1;
  output [31:0]derivative;
  output ps_ready_reg_1;
  output [0:0]SR;
  output [31:0]\integral_reg[31]_0 ;
  output [31:0]\timestamp_saved_reg[31]_0 ;
  input ps_ready_0;
  input sys_clk;
  input [3:0]B;
  input [30:0]prev_value_flip_flop_0_integral_out;
  input [3:0]S;
  input [3:0]\integral_reg[7]_0 ;
  input [3:0]\integral_reg[11]_0 ;
  input [3:0]\integral_reg[15]_0 ;
  input [3:0]\integral_reg[19]_0 ;
  input [3:0]\integral_reg[23]_0 ;
  input [3:0]\integral_reg[27]_0 ;
  input [3:0]\integral_reg[31]_1 ;
  input [3:0]DI;
  input [3:0]derivative1__15_0;
  input [3:0]dt1_carry__0_0;
  input [3:0]dt1_carry__0_1;
  input [3:0]dt1_carry__1_0;
  input [3:0]dt1_carry__1_1;
  input [3:0]dt1_carry__2_0;
  input [3:0]dt1_carry__2_1;
  input [3:0]integral1__0_0;
  input [3:0]integral1__0_1;
  input [31:0]timestamp_new_0;
  input [3:0]integral1__0_2;
  input [3:0]integral1__0_3;
  input [3:0]integral1__0_4;
  input [3:0]integral1__0_5;
  input [3:0]integral1__1_3;
  input [3:0]integral1__1_4;
  input [3:0]integral1__1_5;
  input [3:0]integral1__1_6;
  input new_target_angle_available_0;
  input [31:0]angle_0;
  input [31:0]error;
  input [0:0]derivative1_i_3__5_0;
  input d_term0;
  input d_term0_0;
  input d_term0_1;
  input d_term0_2;
  input d_term0_3;
  input d_term0_4;
  input derivative1__15_1;
  input derivative1__15_2;
  input derivative1__15_3;
  input [0:0]derivative1__16_0;
  input [31:0]target_angle_0;

  wire [3:0]B;
  wire [0:0]CO;
  wire [31:0]D;
  wire [3:0]DI;
  wire [0:0]E;
  wire [31:0]I2;
  wire [3:0]O;
  wire [15:0]P;
  wire [24:0]Q;
  wire [3:0]S;
  wire [0:0]SR;
  wire [31:0]angle_0;
  wire clock_count_i_1_n_0;
  wire clock_count_reg_n_0;
  wire d_term0;
  wire d_term0_0;
  wire d_term0_1;
  wire d_term0_2;
  wire d_term0_3;
  wire d_term0_4;
  wire d_term0_i_10_n_0;
  wire d_term0_i_11_n_0;
  wire d_term0_i_12_n_0;
  wire d_term0_i_13_n_0;
  wire d_term0_i_14_n_0;
  wire d_term0_i_15_n_0;
  wire d_term0_i_16_n_0;
  wire d_term0_i_18_n_0;
  wire d_term0_i_19_n_0;
  wire d_term0_i_1_n_0;
  wire d_term0_i_1_n_1;
  wire d_term0_i_1_n_2;
  wire d_term0_i_1_n_3;
  wire d_term0_i_20_n_0;
  wire d_term0_i_21_n_0;
  wire d_term0_i_2_n_0;
  wire d_term0_i_2_n_1;
  wire d_term0_i_2_n_2;
  wire d_term0_i_2_n_3;
  wire d_term0_i_3_n_0;
  wire d_term0_i_3_n_1;
  wire d_term0_i_3_n_2;
  wire d_term0_i_3_n_3;
  wire d_term0_i_4_n_0;
  wire d_term0_i_4_n_1;
  wire d_term0_i_4_n_2;
  wire d_term0_i_4_n_3;
  wire d_term0_i_5_n_0;
  wire d_term0_i_6_n_0;
  wire d_term0_i_7_n_0;
  wire d_term0_i_8_n_0;
  wire d_term0_i_9_n_0;
  wire d_term_interim_reg_i_10_n_0;
  wire d_term_interim_reg_i_11_n_0;
  wire d_term_interim_reg_i_12_n_0;
  wire d_term_interim_reg_i_13_n_0;
  wire d_term_interim_reg_i_14_n_0;
  wire d_term_interim_reg_i_15_n_0;
  wire d_term_interim_reg_i_16_n_0;
  wire d_term_interim_reg_i_17_n_0;
  wire d_term_interim_reg_i_18_n_0;
  wire d_term_interim_reg_i_19_n_0;
  wire d_term_interim_reg_i_20_n_0;
  wire d_term_interim_reg_i_21_n_0;
  wire d_term_interim_reg_i_22_n_0;
  wire d_term_interim_reg_i_23_n_0;
  wire d_term_interim_reg_i_24_n_0;
  wire d_term_interim_reg_i_25_n_0;
  wire d_term_interim_reg_i_26_n_0;
  wire d_term_interim_reg_i_27_n_0;
  wire d_term_interim_reg_i_28_n_0;
  wire d_term_interim_reg_i_30_n_0;
  wire d_term_interim_reg_i_35_n_0;
  wire d_term_interim_reg_i_3_n_1;
  wire d_term_interim_reg_i_3_n_2;
  wire d_term_interim_reg_i_3_n_3;
  wire d_term_interim_reg_i_4_n_0;
  wire d_term_interim_reg_i_4_n_1;
  wire d_term_interim_reg_i_4_n_2;
  wire d_term_interim_reg_i_4_n_3;
  wire d_term_interim_reg_i_5_n_0;
  wire d_term_interim_reg_i_5_n_1;
  wire d_term_interim_reg_i_5_n_2;
  wire d_term_interim_reg_i_5_n_3;
  wire d_term_interim_reg_i_6_n_0;
  wire d_term_interim_reg_i_6_n_1;
  wire d_term_interim_reg_i_6_n_2;
  wire d_term_interim_reg_i_6_n_3;
  wire d_term_interim_reg_i_7_n_0;
  wire d_term_interim_reg_i_8_n_0;
  wire d_term_interim_reg_i_9_n_0;
  wire [31:0]derivative;
  wire derivative1__0_n_0;
  wire derivative1__0_n_1;
  wire derivative1__0_n_2;
  wire derivative1__0_n_3;
  wire derivative1__0_n_4;
  wire derivative1__0_n_5;
  wire derivative1__0_n_6;
  wire derivative1__0_n_7;
  wire derivative1__100_n_0;
  wire derivative1__100_n_1;
  wire derivative1__100_n_2;
  wire derivative1__100_n_3;
  wire derivative1__100_n_4;
  wire derivative1__100_n_5;
  wire derivative1__100_n_6;
  wire derivative1__100_n_7;
  wire derivative1__101_n_0;
  wire derivative1__101_n_1;
  wire derivative1__101_n_2;
  wire derivative1__101_n_3;
  wire derivative1__101_n_4;
  wire derivative1__101_n_5;
  wire derivative1__101_n_6;
  wire derivative1__101_n_7;
  wire derivative1__102_n_0;
  wire derivative1__102_n_1;
  wire derivative1__102_n_2;
  wire derivative1__102_n_3;
  wire derivative1__102_n_4;
  wire derivative1__102_n_5;
  wire derivative1__102_n_6;
  wire derivative1__102_n_7;
  wire derivative1__103_n_0;
  wire derivative1__103_n_1;
  wire derivative1__103_n_2;
  wire derivative1__103_n_3;
  wire derivative1__103_n_4;
  wire derivative1__103_n_5;
  wire derivative1__103_n_6;
  wire derivative1__103_n_7;
  wire derivative1__104_n_0;
  wire derivative1__104_n_1;
  wire derivative1__104_n_2;
  wire derivative1__104_n_3;
  wire derivative1__104_n_4;
  wire derivative1__104_n_5;
  wire derivative1__104_n_6;
  wire derivative1__104_n_7;
  wire derivative1__105_n_0;
  wire derivative1__105_n_1;
  wire derivative1__105_n_2;
  wire derivative1__105_n_3;
  wire derivative1__105_n_4;
  wire derivative1__105_n_5;
  wire derivative1__105_n_6;
  wire derivative1__105_n_7;
  wire derivative1__106_n_3;
  wire derivative1__106_n_7;
  wire derivative1__107_n_0;
  wire derivative1__107_n_1;
  wire derivative1__107_n_2;
  wire derivative1__107_n_3;
  wire derivative1__107_n_4;
  wire derivative1__107_n_5;
  wire derivative1__107_n_6;
  wire derivative1__108_n_0;
  wire derivative1__108_n_1;
  wire derivative1__108_n_2;
  wire derivative1__108_n_3;
  wire derivative1__108_n_4;
  wire derivative1__108_n_5;
  wire derivative1__108_n_6;
  wire derivative1__108_n_7;
  wire derivative1__109_n_0;
  wire derivative1__109_n_1;
  wire derivative1__109_n_2;
  wire derivative1__109_n_3;
  wire derivative1__109_n_4;
  wire derivative1__109_n_5;
  wire derivative1__109_n_6;
  wire derivative1__109_n_7;
  wire derivative1__10_n_0;
  wire derivative1__10_n_1;
  wire derivative1__10_n_2;
  wire derivative1__10_n_3;
  wire derivative1__10_n_4;
  wire derivative1__10_n_5;
  wire derivative1__10_n_6;
  wire derivative1__10_n_7;
  wire derivative1__110_n_0;
  wire derivative1__110_n_1;
  wire derivative1__110_n_2;
  wire derivative1__110_n_3;
  wire derivative1__110_n_4;
  wire derivative1__110_n_5;
  wire derivative1__110_n_6;
  wire derivative1__110_n_7;
  wire derivative1__111_n_0;
  wire derivative1__111_n_1;
  wire derivative1__111_n_2;
  wire derivative1__111_n_3;
  wire derivative1__111_n_4;
  wire derivative1__111_n_5;
  wire derivative1__111_n_6;
  wire derivative1__111_n_7;
  wire derivative1__112_n_0;
  wire derivative1__112_n_1;
  wire derivative1__112_n_2;
  wire derivative1__112_n_3;
  wire derivative1__112_n_4;
  wire derivative1__112_n_5;
  wire derivative1__112_n_6;
  wire derivative1__112_n_7;
  wire derivative1__113_n_0;
  wire derivative1__113_n_1;
  wire derivative1__113_n_2;
  wire derivative1__113_n_3;
  wire derivative1__113_n_4;
  wire derivative1__113_n_5;
  wire derivative1__113_n_6;
  wire derivative1__113_n_7;
  wire derivative1__114_n_0;
  wire derivative1__114_n_1;
  wire derivative1__114_n_2;
  wire derivative1__114_n_3;
  wire derivative1__114_n_4;
  wire derivative1__114_n_5;
  wire derivative1__114_n_6;
  wire derivative1__114_n_7;
  wire derivative1__115_n_3;
  wire derivative1__115_n_7;
  wire derivative1__116_n_0;
  wire derivative1__116_n_1;
  wire derivative1__116_n_2;
  wire derivative1__116_n_3;
  wire derivative1__116_n_4;
  wire derivative1__116_n_5;
  wire derivative1__116_n_6;
  wire derivative1__117_n_0;
  wire derivative1__117_n_1;
  wire derivative1__117_n_2;
  wire derivative1__117_n_3;
  wire derivative1__117_n_4;
  wire derivative1__117_n_5;
  wire derivative1__117_n_6;
  wire derivative1__117_n_7;
  wire derivative1__118_n_0;
  wire derivative1__118_n_1;
  wire derivative1__118_n_2;
  wire derivative1__118_n_3;
  wire derivative1__118_n_4;
  wire derivative1__118_n_5;
  wire derivative1__118_n_6;
  wire derivative1__118_n_7;
  wire derivative1__119_n_0;
  wire derivative1__119_n_1;
  wire derivative1__119_n_2;
  wire derivative1__119_n_3;
  wire derivative1__119_n_4;
  wire derivative1__119_n_5;
  wire derivative1__119_n_6;
  wire derivative1__119_n_7;
  wire derivative1__11_n_0;
  wire derivative1__11_n_1;
  wire derivative1__11_n_2;
  wire derivative1__11_n_3;
  wire derivative1__11_n_4;
  wire derivative1__11_n_5;
  wire derivative1__11_n_6;
  wire derivative1__11_n_7;
  wire derivative1__120_n_0;
  wire derivative1__120_n_1;
  wire derivative1__120_n_2;
  wire derivative1__120_n_3;
  wire derivative1__120_n_4;
  wire derivative1__120_n_5;
  wire derivative1__120_n_6;
  wire derivative1__120_n_7;
  wire derivative1__121_n_0;
  wire derivative1__121_n_1;
  wire derivative1__121_n_2;
  wire derivative1__121_n_3;
  wire derivative1__121_n_4;
  wire derivative1__121_n_5;
  wire derivative1__121_n_6;
  wire derivative1__121_n_7;
  wire derivative1__122_n_0;
  wire derivative1__122_n_1;
  wire derivative1__122_n_2;
  wire derivative1__122_n_3;
  wire derivative1__122_n_4;
  wire derivative1__122_n_5;
  wire derivative1__122_n_6;
  wire derivative1__122_n_7;
  wire derivative1__123_n_0;
  wire derivative1__123_n_1;
  wire derivative1__123_n_2;
  wire derivative1__123_n_3;
  wire derivative1__123_n_4;
  wire derivative1__123_n_5;
  wire derivative1__123_n_6;
  wire derivative1__123_n_7;
  wire derivative1__124_n_3;
  wire derivative1__124_n_7;
  wire derivative1__125_n_0;
  wire derivative1__125_n_1;
  wire derivative1__125_n_2;
  wire derivative1__125_n_3;
  wire derivative1__125_n_4;
  wire derivative1__125_n_5;
  wire derivative1__125_n_6;
  wire derivative1__126_n_0;
  wire derivative1__126_n_1;
  wire derivative1__126_n_2;
  wire derivative1__126_n_3;
  wire derivative1__126_n_4;
  wire derivative1__126_n_5;
  wire derivative1__126_n_6;
  wire derivative1__126_n_7;
  wire derivative1__127_n_0;
  wire derivative1__127_n_1;
  wire derivative1__127_n_2;
  wire derivative1__127_n_3;
  wire derivative1__127_n_4;
  wire derivative1__127_n_5;
  wire derivative1__127_n_6;
  wire derivative1__127_n_7;
  wire derivative1__128_n_0;
  wire derivative1__128_n_1;
  wire derivative1__128_n_2;
  wire derivative1__128_n_3;
  wire derivative1__128_n_4;
  wire derivative1__128_n_5;
  wire derivative1__128_n_6;
  wire derivative1__128_n_7;
  wire derivative1__129_n_0;
  wire derivative1__129_n_1;
  wire derivative1__129_n_2;
  wire derivative1__129_n_3;
  wire derivative1__129_n_4;
  wire derivative1__129_n_5;
  wire derivative1__129_n_6;
  wire derivative1__129_n_7;
  wire derivative1__12_n_0;
  wire derivative1__12_n_1;
  wire derivative1__12_n_2;
  wire derivative1__12_n_3;
  wire derivative1__12_n_4;
  wire derivative1__12_n_5;
  wire derivative1__12_n_6;
  wire derivative1__12_n_7;
  wire derivative1__130_n_0;
  wire derivative1__130_n_1;
  wire derivative1__130_n_2;
  wire derivative1__130_n_3;
  wire derivative1__130_n_4;
  wire derivative1__130_n_5;
  wire derivative1__130_n_6;
  wire derivative1__130_n_7;
  wire derivative1__131_n_0;
  wire derivative1__131_n_1;
  wire derivative1__131_n_2;
  wire derivative1__131_n_3;
  wire derivative1__131_n_4;
  wire derivative1__131_n_5;
  wire derivative1__131_n_6;
  wire derivative1__131_n_7;
  wire derivative1__132_n_0;
  wire derivative1__132_n_1;
  wire derivative1__132_n_2;
  wire derivative1__132_n_3;
  wire derivative1__132_n_4;
  wire derivative1__132_n_5;
  wire derivative1__132_n_6;
  wire derivative1__132_n_7;
  wire derivative1__133_n_3;
  wire derivative1__133_n_7;
  wire derivative1__134_n_0;
  wire derivative1__134_n_1;
  wire derivative1__134_n_2;
  wire derivative1__134_n_3;
  wire derivative1__134_n_4;
  wire derivative1__134_n_5;
  wire derivative1__134_n_6;
  wire derivative1__135_n_0;
  wire derivative1__135_n_1;
  wire derivative1__135_n_2;
  wire derivative1__135_n_3;
  wire derivative1__135_n_4;
  wire derivative1__135_n_5;
  wire derivative1__135_n_6;
  wire derivative1__135_n_7;
  wire derivative1__136_n_0;
  wire derivative1__136_n_1;
  wire derivative1__136_n_2;
  wire derivative1__136_n_3;
  wire derivative1__136_n_4;
  wire derivative1__136_n_5;
  wire derivative1__136_n_6;
  wire derivative1__136_n_7;
  wire derivative1__137_n_0;
  wire derivative1__137_n_1;
  wire derivative1__137_n_2;
  wire derivative1__137_n_3;
  wire derivative1__137_n_4;
  wire derivative1__137_n_5;
  wire derivative1__137_n_6;
  wire derivative1__137_n_7;
  wire derivative1__138_n_0;
  wire derivative1__138_n_1;
  wire derivative1__138_n_2;
  wire derivative1__138_n_3;
  wire derivative1__138_n_4;
  wire derivative1__138_n_5;
  wire derivative1__138_n_6;
  wire derivative1__138_n_7;
  wire derivative1__139_n_0;
  wire derivative1__139_n_1;
  wire derivative1__139_n_2;
  wire derivative1__139_n_3;
  wire derivative1__139_n_4;
  wire derivative1__139_n_5;
  wire derivative1__139_n_6;
  wire derivative1__139_n_7;
  wire derivative1__13_n_0;
  wire derivative1__13_n_1;
  wire derivative1__13_n_2;
  wire derivative1__13_n_3;
  wire derivative1__13_n_4;
  wire derivative1__13_n_5;
  wire derivative1__13_n_6;
  wire derivative1__13_n_7;
  wire derivative1__140_n_0;
  wire derivative1__140_n_1;
  wire derivative1__140_n_2;
  wire derivative1__140_n_3;
  wire derivative1__140_n_4;
  wire derivative1__140_n_5;
  wire derivative1__140_n_6;
  wire derivative1__140_n_7;
  wire derivative1__141_n_0;
  wire derivative1__141_n_1;
  wire derivative1__141_n_2;
  wire derivative1__141_n_3;
  wire derivative1__141_n_4;
  wire derivative1__141_n_5;
  wire derivative1__141_n_6;
  wire derivative1__141_n_7;
  wire derivative1__142_n_3;
  wire derivative1__142_n_7;
  wire derivative1__143_n_0;
  wire derivative1__143_n_1;
  wire derivative1__143_n_2;
  wire derivative1__143_n_3;
  wire derivative1__143_n_4;
  wire derivative1__143_n_5;
  wire derivative1__143_n_6;
  wire derivative1__144_n_0;
  wire derivative1__144_n_1;
  wire derivative1__144_n_2;
  wire derivative1__144_n_3;
  wire derivative1__144_n_4;
  wire derivative1__144_n_5;
  wire derivative1__144_n_6;
  wire derivative1__144_n_7;
  wire derivative1__145_n_0;
  wire derivative1__145_n_1;
  wire derivative1__145_n_2;
  wire derivative1__145_n_3;
  wire derivative1__145_n_4;
  wire derivative1__145_n_5;
  wire derivative1__145_n_6;
  wire derivative1__145_n_7;
  wire derivative1__146_n_0;
  wire derivative1__146_n_1;
  wire derivative1__146_n_2;
  wire derivative1__146_n_3;
  wire derivative1__146_n_4;
  wire derivative1__146_n_5;
  wire derivative1__146_n_6;
  wire derivative1__146_n_7;
  wire derivative1__147_n_0;
  wire derivative1__147_n_1;
  wire derivative1__147_n_2;
  wire derivative1__147_n_3;
  wire derivative1__147_n_4;
  wire derivative1__147_n_5;
  wire derivative1__147_n_6;
  wire derivative1__147_n_7;
  wire derivative1__148_n_0;
  wire derivative1__148_n_1;
  wire derivative1__148_n_2;
  wire derivative1__148_n_3;
  wire derivative1__148_n_4;
  wire derivative1__148_n_5;
  wire derivative1__148_n_6;
  wire derivative1__148_n_7;
  wire derivative1__149_n_0;
  wire derivative1__149_n_1;
  wire derivative1__149_n_2;
  wire derivative1__149_n_3;
  wire derivative1__149_n_4;
  wire derivative1__149_n_5;
  wire derivative1__149_n_6;
  wire derivative1__149_n_7;
  wire derivative1__14_n_0;
  wire derivative1__14_n_1;
  wire derivative1__14_n_2;
  wire derivative1__14_n_3;
  wire derivative1__14_n_4;
  wire derivative1__14_n_5;
  wire derivative1__14_n_6;
  wire derivative1__14_n_7;
  wire derivative1__150_n_0;
  wire derivative1__150_n_1;
  wire derivative1__150_n_2;
  wire derivative1__150_n_3;
  wire derivative1__150_n_4;
  wire derivative1__150_n_5;
  wire derivative1__150_n_6;
  wire derivative1__150_n_7;
  wire derivative1__151_n_3;
  wire derivative1__151_n_7;
  wire derivative1__152_n_0;
  wire derivative1__152_n_1;
  wire derivative1__152_n_2;
  wire derivative1__152_n_3;
  wire derivative1__152_n_4;
  wire derivative1__152_n_5;
  wire derivative1__152_n_6;
  wire derivative1__153_n_0;
  wire derivative1__153_n_1;
  wire derivative1__153_n_2;
  wire derivative1__153_n_3;
  wire derivative1__153_n_4;
  wire derivative1__153_n_5;
  wire derivative1__153_n_6;
  wire derivative1__153_n_7;
  wire derivative1__154_n_0;
  wire derivative1__154_n_1;
  wire derivative1__154_n_2;
  wire derivative1__154_n_3;
  wire derivative1__154_n_4;
  wire derivative1__154_n_5;
  wire derivative1__154_n_6;
  wire derivative1__154_n_7;
  wire derivative1__155_n_0;
  wire derivative1__155_n_1;
  wire derivative1__155_n_2;
  wire derivative1__155_n_3;
  wire derivative1__155_n_4;
  wire derivative1__155_n_5;
  wire derivative1__155_n_6;
  wire derivative1__155_n_7;
  wire derivative1__156_n_0;
  wire derivative1__156_n_1;
  wire derivative1__156_n_2;
  wire derivative1__156_n_3;
  wire derivative1__156_n_4;
  wire derivative1__156_n_5;
  wire derivative1__156_n_6;
  wire derivative1__156_n_7;
  wire derivative1__157_n_0;
  wire derivative1__157_n_1;
  wire derivative1__157_n_2;
  wire derivative1__157_n_3;
  wire derivative1__157_n_4;
  wire derivative1__157_n_5;
  wire derivative1__157_n_6;
  wire derivative1__157_n_7;
  wire derivative1__158_n_0;
  wire derivative1__158_n_1;
  wire derivative1__158_n_2;
  wire derivative1__158_n_3;
  wire derivative1__158_n_4;
  wire derivative1__158_n_5;
  wire derivative1__158_n_6;
  wire derivative1__158_n_7;
  wire derivative1__159_n_0;
  wire derivative1__159_n_1;
  wire derivative1__159_n_2;
  wire derivative1__159_n_3;
  wire derivative1__159_n_4;
  wire derivative1__159_n_5;
  wire derivative1__159_n_6;
  wire derivative1__159_n_7;
  wire [3:0]derivative1__15_0;
  wire derivative1__15_1;
  wire derivative1__15_2;
  wire derivative1__15_3;
  wire derivative1__15_n_0;
  wire derivative1__15_n_1;
  wire derivative1__15_n_2;
  wire derivative1__15_n_3;
  wire derivative1__15_n_4;
  wire derivative1__15_n_5;
  wire derivative1__15_n_6;
  wire derivative1__15_n_7;
  wire derivative1__160_n_3;
  wire derivative1__160_n_7;
  wire derivative1__161_n_0;
  wire derivative1__161_n_1;
  wire derivative1__161_n_2;
  wire derivative1__161_n_3;
  wire derivative1__161_n_4;
  wire derivative1__161_n_5;
  wire derivative1__161_n_6;
  wire derivative1__162_n_0;
  wire derivative1__162_n_1;
  wire derivative1__162_n_2;
  wire derivative1__162_n_3;
  wire derivative1__162_n_4;
  wire derivative1__162_n_5;
  wire derivative1__162_n_6;
  wire derivative1__162_n_7;
  wire derivative1__163_n_0;
  wire derivative1__163_n_1;
  wire derivative1__163_n_2;
  wire derivative1__163_n_3;
  wire derivative1__163_n_4;
  wire derivative1__163_n_5;
  wire derivative1__163_n_6;
  wire derivative1__163_n_7;
  wire derivative1__164_n_0;
  wire derivative1__164_n_1;
  wire derivative1__164_n_2;
  wire derivative1__164_n_3;
  wire derivative1__164_n_4;
  wire derivative1__164_n_5;
  wire derivative1__164_n_6;
  wire derivative1__164_n_7;
  wire derivative1__165_n_0;
  wire derivative1__165_n_1;
  wire derivative1__165_n_2;
  wire derivative1__165_n_3;
  wire derivative1__165_n_4;
  wire derivative1__165_n_5;
  wire derivative1__165_n_6;
  wire derivative1__165_n_7;
  wire derivative1__166_n_0;
  wire derivative1__166_n_1;
  wire derivative1__166_n_2;
  wire derivative1__166_n_3;
  wire derivative1__166_n_4;
  wire derivative1__166_n_5;
  wire derivative1__166_n_6;
  wire derivative1__166_n_7;
  wire derivative1__167_n_0;
  wire derivative1__167_n_1;
  wire derivative1__167_n_2;
  wire derivative1__167_n_3;
  wire derivative1__167_n_4;
  wire derivative1__167_n_5;
  wire derivative1__167_n_6;
  wire derivative1__167_n_7;
  wire derivative1__168_n_0;
  wire derivative1__168_n_1;
  wire derivative1__168_n_2;
  wire derivative1__168_n_3;
  wire derivative1__168_n_4;
  wire derivative1__168_n_5;
  wire derivative1__168_n_6;
  wire derivative1__168_n_7;
  wire derivative1__169_n_3;
  wire derivative1__169_n_7;
  wire [0:0]derivative1__16_0;
  wire derivative1__16_n_3;
  wire derivative1__16_n_7;
  wire derivative1__170_n_0;
  wire derivative1__170_n_1;
  wire derivative1__170_n_2;
  wire derivative1__170_n_3;
  wire derivative1__170_n_4;
  wire derivative1__170_n_5;
  wire derivative1__170_n_6;
  wire derivative1__171_n_0;
  wire derivative1__171_n_1;
  wire derivative1__171_n_2;
  wire derivative1__171_n_3;
  wire derivative1__171_n_4;
  wire derivative1__171_n_5;
  wire derivative1__171_n_6;
  wire derivative1__171_n_7;
  wire derivative1__172_n_0;
  wire derivative1__172_n_1;
  wire derivative1__172_n_2;
  wire derivative1__172_n_3;
  wire derivative1__172_n_4;
  wire derivative1__172_n_5;
  wire derivative1__172_n_6;
  wire derivative1__172_n_7;
  wire derivative1__173_n_0;
  wire derivative1__173_n_1;
  wire derivative1__173_n_2;
  wire derivative1__173_n_3;
  wire derivative1__173_n_4;
  wire derivative1__173_n_5;
  wire derivative1__173_n_6;
  wire derivative1__173_n_7;
  wire derivative1__174_n_0;
  wire derivative1__174_n_1;
  wire derivative1__174_n_2;
  wire derivative1__174_n_3;
  wire derivative1__174_n_4;
  wire derivative1__174_n_5;
  wire derivative1__174_n_6;
  wire derivative1__174_n_7;
  wire derivative1__175_n_0;
  wire derivative1__175_n_1;
  wire derivative1__175_n_2;
  wire derivative1__175_n_3;
  wire derivative1__175_n_4;
  wire derivative1__175_n_5;
  wire derivative1__175_n_6;
  wire derivative1__175_n_7;
  wire derivative1__176_n_0;
  wire derivative1__176_n_1;
  wire derivative1__176_n_2;
  wire derivative1__176_n_3;
  wire derivative1__176_n_4;
  wire derivative1__176_n_5;
  wire derivative1__176_n_6;
  wire derivative1__176_n_7;
  wire derivative1__177_n_0;
  wire derivative1__177_n_1;
  wire derivative1__177_n_2;
  wire derivative1__177_n_3;
  wire derivative1__177_n_4;
  wire derivative1__177_n_5;
  wire derivative1__177_n_6;
  wire derivative1__177_n_7;
  wire derivative1__178_n_3;
  wire derivative1__178_n_7;
  wire derivative1__179_n_0;
  wire derivative1__179_n_1;
  wire derivative1__179_n_2;
  wire derivative1__179_n_3;
  wire derivative1__179_n_4;
  wire derivative1__179_n_5;
  wire derivative1__179_n_6;
  wire derivative1__17_n_0;
  wire derivative1__17_n_1;
  wire derivative1__17_n_2;
  wire derivative1__17_n_3;
  wire derivative1__17_n_4;
  wire derivative1__17_n_5;
  wire derivative1__17_n_6;
  wire derivative1__180_n_0;
  wire derivative1__180_n_1;
  wire derivative1__180_n_2;
  wire derivative1__180_n_3;
  wire derivative1__180_n_4;
  wire derivative1__180_n_5;
  wire derivative1__180_n_6;
  wire derivative1__180_n_7;
  wire derivative1__181_n_0;
  wire derivative1__181_n_1;
  wire derivative1__181_n_2;
  wire derivative1__181_n_3;
  wire derivative1__181_n_4;
  wire derivative1__181_n_5;
  wire derivative1__181_n_6;
  wire derivative1__181_n_7;
  wire derivative1__182_n_0;
  wire derivative1__182_n_1;
  wire derivative1__182_n_2;
  wire derivative1__182_n_3;
  wire derivative1__182_n_4;
  wire derivative1__182_n_5;
  wire derivative1__182_n_6;
  wire derivative1__182_n_7;
  wire derivative1__183_n_0;
  wire derivative1__183_n_1;
  wire derivative1__183_n_2;
  wire derivative1__183_n_3;
  wire derivative1__183_n_4;
  wire derivative1__183_n_5;
  wire derivative1__183_n_6;
  wire derivative1__183_n_7;
  wire derivative1__184_n_0;
  wire derivative1__184_n_1;
  wire derivative1__184_n_2;
  wire derivative1__184_n_3;
  wire derivative1__184_n_4;
  wire derivative1__184_n_5;
  wire derivative1__184_n_6;
  wire derivative1__184_n_7;
  wire derivative1__185_n_0;
  wire derivative1__185_n_1;
  wire derivative1__185_n_2;
  wire derivative1__185_n_3;
  wire derivative1__185_n_4;
  wire derivative1__185_n_5;
  wire derivative1__185_n_6;
  wire derivative1__185_n_7;
  wire derivative1__186_n_0;
  wire derivative1__186_n_1;
  wire derivative1__186_n_2;
  wire derivative1__186_n_3;
  wire derivative1__186_n_4;
  wire derivative1__186_n_5;
  wire derivative1__186_n_6;
  wire derivative1__186_n_7;
  wire derivative1__187_n_3;
  wire derivative1__187_n_7;
  wire derivative1__188_n_0;
  wire derivative1__188_n_1;
  wire derivative1__188_n_2;
  wire derivative1__188_n_3;
  wire derivative1__188_n_4;
  wire derivative1__188_n_5;
  wire derivative1__188_n_6;
  wire derivative1__189_n_0;
  wire derivative1__189_n_1;
  wire derivative1__189_n_2;
  wire derivative1__189_n_3;
  wire derivative1__189_n_4;
  wire derivative1__189_n_5;
  wire derivative1__189_n_6;
  wire derivative1__189_n_7;
  wire derivative1__18_n_0;
  wire derivative1__18_n_1;
  wire derivative1__18_n_2;
  wire derivative1__18_n_3;
  wire derivative1__18_n_4;
  wire derivative1__18_n_5;
  wire derivative1__18_n_6;
  wire derivative1__18_n_7;
  wire derivative1__190_n_0;
  wire derivative1__190_n_1;
  wire derivative1__190_n_2;
  wire derivative1__190_n_3;
  wire derivative1__190_n_4;
  wire derivative1__190_n_5;
  wire derivative1__190_n_6;
  wire derivative1__190_n_7;
  wire derivative1__191_n_0;
  wire derivative1__191_n_1;
  wire derivative1__191_n_2;
  wire derivative1__191_n_3;
  wire derivative1__191_n_4;
  wire derivative1__191_n_5;
  wire derivative1__191_n_6;
  wire derivative1__191_n_7;
  wire derivative1__192_n_0;
  wire derivative1__192_n_1;
  wire derivative1__192_n_2;
  wire derivative1__192_n_3;
  wire derivative1__192_n_4;
  wire derivative1__192_n_5;
  wire derivative1__192_n_6;
  wire derivative1__192_n_7;
  wire derivative1__193_n_0;
  wire derivative1__193_n_1;
  wire derivative1__193_n_2;
  wire derivative1__193_n_3;
  wire derivative1__193_n_4;
  wire derivative1__193_n_5;
  wire derivative1__193_n_6;
  wire derivative1__193_n_7;
  wire derivative1__194_n_0;
  wire derivative1__194_n_1;
  wire derivative1__194_n_2;
  wire derivative1__194_n_3;
  wire derivative1__194_n_4;
  wire derivative1__194_n_5;
  wire derivative1__194_n_6;
  wire derivative1__194_n_7;
  wire derivative1__195_n_0;
  wire derivative1__195_n_1;
  wire derivative1__195_n_2;
  wire derivative1__195_n_3;
  wire derivative1__195_n_4;
  wire derivative1__195_n_5;
  wire derivative1__195_n_6;
  wire derivative1__195_n_7;
  wire derivative1__196_n_3;
  wire derivative1__196_n_7;
  wire derivative1__197_n_0;
  wire derivative1__197_n_1;
  wire derivative1__197_n_2;
  wire derivative1__197_n_3;
  wire derivative1__197_n_4;
  wire derivative1__197_n_5;
  wire derivative1__197_n_6;
  wire derivative1__198_n_0;
  wire derivative1__198_n_1;
  wire derivative1__198_n_2;
  wire derivative1__198_n_3;
  wire derivative1__198_n_4;
  wire derivative1__198_n_5;
  wire derivative1__198_n_6;
  wire derivative1__198_n_7;
  wire derivative1__199_n_0;
  wire derivative1__199_n_1;
  wire derivative1__199_n_2;
  wire derivative1__199_n_3;
  wire derivative1__199_n_4;
  wire derivative1__199_n_5;
  wire derivative1__199_n_6;
  wire derivative1__199_n_7;
  wire derivative1__19_n_0;
  wire derivative1__19_n_1;
  wire derivative1__19_n_2;
  wire derivative1__19_n_3;
  wire derivative1__19_n_4;
  wire derivative1__19_n_5;
  wire derivative1__19_n_6;
  wire derivative1__19_n_7;
  wire derivative1__1_n_0;
  wire derivative1__1_n_1;
  wire derivative1__1_n_2;
  wire derivative1__1_n_3;
  wire derivative1__1_n_4;
  wire derivative1__1_n_5;
  wire derivative1__1_n_6;
  wire derivative1__1_n_7;
  wire derivative1__200_n_0;
  wire derivative1__200_n_1;
  wire derivative1__200_n_2;
  wire derivative1__200_n_3;
  wire derivative1__200_n_4;
  wire derivative1__200_n_5;
  wire derivative1__200_n_6;
  wire derivative1__200_n_7;
  wire derivative1__201_n_0;
  wire derivative1__201_n_1;
  wire derivative1__201_n_2;
  wire derivative1__201_n_3;
  wire derivative1__201_n_4;
  wire derivative1__201_n_5;
  wire derivative1__201_n_6;
  wire derivative1__201_n_7;
  wire derivative1__202_n_0;
  wire derivative1__202_n_1;
  wire derivative1__202_n_2;
  wire derivative1__202_n_3;
  wire derivative1__202_n_4;
  wire derivative1__202_n_5;
  wire derivative1__202_n_6;
  wire derivative1__202_n_7;
  wire derivative1__203_n_0;
  wire derivative1__203_n_1;
  wire derivative1__203_n_2;
  wire derivative1__203_n_3;
  wire derivative1__203_n_4;
  wire derivative1__203_n_5;
  wire derivative1__203_n_6;
  wire derivative1__203_n_7;
  wire derivative1__204_n_0;
  wire derivative1__204_n_1;
  wire derivative1__204_n_2;
  wire derivative1__204_n_3;
  wire derivative1__204_n_4;
  wire derivative1__204_n_5;
  wire derivative1__204_n_6;
  wire derivative1__204_n_7;
  wire derivative1__205_n_3;
  wire derivative1__205_n_7;
  wire derivative1__206_n_0;
  wire derivative1__206_n_1;
  wire derivative1__206_n_2;
  wire derivative1__206_n_3;
  wire derivative1__206_n_4;
  wire derivative1__206_n_5;
  wire derivative1__206_n_6;
  wire derivative1__207_n_0;
  wire derivative1__207_n_1;
  wire derivative1__207_n_2;
  wire derivative1__207_n_3;
  wire derivative1__207_n_4;
  wire derivative1__207_n_5;
  wire derivative1__207_n_6;
  wire derivative1__207_n_7;
  wire derivative1__208_n_0;
  wire derivative1__208_n_1;
  wire derivative1__208_n_2;
  wire derivative1__208_n_3;
  wire derivative1__208_n_4;
  wire derivative1__208_n_5;
  wire derivative1__208_n_6;
  wire derivative1__208_n_7;
  wire derivative1__209_n_0;
  wire derivative1__209_n_1;
  wire derivative1__209_n_2;
  wire derivative1__209_n_3;
  wire derivative1__209_n_4;
  wire derivative1__209_n_5;
  wire derivative1__209_n_6;
  wire derivative1__209_n_7;
  wire derivative1__20_n_0;
  wire derivative1__20_n_1;
  wire derivative1__20_n_2;
  wire derivative1__20_n_3;
  wire derivative1__20_n_4;
  wire derivative1__20_n_5;
  wire derivative1__20_n_6;
  wire derivative1__20_n_7;
  wire derivative1__210_n_0;
  wire derivative1__210_n_1;
  wire derivative1__210_n_2;
  wire derivative1__210_n_3;
  wire derivative1__210_n_4;
  wire derivative1__210_n_5;
  wire derivative1__210_n_6;
  wire derivative1__210_n_7;
  wire derivative1__211_n_0;
  wire derivative1__211_n_1;
  wire derivative1__211_n_2;
  wire derivative1__211_n_3;
  wire derivative1__211_n_4;
  wire derivative1__211_n_5;
  wire derivative1__211_n_6;
  wire derivative1__211_n_7;
  wire derivative1__212_n_0;
  wire derivative1__212_n_1;
  wire derivative1__212_n_2;
  wire derivative1__212_n_3;
  wire derivative1__212_n_4;
  wire derivative1__212_n_5;
  wire derivative1__212_n_6;
  wire derivative1__212_n_7;
  wire derivative1__213_n_0;
  wire derivative1__213_n_1;
  wire derivative1__213_n_2;
  wire derivative1__213_n_3;
  wire derivative1__213_n_4;
  wire derivative1__213_n_5;
  wire derivative1__213_n_6;
  wire derivative1__213_n_7;
  wire derivative1__214_n_3;
  wire derivative1__214_n_7;
  wire derivative1__215_n_0;
  wire derivative1__215_n_1;
  wire derivative1__215_n_2;
  wire derivative1__215_n_3;
  wire derivative1__215_n_4;
  wire derivative1__215_n_5;
  wire derivative1__215_n_6;
  wire derivative1__216_n_0;
  wire derivative1__216_n_1;
  wire derivative1__216_n_2;
  wire derivative1__216_n_3;
  wire derivative1__216_n_4;
  wire derivative1__216_n_5;
  wire derivative1__216_n_6;
  wire derivative1__216_n_7;
  wire derivative1__217_n_0;
  wire derivative1__217_n_1;
  wire derivative1__217_n_2;
  wire derivative1__217_n_3;
  wire derivative1__217_n_4;
  wire derivative1__217_n_5;
  wire derivative1__217_n_6;
  wire derivative1__217_n_7;
  wire derivative1__218_n_0;
  wire derivative1__218_n_1;
  wire derivative1__218_n_2;
  wire derivative1__218_n_3;
  wire derivative1__218_n_4;
  wire derivative1__218_n_5;
  wire derivative1__218_n_6;
  wire derivative1__218_n_7;
  wire derivative1__219_n_0;
  wire derivative1__219_n_1;
  wire derivative1__219_n_2;
  wire derivative1__219_n_3;
  wire derivative1__219_n_4;
  wire derivative1__219_n_5;
  wire derivative1__219_n_6;
  wire derivative1__219_n_7;
  wire derivative1__21_n_0;
  wire derivative1__21_n_1;
  wire derivative1__21_n_2;
  wire derivative1__21_n_3;
  wire derivative1__21_n_4;
  wire derivative1__21_n_5;
  wire derivative1__21_n_6;
  wire derivative1__21_n_7;
  wire derivative1__220_n_0;
  wire derivative1__220_n_1;
  wire derivative1__220_n_2;
  wire derivative1__220_n_3;
  wire derivative1__220_n_4;
  wire derivative1__220_n_5;
  wire derivative1__220_n_6;
  wire derivative1__220_n_7;
  wire derivative1__221_n_0;
  wire derivative1__221_n_1;
  wire derivative1__221_n_2;
  wire derivative1__221_n_3;
  wire derivative1__221_n_4;
  wire derivative1__221_n_5;
  wire derivative1__221_n_6;
  wire derivative1__221_n_7;
  wire derivative1__222_n_0;
  wire derivative1__222_n_1;
  wire derivative1__222_n_2;
  wire derivative1__222_n_3;
  wire derivative1__222_n_4;
  wire derivative1__222_n_5;
  wire derivative1__222_n_6;
  wire derivative1__222_n_7;
  wire derivative1__223_n_3;
  wire derivative1__223_n_7;
  wire derivative1__224_n_0;
  wire derivative1__224_n_1;
  wire derivative1__224_n_2;
  wire derivative1__224_n_3;
  wire derivative1__224_n_4;
  wire derivative1__224_n_5;
  wire derivative1__224_n_6;
  wire derivative1__225_n_0;
  wire derivative1__225_n_1;
  wire derivative1__225_n_2;
  wire derivative1__225_n_3;
  wire derivative1__225_n_4;
  wire derivative1__225_n_5;
  wire derivative1__225_n_6;
  wire derivative1__225_n_7;
  wire derivative1__226_n_0;
  wire derivative1__226_n_1;
  wire derivative1__226_n_2;
  wire derivative1__226_n_3;
  wire derivative1__226_n_4;
  wire derivative1__226_n_5;
  wire derivative1__226_n_6;
  wire derivative1__226_n_7;
  wire derivative1__227_n_0;
  wire derivative1__227_n_1;
  wire derivative1__227_n_2;
  wire derivative1__227_n_3;
  wire derivative1__227_n_4;
  wire derivative1__227_n_5;
  wire derivative1__227_n_6;
  wire derivative1__227_n_7;
  wire derivative1__228_n_0;
  wire derivative1__228_n_1;
  wire derivative1__228_n_2;
  wire derivative1__228_n_3;
  wire derivative1__228_n_4;
  wire derivative1__228_n_5;
  wire derivative1__228_n_6;
  wire derivative1__228_n_7;
  wire derivative1__229_n_0;
  wire derivative1__229_n_1;
  wire derivative1__229_n_2;
  wire derivative1__229_n_3;
  wire derivative1__229_n_4;
  wire derivative1__229_n_5;
  wire derivative1__229_n_6;
  wire derivative1__229_n_7;
  wire derivative1__22_n_0;
  wire derivative1__22_n_1;
  wire derivative1__22_n_2;
  wire derivative1__22_n_3;
  wire derivative1__22_n_4;
  wire derivative1__22_n_5;
  wire derivative1__22_n_6;
  wire derivative1__22_n_7;
  wire derivative1__230_n_0;
  wire derivative1__230_n_1;
  wire derivative1__230_n_2;
  wire derivative1__230_n_3;
  wire derivative1__230_n_4;
  wire derivative1__230_n_5;
  wire derivative1__230_n_6;
  wire derivative1__230_n_7;
  wire derivative1__231_n_0;
  wire derivative1__231_n_1;
  wire derivative1__231_n_2;
  wire derivative1__231_n_3;
  wire derivative1__231_n_4;
  wire derivative1__231_n_5;
  wire derivative1__231_n_6;
  wire derivative1__231_n_7;
  wire derivative1__232_n_3;
  wire derivative1__232_n_7;
  wire derivative1__233_n_0;
  wire derivative1__233_n_1;
  wire derivative1__233_n_2;
  wire derivative1__233_n_3;
  wire derivative1__233_n_4;
  wire derivative1__233_n_5;
  wire derivative1__233_n_6;
  wire derivative1__234_n_0;
  wire derivative1__234_n_1;
  wire derivative1__234_n_2;
  wire derivative1__234_n_3;
  wire derivative1__234_n_4;
  wire derivative1__234_n_5;
  wire derivative1__234_n_6;
  wire derivative1__234_n_7;
  wire derivative1__235_n_0;
  wire derivative1__235_n_1;
  wire derivative1__235_n_2;
  wire derivative1__235_n_3;
  wire derivative1__235_n_4;
  wire derivative1__235_n_5;
  wire derivative1__235_n_6;
  wire derivative1__235_n_7;
  wire derivative1__236_n_0;
  wire derivative1__236_n_1;
  wire derivative1__236_n_2;
  wire derivative1__236_n_3;
  wire derivative1__236_n_4;
  wire derivative1__236_n_5;
  wire derivative1__236_n_6;
  wire derivative1__236_n_7;
  wire derivative1__237_n_0;
  wire derivative1__237_n_1;
  wire derivative1__237_n_2;
  wire derivative1__237_n_3;
  wire derivative1__237_n_4;
  wire derivative1__237_n_5;
  wire derivative1__237_n_6;
  wire derivative1__237_n_7;
  wire derivative1__238_n_0;
  wire derivative1__238_n_1;
  wire derivative1__238_n_2;
  wire derivative1__238_n_3;
  wire derivative1__238_n_4;
  wire derivative1__238_n_5;
  wire derivative1__238_n_6;
  wire derivative1__238_n_7;
  wire derivative1__239_n_0;
  wire derivative1__239_n_1;
  wire derivative1__239_n_2;
  wire derivative1__239_n_3;
  wire derivative1__239_n_4;
  wire derivative1__239_n_5;
  wire derivative1__239_n_6;
  wire derivative1__239_n_7;
  wire derivative1__23_n_0;
  wire derivative1__23_n_1;
  wire derivative1__23_n_2;
  wire derivative1__23_n_3;
  wire derivative1__23_n_4;
  wire derivative1__23_n_5;
  wire derivative1__23_n_6;
  wire derivative1__23_n_7;
  wire derivative1__240_n_0;
  wire derivative1__240_n_1;
  wire derivative1__240_n_2;
  wire derivative1__240_n_3;
  wire derivative1__240_n_4;
  wire derivative1__240_n_5;
  wire derivative1__240_n_6;
  wire derivative1__240_n_7;
  wire derivative1__241_n_3;
  wire derivative1__241_n_7;
  wire derivative1__242_n_0;
  wire derivative1__242_n_1;
  wire derivative1__242_n_2;
  wire derivative1__242_n_3;
  wire derivative1__242_n_4;
  wire derivative1__242_n_5;
  wire derivative1__242_n_6;
  wire derivative1__243_n_0;
  wire derivative1__243_n_1;
  wire derivative1__243_n_2;
  wire derivative1__243_n_3;
  wire derivative1__243_n_4;
  wire derivative1__243_n_5;
  wire derivative1__243_n_6;
  wire derivative1__243_n_7;
  wire derivative1__244_n_0;
  wire derivative1__244_n_1;
  wire derivative1__244_n_2;
  wire derivative1__244_n_3;
  wire derivative1__244_n_4;
  wire derivative1__244_n_5;
  wire derivative1__244_n_6;
  wire derivative1__244_n_7;
  wire derivative1__245_n_0;
  wire derivative1__245_n_1;
  wire derivative1__245_n_2;
  wire derivative1__245_n_3;
  wire derivative1__245_n_4;
  wire derivative1__245_n_5;
  wire derivative1__245_n_6;
  wire derivative1__245_n_7;
  wire derivative1__246_n_0;
  wire derivative1__246_n_1;
  wire derivative1__246_n_2;
  wire derivative1__246_n_3;
  wire derivative1__246_n_4;
  wire derivative1__246_n_5;
  wire derivative1__246_n_6;
  wire derivative1__246_n_7;
  wire derivative1__247_n_0;
  wire derivative1__247_n_1;
  wire derivative1__247_n_2;
  wire derivative1__247_n_3;
  wire derivative1__247_n_4;
  wire derivative1__247_n_5;
  wire derivative1__247_n_6;
  wire derivative1__247_n_7;
  wire derivative1__248_n_0;
  wire derivative1__248_n_1;
  wire derivative1__248_n_2;
  wire derivative1__248_n_3;
  wire derivative1__248_n_4;
  wire derivative1__248_n_5;
  wire derivative1__248_n_6;
  wire derivative1__248_n_7;
  wire derivative1__249_n_0;
  wire derivative1__249_n_1;
  wire derivative1__249_n_2;
  wire derivative1__249_n_3;
  wire derivative1__249_n_4;
  wire derivative1__249_n_5;
  wire derivative1__249_n_6;
  wire derivative1__249_n_7;
  wire derivative1__24_n_0;
  wire derivative1__24_n_1;
  wire derivative1__24_n_2;
  wire derivative1__24_n_3;
  wire derivative1__24_n_4;
  wire derivative1__24_n_5;
  wire derivative1__24_n_6;
  wire derivative1__24_n_7;
  wire derivative1__250_n_3;
  wire derivative1__250_n_7;
  wire derivative1__251_n_0;
  wire derivative1__251_n_1;
  wire derivative1__251_n_2;
  wire derivative1__251_n_3;
  wire derivative1__251_n_4;
  wire derivative1__251_n_5;
  wire derivative1__251_n_6;
  wire derivative1__252_n_0;
  wire derivative1__252_n_1;
  wire derivative1__252_n_2;
  wire derivative1__252_n_3;
  wire derivative1__252_n_4;
  wire derivative1__252_n_5;
  wire derivative1__252_n_6;
  wire derivative1__252_n_7;
  wire derivative1__253_n_0;
  wire derivative1__253_n_1;
  wire derivative1__253_n_2;
  wire derivative1__253_n_3;
  wire derivative1__253_n_4;
  wire derivative1__253_n_5;
  wire derivative1__253_n_6;
  wire derivative1__253_n_7;
  wire derivative1__254_n_0;
  wire derivative1__254_n_1;
  wire derivative1__254_n_2;
  wire derivative1__254_n_3;
  wire derivative1__254_n_4;
  wire derivative1__254_n_5;
  wire derivative1__254_n_6;
  wire derivative1__254_n_7;
  wire derivative1__255_n_0;
  wire derivative1__255_n_1;
  wire derivative1__255_n_2;
  wire derivative1__255_n_3;
  wire derivative1__255_n_4;
  wire derivative1__255_n_5;
  wire derivative1__255_n_6;
  wire derivative1__255_n_7;
  wire derivative1__256_n_0;
  wire derivative1__256_n_1;
  wire derivative1__256_n_2;
  wire derivative1__256_n_3;
  wire derivative1__256_n_4;
  wire derivative1__256_n_5;
  wire derivative1__256_n_6;
  wire derivative1__256_n_7;
  wire derivative1__257_n_0;
  wire derivative1__257_n_1;
  wire derivative1__257_n_2;
  wire derivative1__257_n_3;
  wire derivative1__257_n_4;
  wire derivative1__257_n_5;
  wire derivative1__257_n_6;
  wire derivative1__257_n_7;
  wire derivative1__258_n_0;
  wire derivative1__258_n_1;
  wire derivative1__258_n_2;
  wire derivative1__258_n_3;
  wire derivative1__258_n_4;
  wire derivative1__258_n_5;
  wire derivative1__258_n_6;
  wire derivative1__258_n_7;
  wire derivative1__259_n_3;
  wire derivative1__259_n_7;
  wire derivative1__25_n_3;
  wire derivative1__25_n_7;
  wire derivative1__260_n_0;
  wire derivative1__260_n_1;
  wire derivative1__260_n_2;
  wire derivative1__260_n_3;
  wire derivative1__260_n_4;
  wire derivative1__260_n_5;
  wire derivative1__260_n_6;
  wire derivative1__261_n_0;
  wire derivative1__261_n_1;
  wire derivative1__261_n_2;
  wire derivative1__261_n_3;
  wire derivative1__261_n_4;
  wire derivative1__261_n_5;
  wire derivative1__261_n_6;
  wire derivative1__261_n_7;
  wire derivative1__262_n_0;
  wire derivative1__262_n_1;
  wire derivative1__262_n_2;
  wire derivative1__262_n_3;
  wire derivative1__262_n_4;
  wire derivative1__262_n_5;
  wire derivative1__262_n_6;
  wire derivative1__262_n_7;
  wire derivative1__263_n_0;
  wire derivative1__263_n_1;
  wire derivative1__263_n_2;
  wire derivative1__263_n_3;
  wire derivative1__263_n_4;
  wire derivative1__263_n_5;
  wire derivative1__263_n_6;
  wire derivative1__263_n_7;
  wire derivative1__264_n_0;
  wire derivative1__264_n_1;
  wire derivative1__264_n_2;
  wire derivative1__264_n_3;
  wire derivative1__264_n_4;
  wire derivative1__264_n_5;
  wire derivative1__264_n_6;
  wire derivative1__264_n_7;
  wire derivative1__265_n_0;
  wire derivative1__265_n_1;
  wire derivative1__265_n_2;
  wire derivative1__265_n_3;
  wire derivative1__265_n_4;
  wire derivative1__265_n_5;
  wire derivative1__265_n_6;
  wire derivative1__265_n_7;
  wire derivative1__266_n_0;
  wire derivative1__266_n_1;
  wire derivative1__266_n_2;
  wire derivative1__266_n_3;
  wire derivative1__266_n_4;
  wire derivative1__266_n_5;
  wire derivative1__266_n_6;
  wire derivative1__266_n_7;
  wire derivative1__267_n_0;
  wire derivative1__267_n_1;
  wire derivative1__267_n_2;
  wire derivative1__267_n_3;
  wire derivative1__267_n_4;
  wire derivative1__267_n_5;
  wire derivative1__267_n_6;
  wire derivative1__267_n_7;
  wire derivative1__268_n_3;
  wire derivative1__268_n_7;
  wire derivative1__269_n_0;
  wire derivative1__269_n_1;
  wire derivative1__269_n_2;
  wire derivative1__269_n_3;
  wire derivative1__269_n_4;
  wire derivative1__269_n_5;
  wire derivative1__269_n_6;
  wire derivative1__26_n_0;
  wire derivative1__26_n_1;
  wire derivative1__26_n_2;
  wire derivative1__26_n_3;
  wire derivative1__26_n_4;
  wire derivative1__26_n_5;
  wire derivative1__26_n_6;
  wire derivative1__270_n_0;
  wire derivative1__270_n_1;
  wire derivative1__270_n_2;
  wire derivative1__270_n_3;
  wire derivative1__270_n_4;
  wire derivative1__270_n_5;
  wire derivative1__270_n_6;
  wire derivative1__270_n_7;
  wire derivative1__271_n_0;
  wire derivative1__271_n_1;
  wire derivative1__271_n_2;
  wire derivative1__271_n_3;
  wire derivative1__271_n_4;
  wire derivative1__271_n_5;
  wire derivative1__271_n_6;
  wire derivative1__271_n_7;
  wire derivative1__272_n_0;
  wire derivative1__272_n_1;
  wire derivative1__272_n_2;
  wire derivative1__272_n_3;
  wire derivative1__272_n_4;
  wire derivative1__272_n_5;
  wire derivative1__272_n_6;
  wire derivative1__272_n_7;
  wire derivative1__273_n_0;
  wire derivative1__273_n_1;
  wire derivative1__273_n_2;
  wire derivative1__273_n_3;
  wire derivative1__273_n_4;
  wire derivative1__273_n_5;
  wire derivative1__273_n_6;
  wire derivative1__273_n_7;
  wire derivative1__274_n_0;
  wire derivative1__274_n_1;
  wire derivative1__274_n_2;
  wire derivative1__274_n_3;
  wire derivative1__274_n_4;
  wire derivative1__274_n_5;
  wire derivative1__274_n_6;
  wire derivative1__274_n_7;
  wire derivative1__275_n_0;
  wire derivative1__275_n_1;
  wire derivative1__275_n_2;
  wire derivative1__275_n_3;
  wire derivative1__275_n_4;
  wire derivative1__275_n_5;
  wire derivative1__275_n_6;
  wire derivative1__275_n_7;
  wire derivative1__276_n_0;
  wire derivative1__276_n_1;
  wire derivative1__276_n_2;
  wire derivative1__276_n_3;
  wire derivative1__276_n_4;
  wire derivative1__276_n_5;
  wire derivative1__276_n_6;
  wire derivative1__276_n_7;
  wire derivative1__277_n_3;
  wire derivative1__277_n_7;
  wire derivative1__278_n_0;
  wire derivative1__278_n_1;
  wire derivative1__278_n_2;
  wire derivative1__278_n_3;
  wire derivative1__279_n_0;
  wire derivative1__279_n_1;
  wire derivative1__279_n_2;
  wire derivative1__279_n_3;
  wire derivative1__27_n_0;
  wire derivative1__27_n_1;
  wire derivative1__27_n_2;
  wire derivative1__27_n_3;
  wire derivative1__27_n_4;
  wire derivative1__27_n_5;
  wire derivative1__27_n_6;
  wire derivative1__27_n_7;
  wire derivative1__280_n_0;
  wire derivative1__280_n_1;
  wire derivative1__280_n_2;
  wire derivative1__280_n_3;
  wire derivative1__281_n_0;
  wire derivative1__281_n_1;
  wire derivative1__281_n_2;
  wire derivative1__281_n_3;
  wire derivative1__282_n_0;
  wire derivative1__282_n_1;
  wire derivative1__282_n_2;
  wire derivative1__282_n_3;
  wire derivative1__283_n_0;
  wire derivative1__283_n_1;
  wire derivative1__283_n_2;
  wire derivative1__283_n_3;
  wire derivative1__284_n_0;
  wire derivative1__284_n_1;
  wire derivative1__284_n_2;
  wire derivative1__284_n_3;
  wire derivative1__285_n_0;
  wire derivative1__285_n_1;
  wire derivative1__285_n_2;
  wire derivative1__285_n_3;
  wire [31:0]derivative1__287;
  wire derivative1__28_n_0;
  wire derivative1__28_n_1;
  wire derivative1__28_n_2;
  wire derivative1__28_n_3;
  wire derivative1__28_n_4;
  wire derivative1__28_n_5;
  wire derivative1__28_n_6;
  wire derivative1__28_n_7;
  wire derivative1__29_n_0;
  wire derivative1__29_n_1;
  wire derivative1__29_n_2;
  wire derivative1__29_n_3;
  wire derivative1__29_n_4;
  wire derivative1__29_n_5;
  wire derivative1__29_n_6;
  wire derivative1__29_n_7;
  wire derivative1__2_n_0;
  wire derivative1__2_n_1;
  wire derivative1__2_n_2;
  wire derivative1__2_n_3;
  wire derivative1__2_n_4;
  wire derivative1__2_n_5;
  wire derivative1__2_n_6;
  wire derivative1__2_n_7;
  wire derivative1__30_n_0;
  wire derivative1__30_n_1;
  wire derivative1__30_n_2;
  wire derivative1__30_n_3;
  wire derivative1__30_n_4;
  wire derivative1__30_n_5;
  wire derivative1__30_n_6;
  wire derivative1__30_n_7;
  wire derivative1__31_n_0;
  wire derivative1__31_n_1;
  wire derivative1__31_n_2;
  wire derivative1__31_n_3;
  wire derivative1__31_n_4;
  wire derivative1__31_n_5;
  wire derivative1__31_n_6;
  wire derivative1__31_n_7;
  wire derivative1__32_n_0;
  wire derivative1__32_n_1;
  wire derivative1__32_n_2;
  wire derivative1__32_n_3;
  wire derivative1__32_n_4;
  wire derivative1__32_n_5;
  wire derivative1__32_n_6;
  wire derivative1__32_n_7;
  wire derivative1__33_n_0;
  wire derivative1__33_n_1;
  wire derivative1__33_n_2;
  wire derivative1__33_n_3;
  wire derivative1__33_n_4;
  wire derivative1__33_n_5;
  wire derivative1__33_n_6;
  wire derivative1__33_n_7;
  wire derivative1__34_n_3;
  wire derivative1__34_n_7;
  wire derivative1__35_n_0;
  wire derivative1__35_n_1;
  wire derivative1__35_n_2;
  wire derivative1__35_n_3;
  wire derivative1__35_n_4;
  wire derivative1__35_n_5;
  wire derivative1__35_n_6;
  wire derivative1__36_n_0;
  wire derivative1__36_n_1;
  wire derivative1__36_n_2;
  wire derivative1__36_n_3;
  wire derivative1__36_n_4;
  wire derivative1__36_n_5;
  wire derivative1__36_n_6;
  wire derivative1__36_n_7;
  wire derivative1__37_n_0;
  wire derivative1__37_n_1;
  wire derivative1__37_n_2;
  wire derivative1__37_n_3;
  wire derivative1__37_n_4;
  wire derivative1__37_n_5;
  wire derivative1__37_n_6;
  wire derivative1__37_n_7;
  wire derivative1__38_n_0;
  wire derivative1__38_n_1;
  wire derivative1__38_n_2;
  wire derivative1__38_n_3;
  wire derivative1__38_n_4;
  wire derivative1__38_n_5;
  wire derivative1__38_n_6;
  wire derivative1__38_n_7;
  wire derivative1__39_n_0;
  wire derivative1__39_n_1;
  wire derivative1__39_n_2;
  wire derivative1__39_n_3;
  wire derivative1__39_n_4;
  wire derivative1__39_n_5;
  wire derivative1__39_n_6;
  wire derivative1__39_n_7;
  wire derivative1__3_n_0;
  wire derivative1__3_n_1;
  wire derivative1__3_n_2;
  wire derivative1__3_n_3;
  wire derivative1__3_n_4;
  wire derivative1__3_n_5;
  wire derivative1__3_n_6;
  wire derivative1__3_n_7;
  wire derivative1__40_n_0;
  wire derivative1__40_n_1;
  wire derivative1__40_n_2;
  wire derivative1__40_n_3;
  wire derivative1__40_n_4;
  wire derivative1__40_n_5;
  wire derivative1__40_n_6;
  wire derivative1__40_n_7;
  wire derivative1__41_n_0;
  wire derivative1__41_n_1;
  wire derivative1__41_n_2;
  wire derivative1__41_n_3;
  wire derivative1__41_n_4;
  wire derivative1__41_n_5;
  wire derivative1__41_n_6;
  wire derivative1__41_n_7;
  wire derivative1__42_n_0;
  wire derivative1__42_n_1;
  wire derivative1__42_n_2;
  wire derivative1__42_n_3;
  wire derivative1__42_n_4;
  wire derivative1__42_n_5;
  wire derivative1__42_n_6;
  wire derivative1__42_n_7;
  wire derivative1__43_n_3;
  wire derivative1__43_n_7;
  wire derivative1__44_n_0;
  wire derivative1__44_n_1;
  wire derivative1__44_n_2;
  wire derivative1__44_n_3;
  wire derivative1__44_n_4;
  wire derivative1__44_n_5;
  wire derivative1__44_n_6;
  wire derivative1__45_n_0;
  wire derivative1__45_n_1;
  wire derivative1__45_n_2;
  wire derivative1__45_n_3;
  wire derivative1__45_n_4;
  wire derivative1__45_n_5;
  wire derivative1__45_n_6;
  wire derivative1__45_n_7;
  wire derivative1__46_n_0;
  wire derivative1__46_n_1;
  wire derivative1__46_n_2;
  wire derivative1__46_n_3;
  wire derivative1__46_n_4;
  wire derivative1__46_n_5;
  wire derivative1__46_n_6;
  wire derivative1__46_n_7;
  wire derivative1__47_n_0;
  wire derivative1__47_n_1;
  wire derivative1__47_n_2;
  wire derivative1__47_n_3;
  wire derivative1__47_n_4;
  wire derivative1__47_n_5;
  wire derivative1__47_n_6;
  wire derivative1__47_n_7;
  wire derivative1__48_n_0;
  wire derivative1__48_n_1;
  wire derivative1__48_n_2;
  wire derivative1__48_n_3;
  wire derivative1__48_n_4;
  wire derivative1__48_n_5;
  wire derivative1__48_n_6;
  wire derivative1__48_n_7;
  wire derivative1__49_n_0;
  wire derivative1__49_n_1;
  wire derivative1__49_n_2;
  wire derivative1__49_n_3;
  wire derivative1__49_n_4;
  wire derivative1__49_n_5;
  wire derivative1__49_n_6;
  wire derivative1__49_n_7;
  wire derivative1__4_n_0;
  wire derivative1__4_n_1;
  wire derivative1__4_n_2;
  wire derivative1__4_n_3;
  wire derivative1__4_n_4;
  wire derivative1__4_n_5;
  wire derivative1__4_n_6;
  wire derivative1__4_n_7;
  wire derivative1__50_n_0;
  wire derivative1__50_n_1;
  wire derivative1__50_n_2;
  wire derivative1__50_n_3;
  wire derivative1__50_n_4;
  wire derivative1__50_n_5;
  wire derivative1__50_n_6;
  wire derivative1__50_n_7;
  wire derivative1__51_n_0;
  wire derivative1__51_n_1;
  wire derivative1__51_n_2;
  wire derivative1__51_n_3;
  wire derivative1__51_n_4;
  wire derivative1__51_n_5;
  wire derivative1__51_n_6;
  wire derivative1__51_n_7;
  wire derivative1__52_n_3;
  wire derivative1__52_n_7;
  wire derivative1__53_n_0;
  wire derivative1__53_n_1;
  wire derivative1__53_n_2;
  wire derivative1__53_n_3;
  wire derivative1__53_n_4;
  wire derivative1__53_n_5;
  wire derivative1__53_n_6;
  wire derivative1__54_n_0;
  wire derivative1__54_n_1;
  wire derivative1__54_n_2;
  wire derivative1__54_n_3;
  wire derivative1__54_n_4;
  wire derivative1__54_n_5;
  wire derivative1__54_n_6;
  wire derivative1__54_n_7;
  wire derivative1__55_n_0;
  wire derivative1__55_n_1;
  wire derivative1__55_n_2;
  wire derivative1__55_n_3;
  wire derivative1__55_n_4;
  wire derivative1__55_n_5;
  wire derivative1__55_n_6;
  wire derivative1__55_n_7;
  wire derivative1__56_n_0;
  wire derivative1__56_n_1;
  wire derivative1__56_n_2;
  wire derivative1__56_n_3;
  wire derivative1__56_n_4;
  wire derivative1__56_n_5;
  wire derivative1__56_n_6;
  wire derivative1__56_n_7;
  wire derivative1__57_n_0;
  wire derivative1__57_n_1;
  wire derivative1__57_n_2;
  wire derivative1__57_n_3;
  wire derivative1__57_n_4;
  wire derivative1__57_n_5;
  wire derivative1__57_n_6;
  wire derivative1__57_n_7;
  wire derivative1__58_n_0;
  wire derivative1__58_n_1;
  wire derivative1__58_n_2;
  wire derivative1__58_n_3;
  wire derivative1__58_n_4;
  wire derivative1__58_n_5;
  wire derivative1__58_n_6;
  wire derivative1__58_n_7;
  wire derivative1__59_n_0;
  wire derivative1__59_n_1;
  wire derivative1__59_n_2;
  wire derivative1__59_n_3;
  wire derivative1__59_n_4;
  wire derivative1__59_n_5;
  wire derivative1__59_n_6;
  wire derivative1__59_n_7;
  wire derivative1__5_n_0;
  wire derivative1__5_n_1;
  wire derivative1__5_n_2;
  wire derivative1__5_n_3;
  wire derivative1__5_n_4;
  wire derivative1__5_n_5;
  wire derivative1__5_n_6;
  wire derivative1__5_n_7;
  wire derivative1__60_n_0;
  wire derivative1__60_n_1;
  wire derivative1__60_n_2;
  wire derivative1__60_n_3;
  wire derivative1__60_n_4;
  wire derivative1__60_n_5;
  wire derivative1__60_n_6;
  wire derivative1__60_n_7;
  wire derivative1__61_n_3;
  wire derivative1__61_n_7;
  wire derivative1__62_n_0;
  wire derivative1__62_n_1;
  wire derivative1__62_n_2;
  wire derivative1__62_n_3;
  wire derivative1__62_n_4;
  wire derivative1__62_n_5;
  wire derivative1__62_n_6;
  wire derivative1__63_n_0;
  wire derivative1__63_n_1;
  wire derivative1__63_n_2;
  wire derivative1__63_n_3;
  wire derivative1__63_n_4;
  wire derivative1__63_n_5;
  wire derivative1__63_n_6;
  wire derivative1__63_n_7;
  wire derivative1__64_n_0;
  wire derivative1__64_n_1;
  wire derivative1__64_n_2;
  wire derivative1__64_n_3;
  wire derivative1__64_n_4;
  wire derivative1__64_n_5;
  wire derivative1__64_n_6;
  wire derivative1__64_n_7;
  wire derivative1__65_n_0;
  wire derivative1__65_n_1;
  wire derivative1__65_n_2;
  wire derivative1__65_n_3;
  wire derivative1__65_n_4;
  wire derivative1__65_n_5;
  wire derivative1__65_n_6;
  wire derivative1__65_n_7;
  wire derivative1__66_n_0;
  wire derivative1__66_n_1;
  wire derivative1__66_n_2;
  wire derivative1__66_n_3;
  wire derivative1__66_n_4;
  wire derivative1__66_n_5;
  wire derivative1__66_n_6;
  wire derivative1__66_n_7;
  wire derivative1__67_n_0;
  wire derivative1__67_n_1;
  wire derivative1__67_n_2;
  wire derivative1__67_n_3;
  wire derivative1__67_n_4;
  wire derivative1__67_n_5;
  wire derivative1__67_n_6;
  wire derivative1__67_n_7;
  wire derivative1__68_n_0;
  wire derivative1__68_n_1;
  wire derivative1__68_n_2;
  wire derivative1__68_n_3;
  wire derivative1__68_n_4;
  wire derivative1__68_n_5;
  wire derivative1__68_n_6;
  wire derivative1__68_n_7;
  wire derivative1__69_n_0;
  wire derivative1__69_n_1;
  wire derivative1__69_n_2;
  wire derivative1__69_n_3;
  wire derivative1__69_n_4;
  wire derivative1__69_n_5;
  wire derivative1__69_n_6;
  wire derivative1__69_n_7;
  wire derivative1__6_n_0;
  wire derivative1__6_n_1;
  wire derivative1__6_n_2;
  wire derivative1__6_n_3;
  wire derivative1__6_n_4;
  wire derivative1__6_n_5;
  wire derivative1__6_n_6;
  wire derivative1__6_n_7;
  wire derivative1__70_n_3;
  wire derivative1__70_n_7;
  wire derivative1__71_n_0;
  wire derivative1__71_n_1;
  wire derivative1__71_n_2;
  wire derivative1__71_n_3;
  wire derivative1__71_n_4;
  wire derivative1__71_n_5;
  wire derivative1__71_n_6;
  wire derivative1__72_n_0;
  wire derivative1__72_n_1;
  wire derivative1__72_n_2;
  wire derivative1__72_n_3;
  wire derivative1__72_n_4;
  wire derivative1__72_n_5;
  wire derivative1__72_n_6;
  wire derivative1__72_n_7;
  wire derivative1__73_n_0;
  wire derivative1__73_n_1;
  wire derivative1__73_n_2;
  wire derivative1__73_n_3;
  wire derivative1__73_n_4;
  wire derivative1__73_n_5;
  wire derivative1__73_n_6;
  wire derivative1__73_n_7;
  wire derivative1__74_n_0;
  wire derivative1__74_n_1;
  wire derivative1__74_n_2;
  wire derivative1__74_n_3;
  wire derivative1__74_n_4;
  wire derivative1__74_n_5;
  wire derivative1__74_n_6;
  wire derivative1__74_n_7;
  wire derivative1__75_n_0;
  wire derivative1__75_n_1;
  wire derivative1__75_n_2;
  wire derivative1__75_n_3;
  wire derivative1__75_n_4;
  wire derivative1__75_n_5;
  wire derivative1__75_n_6;
  wire derivative1__75_n_7;
  wire derivative1__76_n_0;
  wire derivative1__76_n_1;
  wire derivative1__76_n_2;
  wire derivative1__76_n_3;
  wire derivative1__76_n_4;
  wire derivative1__76_n_5;
  wire derivative1__76_n_6;
  wire derivative1__76_n_7;
  wire derivative1__77_n_0;
  wire derivative1__77_n_1;
  wire derivative1__77_n_2;
  wire derivative1__77_n_3;
  wire derivative1__77_n_4;
  wire derivative1__77_n_5;
  wire derivative1__77_n_6;
  wire derivative1__77_n_7;
  wire derivative1__78_n_0;
  wire derivative1__78_n_1;
  wire derivative1__78_n_2;
  wire derivative1__78_n_3;
  wire derivative1__78_n_4;
  wire derivative1__78_n_5;
  wire derivative1__78_n_6;
  wire derivative1__78_n_7;
  wire derivative1__79_n_3;
  wire derivative1__79_n_7;
  wire derivative1__80_n_0;
  wire derivative1__80_n_1;
  wire derivative1__80_n_2;
  wire derivative1__80_n_3;
  wire derivative1__80_n_4;
  wire derivative1__80_n_5;
  wire derivative1__80_n_6;
  wire derivative1__81_n_0;
  wire derivative1__81_n_1;
  wire derivative1__81_n_2;
  wire derivative1__81_n_3;
  wire derivative1__81_n_4;
  wire derivative1__81_n_5;
  wire derivative1__81_n_6;
  wire derivative1__81_n_7;
  wire derivative1__82_n_0;
  wire derivative1__82_n_1;
  wire derivative1__82_n_2;
  wire derivative1__82_n_3;
  wire derivative1__82_n_4;
  wire derivative1__82_n_5;
  wire derivative1__82_n_6;
  wire derivative1__82_n_7;
  wire derivative1__83_n_0;
  wire derivative1__83_n_1;
  wire derivative1__83_n_2;
  wire derivative1__83_n_3;
  wire derivative1__83_n_4;
  wire derivative1__83_n_5;
  wire derivative1__83_n_6;
  wire derivative1__83_n_7;
  wire derivative1__84_n_0;
  wire derivative1__84_n_1;
  wire derivative1__84_n_2;
  wire derivative1__84_n_3;
  wire derivative1__84_n_4;
  wire derivative1__84_n_5;
  wire derivative1__84_n_6;
  wire derivative1__84_n_7;
  wire derivative1__85_n_0;
  wire derivative1__85_n_1;
  wire derivative1__85_n_2;
  wire derivative1__85_n_3;
  wire derivative1__85_n_4;
  wire derivative1__85_n_5;
  wire derivative1__85_n_6;
  wire derivative1__85_n_7;
  wire derivative1__86_n_0;
  wire derivative1__86_n_1;
  wire derivative1__86_n_2;
  wire derivative1__86_n_3;
  wire derivative1__86_n_4;
  wire derivative1__86_n_5;
  wire derivative1__86_n_6;
  wire derivative1__86_n_7;
  wire derivative1__87_n_0;
  wire derivative1__87_n_1;
  wire derivative1__87_n_2;
  wire derivative1__87_n_3;
  wire derivative1__87_n_4;
  wire derivative1__87_n_5;
  wire derivative1__87_n_6;
  wire derivative1__87_n_7;
  wire derivative1__88_n_3;
  wire derivative1__88_n_7;
  wire derivative1__89_n_0;
  wire derivative1__89_n_1;
  wire derivative1__89_n_2;
  wire derivative1__89_n_3;
  wire derivative1__89_n_4;
  wire derivative1__89_n_5;
  wire derivative1__89_n_6;
  wire derivative1__8_n_0;
  wire derivative1__8_n_1;
  wire derivative1__8_n_2;
  wire derivative1__8_n_3;
  wire derivative1__8_n_4;
  wire derivative1__8_n_5;
  wire derivative1__8_n_6;
  wire derivative1__90_n_0;
  wire derivative1__90_n_1;
  wire derivative1__90_n_2;
  wire derivative1__90_n_3;
  wire derivative1__90_n_4;
  wire derivative1__90_n_5;
  wire derivative1__90_n_6;
  wire derivative1__90_n_7;
  wire derivative1__91_n_0;
  wire derivative1__91_n_1;
  wire derivative1__91_n_2;
  wire derivative1__91_n_3;
  wire derivative1__91_n_4;
  wire derivative1__91_n_5;
  wire derivative1__91_n_6;
  wire derivative1__91_n_7;
  wire derivative1__92_n_0;
  wire derivative1__92_n_1;
  wire derivative1__92_n_2;
  wire derivative1__92_n_3;
  wire derivative1__92_n_4;
  wire derivative1__92_n_5;
  wire derivative1__92_n_6;
  wire derivative1__92_n_7;
  wire derivative1__93_n_0;
  wire derivative1__93_n_1;
  wire derivative1__93_n_2;
  wire derivative1__93_n_3;
  wire derivative1__93_n_4;
  wire derivative1__93_n_5;
  wire derivative1__93_n_6;
  wire derivative1__93_n_7;
  wire derivative1__94_n_0;
  wire derivative1__94_n_1;
  wire derivative1__94_n_2;
  wire derivative1__94_n_3;
  wire derivative1__94_n_4;
  wire derivative1__94_n_5;
  wire derivative1__94_n_6;
  wire derivative1__94_n_7;
  wire derivative1__95_n_0;
  wire derivative1__95_n_1;
  wire derivative1__95_n_2;
  wire derivative1__95_n_3;
  wire derivative1__95_n_4;
  wire derivative1__95_n_5;
  wire derivative1__95_n_6;
  wire derivative1__95_n_7;
  wire derivative1__96_n_0;
  wire derivative1__96_n_1;
  wire derivative1__96_n_2;
  wire derivative1__96_n_3;
  wire derivative1__96_n_4;
  wire derivative1__96_n_5;
  wire derivative1__96_n_6;
  wire derivative1__96_n_7;
  wire derivative1__97_n_3;
  wire derivative1__97_n_7;
  wire derivative1__98_n_0;
  wire derivative1__98_n_1;
  wire derivative1__98_n_2;
  wire derivative1__98_n_3;
  wire derivative1__98_n_4;
  wire derivative1__98_n_5;
  wire derivative1__98_n_6;
  wire derivative1__99_n_0;
  wire derivative1__99_n_1;
  wire derivative1__99_n_2;
  wire derivative1__99_n_3;
  wire derivative1__99_n_4;
  wire derivative1__99_n_5;
  wire derivative1__99_n_6;
  wire derivative1__99_n_7;
  wire derivative1__9_n_0;
  wire derivative1__9_n_1;
  wire derivative1__9_n_2;
  wire derivative1__9_n_3;
  wire derivative1__9_n_4;
  wire derivative1__9_n_5;
  wire derivative1__9_n_6;
  wire derivative1__9_n_7;
  wire derivative1_i_10__2_n_0;
  wire derivative1_i_10__3_n_0;
  wire derivative1_i_10__4_n_0;
  wire derivative1_i_10__5_n_0;
  wire derivative1_i_10__6_n_0;
  wire derivative1_i_10__7_n_0;
  wire derivative1_i_10_n_2;
  wire derivative1_i_10_n_3;
  wire derivative1_i_10_n_5;
  wire derivative1_i_10_n_6;
  wire derivative1_i_10_n_7;
  wire derivative1_i_11__0_n_0;
  wire derivative1_i_11__1_n_0;
  wire derivative1_i_11__2_n_0;
  wire derivative1_i_11__3_n_0;
  wire derivative1_i_11__4_n_0;
  wire derivative1_i_11__5_n_0;
  wire derivative1_i_11__6_n_0;
  wire derivative1_i_12__0_n_0;
  wire derivative1_i_12__1_n_0;
  wire derivative1_i_12__2_n_0;
  wire derivative1_i_12__3_n_0;
  wire derivative1_i_12__4_n_0;
  wire derivative1_i_12__5_n_0;
  wire derivative1_i_12__6_n_0;
  wire [0:0]derivative1_i_13_0;
  wire [0:0]derivative1_i_13_1;
  wire derivative1_i_13__0_n_0;
  wire derivative1_i_13__1_n_0;
  wire derivative1_i_13__2_n_0;
  wire derivative1_i_13__3_n_0;
  wire derivative1_i_13__4_n_0;
  wire derivative1_i_13__5_n_0;
  wire derivative1_i_13_n_0;
  wire derivative1_i_14_n_0;
  wire derivative1_i_15_n_0;
  wire derivative1_i_16_n_0;
  wire derivative1_i_17_n_0;
  wire derivative1_i_18_n_0;
  wire derivative1_i_1__0_n_0;
  wire derivative1_i_1__100_n_0;
  wire derivative1_i_1__101_n_0;
  wire derivative1_i_1__102_n_0;
  wire derivative1_i_1__103_n_0;
  wire derivative1_i_1__104_n_0;
  wire derivative1_i_1__105_n_0;
  wire derivative1_i_1__106_n_0;
  wire derivative1_i_1__107_n_0;
  wire derivative1_i_1__108_n_0;
  wire derivative1_i_1__109_n_0;
  wire derivative1_i_1__110_n_0;
  wire derivative1_i_1__111_n_0;
  wire derivative1_i_1__112_n_0;
  wire derivative1_i_1__113_n_0;
  wire derivative1_i_1__114_n_0;
  wire derivative1_i_1__115_n_0;
  wire derivative1_i_1__116_n_0;
  wire derivative1_i_1__117_n_0;
  wire derivative1_i_1__118_n_0;
  wire derivative1_i_1__119_n_0;
  wire derivative1_i_1__120_n_0;
  wire derivative1_i_1__121_n_0;
  wire derivative1_i_1__122_n_0;
  wire derivative1_i_1__123_n_0;
  wire derivative1_i_1__124_n_0;
  wire derivative1_i_1__125_n_0;
  wire derivative1_i_1__126_n_0;
  wire derivative1_i_1__127_n_0;
  wire derivative1_i_1__128_n_0;
  wire derivative1_i_1__129_n_0;
  wire derivative1_i_1__130_n_0;
  wire derivative1_i_1__131_n_0;
  wire derivative1_i_1__132_n_0;
  wire derivative1_i_1__133_n_0;
  wire derivative1_i_1__134_n_0;
  wire derivative1_i_1__135_n_0;
  wire derivative1_i_1__136_n_0;
  wire derivative1_i_1__137_n_0;
  wire derivative1_i_1__138_n_0;
  wire derivative1_i_1__139_n_0;
  wire derivative1_i_1__140_n_0;
  wire derivative1_i_1__141_n_0;
  wire derivative1_i_1__142_n_0;
  wire derivative1_i_1__143_n_0;
  wire derivative1_i_1__144_n_0;
  wire derivative1_i_1__145_n_0;
  wire derivative1_i_1__146_n_0;
  wire derivative1_i_1__147_n_0;
  wire derivative1_i_1__148_n_0;
  wire derivative1_i_1__149_n_0;
  wire derivative1_i_1__150_n_0;
  wire derivative1_i_1__151_n_0;
  wire derivative1_i_1__152_n_0;
  wire derivative1_i_1__153_n_0;
  wire derivative1_i_1__154_n_0;
  wire derivative1_i_1__155_n_0;
  wire derivative1_i_1__156_n_0;
  wire derivative1_i_1__157_n_0;
  wire derivative1_i_1__158_n_0;
  wire derivative1_i_1__159_n_0;
  wire derivative1_i_1__160_n_0;
  wire derivative1_i_1__161_n_0;
  wire derivative1_i_1__162_n_0;
  wire derivative1_i_1__163_n_0;
  wire derivative1_i_1__164_n_0;
  wire derivative1_i_1__165_n_0;
  wire derivative1_i_1__166_n_0;
  wire derivative1_i_1__167_n_0;
  wire derivative1_i_1__168_n_0;
  wire derivative1_i_1__169_n_0;
  wire derivative1_i_1__170_n_0;
  wire derivative1_i_1__171_n_0;
  wire derivative1_i_1__172_n_0;
  wire derivative1_i_1__173_n_0;
  wire derivative1_i_1__174_n_0;
  wire derivative1_i_1__175_n_0;
  wire derivative1_i_1__176_n_0;
  wire derivative1_i_1__177_n_0;
  wire derivative1_i_1__178_n_0;
  wire derivative1_i_1__179_n_0;
  wire derivative1_i_1__180_n_0;
  wire derivative1_i_1__181_n_0;
  wire derivative1_i_1__182_n_0;
  wire derivative1_i_1__183_n_0;
  wire derivative1_i_1__184_n_0;
  wire derivative1_i_1__185_n_0;
  wire derivative1_i_1__186_n_0;
  wire derivative1_i_1__187_n_0;
  wire derivative1_i_1__188_n_0;
  wire derivative1_i_1__189_n_0;
  wire derivative1_i_1__190_n_0;
  wire derivative1_i_1__191_n_0;
  wire derivative1_i_1__192_n_0;
  wire derivative1_i_1__193_n_0;
  wire derivative1_i_1__194_n_0;
  wire derivative1_i_1__195_n_0;
  wire derivative1_i_1__196_n_0;
  wire derivative1_i_1__197_n_0;
  wire derivative1_i_1__198_n_0;
  wire derivative1_i_1__199_n_0;
  wire derivative1_i_1__1_n_0;
  wire derivative1_i_1__200_n_0;
  wire derivative1_i_1__201_n_0;
  wire derivative1_i_1__202_n_0;
  wire derivative1_i_1__203_n_0;
  wire derivative1_i_1__204_n_0;
  wire derivative1_i_1__205_n_0;
  wire derivative1_i_1__206_n_0;
  wire derivative1_i_1__207_n_0;
  wire derivative1_i_1__208_n_0;
  wire derivative1_i_1__209_n_0;
  wire derivative1_i_1__210_n_0;
  wire derivative1_i_1__211_n_0;
  wire derivative1_i_1__212_n_0;
  wire derivative1_i_1__213_n_0;
  wire derivative1_i_1__214_n_0;
  wire derivative1_i_1__215_n_0;
  wire derivative1_i_1__216_n_0;
  wire derivative1_i_1__217_n_0;
  wire derivative1_i_1__218_n_0;
  wire derivative1_i_1__219_n_0;
  wire derivative1_i_1__220_n_0;
  wire derivative1_i_1__221_n_0;
  wire derivative1_i_1__222_n_0;
  wire derivative1_i_1__223_n_0;
  wire derivative1_i_1__224_n_0;
  wire derivative1_i_1__225_n_0;
  wire derivative1_i_1__226_n_0;
  wire derivative1_i_1__227_n_0;
  wire derivative1_i_1__228_n_0;
  wire derivative1_i_1__229_n_0;
  wire derivative1_i_1__230_n_0;
  wire derivative1_i_1__231_n_0;
  wire derivative1_i_1__232_n_0;
  wire derivative1_i_1__233_n_0;
  wire derivative1_i_1__234_n_0;
  wire derivative1_i_1__235_n_0;
  wire derivative1_i_1__236_n_0;
  wire derivative1_i_1__237_n_0;
  wire derivative1_i_1__238_n_0;
  wire derivative1_i_1__239_n_0;
  wire derivative1_i_1__240_n_0;
  wire derivative1_i_1__241_n_0;
  wire derivative1_i_1__242_n_0;
  wire derivative1_i_1__243_n_0;
  wire derivative1_i_1__244_n_0;
  wire derivative1_i_1__245_n_0;
  wire derivative1_i_1__246_n_0;
  wire derivative1_i_1__247_n_0;
  wire derivative1_i_1__248_n_0;
  wire derivative1_i_1__249_n_0;
  wire derivative1_i_1__250_n_0;
  wire derivative1_i_1__251_n_0;
  wire derivative1_i_1__252_n_0;
  wire derivative1_i_1__253_n_0;
  wire derivative1_i_1__254_n_0;
  wire derivative1_i_1__255_n_0;
  wire derivative1_i_1__256_n_0;
  wire derivative1_i_1__257_n_0;
  wire derivative1_i_1__258_n_0;
  wire derivative1_i_1__259_n_0;
  wire derivative1_i_1__260_n_0;
  wire derivative1_i_1__261_n_0;
  wire derivative1_i_1__262_n_0;
  wire derivative1_i_1__263_n_0;
  wire derivative1_i_1__264_n_0;
  wire derivative1_i_1__265_n_0;
  wire derivative1_i_1__266_n_0;
  wire derivative1_i_1__267_n_0;
  wire derivative1_i_1__268_n_0;
  wire derivative1_i_1__269_n_0;
  wire derivative1_i_1__270_n_0;
  wire derivative1_i_1__271_n_0;
  wire derivative1_i_1__272_n_0;
  wire derivative1_i_1__273_n_0;
  wire derivative1_i_1__274_n_0;
  wire derivative1_i_1__275_n_0;
  wire derivative1_i_1__276_n_0;
  wire derivative1_i_1__277_n_0;
  wire derivative1_i_1__278_n_0;
  wire derivative1_i_1__279_n_0;
  wire derivative1_i_1__280_n_0;
  wire derivative1_i_1__281_n_0;
  wire derivative1_i_1__282_n_0;
  wire derivative1_i_1__283_n_0;
  wire derivative1_i_1__284_n_0;
  wire derivative1_i_1__285_n_0;
  wire derivative1_i_1__2_n_0;
  wire derivative1_i_1__37_n_0;
  wire derivative1_i_1__38_n_0;
  wire derivative1_i_1__39_n_0;
  wire derivative1_i_1__3_n_0;
  wire derivative1_i_1__40_n_0;
  wire derivative1_i_1__41_n_0;
  wire derivative1_i_1__42_n_0;
  wire derivative1_i_1__43_n_0;
  wire derivative1_i_1__44_n_0;
  wire derivative1_i_1__45_n_0;
  wire derivative1_i_1__46_n_0;
  wire derivative1_i_1__47_n_0;
  wire derivative1_i_1__48_n_0;
  wire derivative1_i_1__49_n_0;
  wire derivative1_i_1__4_n_0;
  wire derivative1_i_1__50_n_0;
  wire derivative1_i_1__51_n_0;
  wire derivative1_i_1__52_n_0;
  wire derivative1_i_1__53_n_0;
  wire derivative1_i_1__54_n_0;
  wire derivative1_i_1__55_n_0;
  wire derivative1_i_1__56_n_0;
  wire derivative1_i_1__57_n_0;
  wire derivative1_i_1__58_n_0;
  wire derivative1_i_1__59_n_0;
  wire derivative1_i_1__5_n_0;
  wire derivative1_i_1__60_n_0;
  wire derivative1_i_1__61_n_0;
  wire derivative1_i_1__62_n_0;
  wire derivative1_i_1__63_n_0;
  wire derivative1_i_1__64_n_0;
  wire derivative1_i_1__65_n_0;
  wire derivative1_i_1__66_n_0;
  wire derivative1_i_1__67_n_0;
  wire derivative1_i_1__68_n_0;
  wire derivative1_i_1__69_n_0;
  wire derivative1_i_1__70_n_0;
  wire derivative1_i_1__71_n_0;
  wire derivative1_i_1__72_n_0;
  wire derivative1_i_1__73_n_0;
  wire derivative1_i_1__74_n_0;
  wire derivative1_i_1__75_n_0;
  wire derivative1_i_1__76_n_0;
  wire derivative1_i_1__77_n_0;
  wire derivative1_i_1__78_n_0;
  wire derivative1_i_1__79_n_0;
  wire derivative1_i_1__80_n_0;
  wire derivative1_i_1__81_n_0;
  wire derivative1_i_1__82_n_0;
  wire derivative1_i_1__83_n_0;
  wire derivative1_i_1__84_n_0;
  wire derivative1_i_1__85_n_0;
  wire derivative1_i_1__86_n_0;
  wire derivative1_i_1__87_n_0;
  wire derivative1_i_1__88_n_0;
  wire derivative1_i_1__89_n_0;
  wire derivative1_i_1__90_n_0;
  wire derivative1_i_1__91_n_0;
  wire derivative1_i_1__92_n_0;
  wire derivative1_i_1__93_n_0;
  wire derivative1_i_1__94_n_0;
  wire derivative1_i_1__95_n_0;
  wire derivative1_i_1__96_n_0;
  wire derivative1_i_1__97_n_0;
  wire derivative1_i_1__98_n_0;
  wire derivative1_i_1__99_n_0;
  wire derivative1_i_1_n_0;
  wire derivative1_i_2__0_n_0;
  wire derivative1_i_2__100_n_0;
  wire derivative1_i_2__101_n_0;
  wire derivative1_i_2__102_n_0;
  wire derivative1_i_2__103_n_0;
  wire derivative1_i_2__104_n_0;
  wire derivative1_i_2__105_n_0;
  wire derivative1_i_2__106_n_0;
  wire derivative1_i_2__107_n_0;
  wire derivative1_i_2__108_n_0;
  wire derivative1_i_2__109_n_0;
  wire derivative1_i_2__10_n_0;
  wire derivative1_i_2__110_n_0;
  wire derivative1_i_2__111_n_0;
  wire derivative1_i_2__112_n_0;
  wire derivative1_i_2__113_n_0;
  wire derivative1_i_2__114_n_0;
  wire derivative1_i_2__115_n_0;
  wire derivative1_i_2__116_n_0;
  wire derivative1_i_2__117_n_0;
  wire derivative1_i_2__118_n_0;
  wire derivative1_i_2__119_n_0;
  wire derivative1_i_2__11_n_0;
  wire derivative1_i_2__120_n_0;
  wire derivative1_i_2__121_n_0;
  wire derivative1_i_2__122_n_0;
  wire derivative1_i_2__123_n_0;
  wire derivative1_i_2__124_n_0;
  wire derivative1_i_2__125_n_0;
  wire derivative1_i_2__126_n_0;
  wire derivative1_i_2__127_n_0;
  wire derivative1_i_2__128_n_0;
  wire derivative1_i_2__129_n_0;
  wire derivative1_i_2__12_n_0;
  wire derivative1_i_2__130_n_0;
  wire derivative1_i_2__131_n_0;
  wire derivative1_i_2__132_n_0;
  wire derivative1_i_2__133_n_0;
  wire derivative1_i_2__134_n_0;
  wire derivative1_i_2__135_n_0;
  wire derivative1_i_2__136_n_0;
  wire derivative1_i_2__137_n_0;
  wire derivative1_i_2__138_n_0;
  wire derivative1_i_2__139_n_0;
  wire derivative1_i_2__13_n_0;
  wire derivative1_i_2__140_n_0;
  wire derivative1_i_2__141_n_0;
  wire derivative1_i_2__142_n_0;
  wire derivative1_i_2__143_n_0;
  wire derivative1_i_2__144_n_0;
  wire derivative1_i_2__145_n_0;
  wire derivative1_i_2__146_n_0;
  wire derivative1_i_2__147_n_0;
  wire derivative1_i_2__148_n_0;
  wire derivative1_i_2__149_n_0;
  wire derivative1_i_2__14_n_0;
  wire derivative1_i_2__150_n_0;
  wire derivative1_i_2__151_n_0;
  wire derivative1_i_2__152_n_0;
  wire derivative1_i_2__153_n_0;
  wire derivative1_i_2__154_n_0;
  wire derivative1_i_2__155_n_0;
  wire derivative1_i_2__156_n_0;
  wire derivative1_i_2__157_n_0;
  wire derivative1_i_2__158_n_0;
  wire derivative1_i_2__159_n_0;
  wire derivative1_i_2__15_n_0;
  wire derivative1_i_2__160_n_0;
  wire derivative1_i_2__161_n_0;
  wire derivative1_i_2__162_n_0;
  wire derivative1_i_2__163_n_0;
  wire derivative1_i_2__164_n_0;
  wire derivative1_i_2__165_n_0;
  wire derivative1_i_2__166_n_0;
  wire derivative1_i_2__167_n_0;
  wire derivative1_i_2__168_n_0;
  wire derivative1_i_2__169_n_0;
  wire derivative1_i_2__16_n_0;
  wire derivative1_i_2__170_n_0;
  wire derivative1_i_2__171_n_0;
  wire derivative1_i_2__172_n_0;
  wire derivative1_i_2__173_n_0;
  wire derivative1_i_2__174_n_0;
  wire derivative1_i_2__175_n_0;
  wire derivative1_i_2__176_n_0;
  wire derivative1_i_2__177_n_0;
  wire derivative1_i_2__178_n_0;
  wire derivative1_i_2__179_n_0;
  wire derivative1_i_2__17_n_0;
  wire derivative1_i_2__180_n_0;
  wire derivative1_i_2__181_n_0;
  wire derivative1_i_2__182_n_0;
  wire derivative1_i_2__183_n_0;
  wire derivative1_i_2__184_n_0;
  wire derivative1_i_2__185_n_0;
  wire derivative1_i_2__186_n_0;
  wire derivative1_i_2__187_n_0;
  wire derivative1_i_2__188_n_0;
  wire derivative1_i_2__189_n_0;
  wire derivative1_i_2__18_n_0;
  wire derivative1_i_2__190_n_0;
  wire derivative1_i_2__191_n_0;
  wire derivative1_i_2__192_n_0;
  wire derivative1_i_2__193_n_0;
  wire derivative1_i_2__194_n_0;
  wire derivative1_i_2__195_n_0;
  wire derivative1_i_2__196_n_0;
  wire derivative1_i_2__197_n_0;
  wire derivative1_i_2__198_n_0;
  wire derivative1_i_2__199_n_0;
  wire derivative1_i_2__19_n_0;
  wire derivative1_i_2__1_n_0;
  wire derivative1_i_2__200_n_0;
  wire derivative1_i_2__201_n_0;
  wire derivative1_i_2__202_n_0;
  wire derivative1_i_2__203_n_0;
  wire derivative1_i_2__204_n_0;
  wire derivative1_i_2__205_n_0;
  wire derivative1_i_2__206_n_0;
  wire derivative1_i_2__207_n_0;
  wire derivative1_i_2__208_n_0;
  wire derivative1_i_2__209_n_0;
  wire derivative1_i_2__20_n_0;
  wire derivative1_i_2__210_n_0;
  wire derivative1_i_2__211_n_0;
  wire derivative1_i_2__212_n_0;
  wire derivative1_i_2__213_n_0;
  wire derivative1_i_2__214_n_0;
  wire derivative1_i_2__215_n_0;
  wire derivative1_i_2__216_n_0;
  wire derivative1_i_2__217_n_0;
  wire derivative1_i_2__218_n_0;
  wire derivative1_i_2__219_n_0;
  wire derivative1_i_2__21_n_0;
  wire derivative1_i_2__220_n_0;
  wire derivative1_i_2__221_n_0;
  wire derivative1_i_2__222_n_0;
  wire derivative1_i_2__223_n_0;
  wire derivative1_i_2__224_n_0;
  wire derivative1_i_2__225_n_0;
  wire derivative1_i_2__226_n_0;
  wire derivative1_i_2__227_n_0;
  wire derivative1_i_2__228_n_0;
  wire derivative1_i_2__229_n_0;
  wire derivative1_i_2__22_n_0;
  wire derivative1_i_2__230_n_0;
  wire derivative1_i_2__231_n_0;
  wire derivative1_i_2__232_n_0;
  wire derivative1_i_2__233_n_0;
  wire derivative1_i_2__234_n_0;
  wire derivative1_i_2__235_n_0;
  wire derivative1_i_2__236_n_0;
  wire derivative1_i_2__237_n_0;
  wire derivative1_i_2__238_n_0;
  wire derivative1_i_2__239_n_0;
  wire derivative1_i_2__23_n_0;
  wire derivative1_i_2__240_n_0;
  wire derivative1_i_2__241_n_0;
  wire derivative1_i_2__242_n_0;
  wire derivative1_i_2__243_n_0;
  wire derivative1_i_2__244_n_0;
  wire derivative1_i_2__245_n_0;
  wire derivative1_i_2__246_n_0;
  wire derivative1_i_2__247_n_0;
  wire derivative1_i_2__248_n_0;
  wire derivative1_i_2__249_n_0;
  wire derivative1_i_2__24_n_0;
  wire derivative1_i_2__250_n_0;
  wire derivative1_i_2__251_n_0;
  wire derivative1_i_2__252_n_0;
  wire derivative1_i_2__253_n_0;
  wire derivative1_i_2__254_n_0;
  wire derivative1_i_2__255_n_0;
  wire derivative1_i_2__256_n_0;
  wire derivative1_i_2__257_n_0;
  wire derivative1_i_2__258_n_0;
  wire derivative1_i_2__259_n_0;
  wire derivative1_i_2__25_n_0;
  wire derivative1_i_2__260_n_0;
  wire derivative1_i_2__261_n_0;
  wire derivative1_i_2__262_n_0;
  wire derivative1_i_2__263_n_0;
  wire derivative1_i_2__264_n_0;
  wire derivative1_i_2__265_n_0;
  wire derivative1_i_2__266_n_0;
  wire derivative1_i_2__267_n_0;
  wire derivative1_i_2__268_n_0;
  wire derivative1_i_2__269_n_0;
  wire derivative1_i_2__26_n_0;
  wire derivative1_i_2__270_n_0;
  wire derivative1_i_2__271_n_0;
  wire derivative1_i_2__272_n_0;
  wire derivative1_i_2__273_n_0;
  wire derivative1_i_2__274_n_0;
  wire derivative1_i_2__275_n_0;
  wire derivative1_i_2__276_n_0;
  wire derivative1_i_2__277_n_0;
  wire derivative1_i_2__278_n_0;
  wire derivative1_i_2__279_n_0;
  wire derivative1_i_2__27_n_0;
  wire derivative1_i_2__280_n_0;
  wire derivative1_i_2__281_n_0;
  wire derivative1_i_2__282_n_0;
  wire derivative1_i_2__283_n_0;
  wire derivative1_i_2__284_n_0;
  wire derivative1_i_2__28_n_0;
  wire derivative1_i_2__29_n_0;
  wire derivative1_i_2__2_n_0;
  wire derivative1_i_2__30_n_0;
  wire derivative1_i_2__31_n_0;
  wire derivative1_i_2__32_n_0;
  wire derivative1_i_2__33_n_0;
  wire derivative1_i_2__34_n_0;
  wire derivative1_i_2__35_n_0;
  wire derivative1_i_2__36_n_0;
  wire derivative1_i_2__37_n_0;
  wire derivative1_i_2__38_n_0;
  wire derivative1_i_2__39_n_0;
  wire derivative1_i_2__3_n_0;
  wire derivative1_i_2__40_n_0;
  wire derivative1_i_2__41_n_0;
  wire derivative1_i_2__42_n_0;
  wire derivative1_i_2__43_n_0;
  wire derivative1_i_2__44_n_0;
  wire derivative1_i_2__45_n_0;
  wire derivative1_i_2__46_n_0;
  wire derivative1_i_2__47_n_0;
  wire derivative1_i_2__48_n_0;
  wire derivative1_i_2__49_n_0;
  wire derivative1_i_2__4_n_0;
  wire derivative1_i_2__50_n_0;
  wire derivative1_i_2__51_n_0;
  wire derivative1_i_2__52_n_0;
  wire derivative1_i_2__53_n_0;
  wire derivative1_i_2__54_n_0;
  wire derivative1_i_2__55_n_0;
  wire derivative1_i_2__56_n_0;
  wire derivative1_i_2__57_n_0;
  wire derivative1_i_2__58_n_0;
  wire derivative1_i_2__59_n_0;
  wire derivative1_i_2__5_n_0;
  wire derivative1_i_2__60_n_0;
  wire derivative1_i_2__61_n_0;
  wire derivative1_i_2__62_n_0;
  wire derivative1_i_2__63_n_0;
  wire derivative1_i_2__64_n_0;
  wire derivative1_i_2__65_n_0;
  wire derivative1_i_2__66_n_0;
  wire derivative1_i_2__67_n_0;
  wire derivative1_i_2__68_n_0;
  wire derivative1_i_2__69_n_0;
  wire derivative1_i_2__70_n_0;
  wire derivative1_i_2__71_n_0;
  wire derivative1_i_2__72_n_0;
  wire derivative1_i_2__73_n_0;
  wire derivative1_i_2__74_n_0;
  wire derivative1_i_2__75_n_0;
  wire derivative1_i_2__76_n_0;
  wire derivative1_i_2__77_n_0;
  wire derivative1_i_2__78_n_0;
  wire derivative1_i_2__79_n_0;
  wire derivative1_i_2__7_n_0;
  wire derivative1_i_2__80_n_0;
  wire derivative1_i_2__81_n_0;
  wire derivative1_i_2__82_n_0;
  wire derivative1_i_2__83_n_0;
  wire derivative1_i_2__84_n_0;
  wire derivative1_i_2__85_n_0;
  wire derivative1_i_2__86_n_0;
  wire derivative1_i_2__87_n_0;
  wire derivative1_i_2__88_n_0;
  wire derivative1_i_2__89_n_0;
  wire derivative1_i_2__8_n_0;
  wire derivative1_i_2__90_n_0;
  wire derivative1_i_2__91_n_0;
  wire derivative1_i_2__92_n_0;
  wire derivative1_i_2__93_n_0;
  wire derivative1_i_2__94_n_0;
  wire derivative1_i_2__95_n_0;
  wire derivative1_i_2__96_n_0;
  wire derivative1_i_2__97_n_0;
  wire derivative1_i_2__98_n_0;
  wire derivative1_i_2__99_n_0;
  wire derivative1_i_2__9_n_0;
  wire derivative1_i_2_n_0;
  wire derivative1_i_3__0_n_0;
  wire derivative1_i_3__100_n_0;
  wire derivative1_i_3__101_n_0;
  wire derivative1_i_3__102_n_0;
  wire derivative1_i_3__103_n_0;
  wire derivative1_i_3__104_n_0;
  wire derivative1_i_3__105_n_0;
  wire derivative1_i_3__106_n_0;
  wire derivative1_i_3__107_n_0;
  wire derivative1_i_3__108_n_0;
  wire derivative1_i_3__109_n_0;
  wire derivative1_i_3__10_n_0;
  wire derivative1_i_3__110_n_0;
  wire derivative1_i_3__111_n_0;
  wire derivative1_i_3__112_n_0;
  wire derivative1_i_3__113_n_0;
  wire derivative1_i_3__114_n_0;
  wire derivative1_i_3__115_n_0;
  wire derivative1_i_3__116_n_0;
  wire derivative1_i_3__117_n_0;
  wire derivative1_i_3__118_n_0;
  wire derivative1_i_3__119_n_0;
  wire derivative1_i_3__11_n_0;
  wire derivative1_i_3__120_n_0;
  wire derivative1_i_3__121_n_0;
  wire derivative1_i_3__122_n_0;
  wire derivative1_i_3__123_n_0;
  wire derivative1_i_3__124_n_0;
  wire derivative1_i_3__125_n_0;
  wire derivative1_i_3__126_n_0;
  wire derivative1_i_3__127_n_0;
  wire derivative1_i_3__128_n_0;
  wire derivative1_i_3__129_n_0;
  wire derivative1_i_3__12_n_0;
  wire derivative1_i_3__130_n_0;
  wire derivative1_i_3__131_n_0;
  wire derivative1_i_3__132_n_0;
  wire derivative1_i_3__133_n_0;
  wire derivative1_i_3__134_n_0;
  wire derivative1_i_3__135_n_0;
  wire derivative1_i_3__136_n_0;
  wire derivative1_i_3__137_n_0;
  wire derivative1_i_3__138_n_0;
  wire derivative1_i_3__139_n_0;
  wire derivative1_i_3__13_n_0;
  wire derivative1_i_3__140_n_0;
  wire derivative1_i_3__141_n_0;
  wire derivative1_i_3__142_n_0;
  wire derivative1_i_3__143_n_0;
  wire derivative1_i_3__144_n_0;
  wire derivative1_i_3__145_n_0;
  wire derivative1_i_3__146_n_0;
  wire derivative1_i_3__147_n_0;
  wire derivative1_i_3__148_n_0;
  wire derivative1_i_3__149_n_0;
  wire derivative1_i_3__14_n_0;
  wire derivative1_i_3__150_n_0;
  wire derivative1_i_3__151_n_0;
  wire derivative1_i_3__152_n_0;
  wire derivative1_i_3__153_n_0;
  wire derivative1_i_3__154_n_0;
  wire derivative1_i_3__155_n_0;
  wire derivative1_i_3__156_n_0;
  wire derivative1_i_3__157_n_0;
  wire derivative1_i_3__158_n_0;
  wire derivative1_i_3__159_n_0;
  wire derivative1_i_3__15_n_0;
  wire derivative1_i_3__160_n_0;
  wire derivative1_i_3__161_n_0;
  wire derivative1_i_3__162_n_0;
  wire derivative1_i_3__163_n_0;
  wire derivative1_i_3__164_n_0;
  wire derivative1_i_3__165_n_0;
  wire derivative1_i_3__166_n_0;
  wire derivative1_i_3__167_n_0;
  wire derivative1_i_3__168_n_0;
  wire derivative1_i_3__169_n_0;
  wire derivative1_i_3__16_n_0;
  wire derivative1_i_3__170_n_0;
  wire derivative1_i_3__171_n_0;
  wire derivative1_i_3__172_n_0;
  wire derivative1_i_3__173_n_0;
  wire derivative1_i_3__174_n_0;
  wire derivative1_i_3__175_n_0;
  wire derivative1_i_3__176_n_0;
  wire derivative1_i_3__177_n_0;
  wire derivative1_i_3__178_n_0;
  wire derivative1_i_3__179_n_0;
  wire derivative1_i_3__17_n_0;
  wire derivative1_i_3__180_n_0;
  wire derivative1_i_3__181_n_0;
  wire derivative1_i_3__182_n_0;
  wire derivative1_i_3__183_n_0;
  wire derivative1_i_3__184_n_0;
  wire derivative1_i_3__185_n_0;
  wire derivative1_i_3__186_n_0;
  wire derivative1_i_3__187_n_0;
  wire derivative1_i_3__188_n_0;
  wire derivative1_i_3__189_n_0;
  wire derivative1_i_3__18_n_0;
  wire derivative1_i_3__190_n_0;
  wire derivative1_i_3__191_n_0;
  wire derivative1_i_3__192_n_0;
  wire derivative1_i_3__193_n_0;
  wire derivative1_i_3__194_n_0;
  wire derivative1_i_3__195_n_0;
  wire derivative1_i_3__196_n_0;
  wire derivative1_i_3__197_n_0;
  wire derivative1_i_3__198_n_0;
  wire derivative1_i_3__199_n_0;
  wire derivative1_i_3__19_n_0;
  wire derivative1_i_3__1_n_0;
  wire derivative1_i_3__200_n_0;
  wire derivative1_i_3__201_n_0;
  wire derivative1_i_3__202_n_0;
  wire derivative1_i_3__203_n_0;
  wire derivative1_i_3__204_n_0;
  wire derivative1_i_3__205_n_0;
  wire derivative1_i_3__206_n_0;
  wire derivative1_i_3__207_n_0;
  wire derivative1_i_3__208_n_0;
  wire derivative1_i_3__209_n_0;
  wire derivative1_i_3__20_n_0;
  wire derivative1_i_3__210_n_0;
  wire derivative1_i_3__211_n_0;
  wire derivative1_i_3__212_n_0;
  wire derivative1_i_3__213_n_0;
  wire derivative1_i_3__214_n_0;
  wire derivative1_i_3__215_n_0;
  wire derivative1_i_3__216_n_0;
  wire derivative1_i_3__217_n_0;
  wire derivative1_i_3__218_n_0;
  wire derivative1_i_3__219_n_0;
  wire derivative1_i_3__21_n_0;
  wire derivative1_i_3__220_n_0;
  wire derivative1_i_3__221_n_0;
  wire derivative1_i_3__222_n_0;
  wire derivative1_i_3__223_n_0;
  wire derivative1_i_3__224_n_0;
  wire derivative1_i_3__225_n_0;
  wire derivative1_i_3__226_n_0;
  wire derivative1_i_3__227_n_0;
  wire derivative1_i_3__228_n_0;
  wire derivative1_i_3__229_n_0;
  wire derivative1_i_3__22_n_0;
  wire derivative1_i_3__230_n_0;
  wire derivative1_i_3__231_n_0;
  wire derivative1_i_3__232_n_0;
  wire derivative1_i_3__233_n_0;
  wire derivative1_i_3__234_n_0;
  wire derivative1_i_3__235_n_0;
  wire derivative1_i_3__236_n_0;
  wire derivative1_i_3__237_n_0;
  wire derivative1_i_3__238_n_0;
  wire derivative1_i_3__239_n_0;
  wire derivative1_i_3__23_n_0;
  wire derivative1_i_3__240_n_0;
  wire derivative1_i_3__241_n_0;
  wire derivative1_i_3__242_n_0;
  wire derivative1_i_3__243_n_0;
  wire derivative1_i_3__244_n_0;
  wire derivative1_i_3__245_n_0;
  wire derivative1_i_3__246_n_0;
  wire derivative1_i_3__247_n_0;
  wire derivative1_i_3__248_n_0;
  wire derivative1_i_3__249_n_0;
  wire derivative1_i_3__24_n_0;
  wire derivative1_i_3__250_n_0;
  wire derivative1_i_3__251_n_0;
  wire derivative1_i_3__252_n_0;
  wire derivative1_i_3__253_n_0;
  wire derivative1_i_3__254_n_0;
  wire derivative1_i_3__25_n_0;
  wire derivative1_i_3__26_n_0;
  wire derivative1_i_3__27_n_0;
  wire derivative1_i_3__28_n_0;
  wire derivative1_i_3__29_n_0;
  wire derivative1_i_3__2_n_0;
  wire derivative1_i_3__30_n_0;
  wire derivative1_i_3__31_n_0;
  wire derivative1_i_3__32_n_0;
  wire derivative1_i_3__33_n_0;
  wire derivative1_i_3__34_n_0;
  wire derivative1_i_3__35_n_0;
  wire derivative1_i_3__36_n_0;
  wire derivative1_i_3__37_n_0;
  wire derivative1_i_3__38_n_0;
  wire derivative1_i_3__39_n_0;
  wire derivative1_i_3__3_n_0;
  wire derivative1_i_3__40_n_0;
  wire derivative1_i_3__41_n_0;
  wire derivative1_i_3__42_n_0;
  wire derivative1_i_3__43_n_0;
  wire derivative1_i_3__44_n_0;
  wire derivative1_i_3__45_n_0;
  wire derivative1_i_3__46_n_0;
  wire derivative1_i_3__47_n_0;
  wire derivative1_i_3__48_n_0;
  wire derivative1_i_3__49_n_0;
  wire derivative1_i_3__4_n_0;
  wire derivative1_i_3__50_n_0;
  wire derivative1_i_3__51_n_0;
  wire derivative1_i_3__52_n_0;
  wire derivative1_i_3__53_n_0;
  wire derivative1_i_3__54_n_0;
  wire derivative1_i_3__55_n_0;
  wire derivative1_i_3__56_n_0;
  wire derivative1_i_3__57_n_0;
  wire derivative1_i_3__58_n_0;
  wire derivative1_i_3__59_n_0;
  wire [0:0]derivative1_i_3__5_0;
  wire derivative1_i_3__5_n_0;
  wire derivative1_i_3__60_n_0;
  wire derivative1_i_3__61_n_0;
  wire derivative1_i_3__62_n_0;
  wire derivative1_i_3__63_n_0;
  wire derivative1_i_3__64_n_0;
  wire derivative1_i_3__65_n_0;
  wire derivative1_i_3__66_n_0;
  wire derivative1_i_3__67_n_0;
  wire derivative1_i_3__68_n_0;
  wire derivative1_i_3__69_n_0;
  wire derivative1_i_3__70_n_0;
  wire derivative1_i_3__71_n_0;
  wire derivative1_i_3__72_n_0;
  wire derivative1_i_3__73_n_0;
  wire derivative1_i_3__74_n_0;
  wire derivative1_i_3__75_n_0;
  wire derivative1_i_3__76_n_0;
  wire derivative1_i_3__77_n_0;
  wire derivative1_i_3__78_n_0;
  wire derivative1_i_3__79_n_0;
  wire derivative1_i_3__7_n_0;
  wire derivative1_i_3__80_n_0;
  wire derivative1_i_3__81_n_0;
  wire derivative1_i_3__82_n_0;
  wire derivative1_i_3__83_n_0;
  wire derivative1_i_3__84_n_0;
  wire derivative1_i_3__85_n_0;
  wire derivative1_i_3__86_n_0;
  wire derivative1_i_3__87_n_0;
  wire derivative1_i_3__88_n_0;
  wire derivative1_i_3__89_n_0;
  wire derivative1_i_3__8_n_0;
  wire derivative1_i_3__90_n_0;
  wire derivative1_i_3__91_n_0;
  wire derivative1_i_3__92_n_0;
  wire derivative1_i_3__93_n_0;
  wire derivative1_i_3__94_n_0;
  wire derivative1_i_3__95_n_0;
  wire derivative1_i_3__96_n_0;
  wire derivative1_i_3__97_n_0;
  wire derivative1_i_3__98_n_0;
  wire derivative1_i_3__99_n_0;
  wire derivative1_i_3__9_n_0;
  wire derivative1_i_3_n_0;
  wire derivative1_i_4__0_n_0;
  wire derivative1_i_4__100_n_0;
  wire derivative1_i_4__101_n_0;
  wire derivative1_i_4__102_n_0;
  wire derivative1_i_4__103_n_0;
  wire derivative1_i_4__104_n_0;
  wire derivative1_i_4__105_n_0;
  wire derivative1_i_4__106_n_0;
  wire derivative1_i_4__107_n_0;
  wire derivative1_i_4__108_n_0;
  wire derivative1_i_4__109_n_0;
  wire derivative1_i_4__10_n_0;
  wire derivative1_i_4__110_n_0;
  wire derivative1_i_4__111_n_0;
  wire derivative1_i_4__112_n_0;
  wire derivative1_i_4__113_n_0;
  wire derivative1_i_4__114_n_0;
  wire derivative1_i_4__115_n_0;
  wire derivative1_i_4__116_n_0;
  wire derivative1_i_4__117_n_0;
  wire derivative1_i_4__118_n_0;
  wire derivative1_i_4__119_n_0;
  wire derivative1_i_4__11_n_0;
  wire derivative1_i_4__120_n_0;
  wire derivative1_i_4__121_n_0;
  wire derivative1_i_4__122_n_0;
  wire derivative1_i_4__123_n_0;
  wire derivative1_i_4__124_n_0;
  wire derivative1_i_4__125_n_0;
  wire derivative1_i_4__126_n_0;
  wire derivative1_i_4__127_n_0;
  wire derivative1_i_4__128_n_0;
  wire derivative1_i_4__129_n_0;
  wire derivative1_i_4__12_n_0;
  wire derivative1_i_4__130_n_0;
  wire derivative1_i_4__131_n_0;
  wire derivative1_i_4__132_n_0;
  wire derivative1_i_4__133_n_0;
  wire derivative1_i_4__134_n_0;
  wire derivative1_i_4__135_n_0;
  wire derivative1_i_4__136_n_0;
  wire derivative1_i_4__137_n_0;
  wire derivative1_i_4__138_n_0;
  wire derivative1_i_4__139_n_0;
  wire derivative1_i_4__13_n_0;
  wire derivative1_i_4__140_n_0;
  wire derivative1_i_4__141_n_0;
  wire derivative1_i_4__142_n_0;
  wire derivative1_i_4__143_n_0;
  wire derivative1_i_4__144_n_0;
  wire derivative1_i_4__145_n_0;
  wire derivative1_i_4__146_n_0;
  wire derivative1_i_4__147_n_0;
  wire derivative1_i_4__148_n_0;
  wire derivative1_i_4__149_n_0;
  wire derivative1_i_4__14_n_0;
  wire derivative1_i_4__150_n_0;
  wire derivative1_i_4__151_n_0;
  wire derivative1_i_4__152_n_0;
  wire derivative1_i_4__153_n_0;
  wire derivative1_i_4__154_n_0;
  wire derivative1_i_4__155_n_0;
  wire derivative1_i_4__156_n_0;
  wire derivative1_i_4__157_n_0;
  wire derivative1_i_4__158_n_0;
  wire derivative1_i_4__159_n_0;
  wire derivative1_i_4__15_n_0;
  wire derivative1_i_4__160_n_0;
  wire derivative1_i_4__161_n_0;
  wire derivative1_i_4__162_n_0;
  wire derivative1_i_4__163_n_0;
  wire derivative1_i_4__164_n_0;
  wire derivative1_i_4__165_n_0;
  wire derivative1_i_4__166_n_0;
  wire derivative1_i_4__167_n_0;
  wire derivative1_i_4__168_n_0;
  wire derivative1_i_4__169_n_0;
  wire derivative1_i_4__16_n_0;
  wire derivative1_i_4__170_n_0;
  wire derivative1_i_4__171_n_0;
  wire derivative1_i_4__172_n_0;
  wire derivative1_i_4__173_n_0;
  wire derivative1_i_4__174_n_0;
  wire derivative1_i_4__175_n_0;
  wire derivative1_i_4__176_n_0;
  wire derivative1_i_4__177_n_0;
  wire derivative1_i_4__178_n_0;
  wire derivative1_i_4__179_n_0;
  wire derivative1_i_4__17_n_0;
  wire derivative1_i_4__180_n_0;
  wire derivative1_i_4__181_n_0;
  wire derivative1_i_4__182_n_0;
  wire derivative1_i_4__183_n_0;
  wire derivative1_i_4__184_n_0;
  wire derivative1_i_4__185_n_0;
  wire derivative1_i_4__186_n_0;
  wire derivative1_i_4__187_n_0;
  wire derivative1_i_4__188_n_0;
  wire derivative1_i_4__189_n_0;
  wire derivative1_i_4__18_n_0;
  wire derivative1_i_4__190_n_0;
  wire derivative1_i_4__191_n_0;
  wire derivative1_i_4__192_n_0;
  wire derivative1_i_4__193_n_0;
  wire derivative1_i_4__194_n_0;
  wire derivative1_i_4__195_n_0;
  wire derivative1_i_4__196_n_0;
  wire derivative1_i_4__197_n_0;
  wire derivative1_i_4__198_n_0;
  wire derivative1_i_4__199_n_0;
  wire derivative1_i_4__19_n_0;
  wire derivative1_i_4__1_n_0;
  wire derivative1_i_4__200_n_0;
  wire derivative1_i_4__201_n_0;
  wire derivative1_i_4__202_n_0;
  wire derivative1_i_4__203_n_0;
  wire derivative1_i_4__204_n_0;
  wire derivative1_i_4__205_n_0;
  wire derivative1_i_4__206_n_0;
  wire derivative1_i_4__207_n_0;
  wire derivative1_i_4__208_n_0;
  wire derivative1_i_4__209_n_0;
  wire derivative1_i_4__20_n_0;
  wire derivative1_i_4__210_n_0;
  wire derivative1_i_4__211_n_0;
  wire derivative1_i_4__212_n_0;
  wire derivative1_i_4__213_n_0;
  wire derivative1_i_4__214_n_0;
  wire derivative1_i_4__215_n_0;
  wire derivative1_i_4__216_n_0;
  wire derivative1_i_4__217_n_0;
  wire derivative1_i_4__218_n_0;
  wire derivative1_i_4__219_n_0;
  wire derivative1_i_4__21_n_0;
  wire derivative1_i_4__220_n_0;
  wire derivative1_i_4__221_n_0;
  wire derivative1_i_4__222_n_0;
  wire derivative1_i_4__223_n_0;
  wire derivative1_i_4__224_n_0;
  wire derivative1_i_4__225_n_0;
  wire derivative1_i_4__226_n_0;
  wire derivative1_i_4__227_n_0;
  wire derivative1_i_4__228_n_0;
  wire derivative1_i_4__229_n_0;
  wire derivative1_i_4__22_n_0;
  wire derivative1_i_4__230_n_0;
  wire derivative1_i_4__231_n_0;
  wire derivative1_i_4__232_n_0;
  wire derivative1_i_4__233_n_0;
  wire derivative1_i_4__234_n_0;
  wire derivative1_i_4__235_n_0;
  wire derivative1_i_4__236_n_0;
  wire derivative1_i_4__237_n_0;
  wire derivative1_i_4__238_n_0;
  wire derivative1_i_4__239_n_0;
  wire derivative1_i_4__23_n_0;
  wire derivative1_i_4__240_n_0;
  wire derivative1_i_4__241_n_0;
  wire derivative1_i_4__242_n_0;
  wire derivative1_i_4__243_n_0;
  wire derivative1_i_4__244_n_0;
  wire derivative1_i_4__245_n_0;
  wire derivative1_i_4__246_n_0;
  wire derivative1_i_4__247_n_0;
  wire derivative1_i_4__248_n_0;
  wire derivative1_i_4__249_n_0;
  wire derivative1_i_4__24_n_0;
  wire derivative1_i_4__250_n_0;
  wire derivative1_i_4__251_n_0;
  wire derivative1_i_4__252_n_0;
  wire derivative1_i_4__253_n_0;
  wire derivative1_i_4__254_n_0;
  wire derivative1_i_4__25_n_0;
  wire derivative1_i_4__26_n_0;
  wire derivative1_i_4__27_n_0;
  wire derivative1_i_4__28_n_0;
  wire derivative1_i_4__29_n_0;
  wire derivative1_i_4__2_n_0;
  wire derivative1_i_4__30_n_0;
  wire derivative1_i_4__31_n_0;
  wire derivative1_i_4__32_n_0;
  wire derivative1_i_4__33_n_0;
  wire derivative1_i_4__34_n_0;
  wire derivative1_i_4__35_n_0;
  wire derivative1_i_4__36_n_0;
  wire derivative1_i_4__37_n_0;
  wire derivative1_i_4__38_n_0;
  wire derivative1_i_4__39_n_0;
  wire derivative1_i_4__3_n_0;
  wire derivative1_i_4__40_n_0;
  wire derivative1_i_4__41_n_0;
  wire derivative1_i_4__42_n_0;
  wire derivative1_i_4__43_n_0;
  wire derivative1_i_4__44_n_0;
  wire derivative1_i_4__45_n_0;
  wire derivative1_i_4__46_n_0;
  wire derivative1_i_4__47_n_0;
  wire derivative1_i_4__48_n_0;
  wire derivative1_i_4__49_n_0;
  wire derivative1_i_4__4_n_0;
  wire derivative1_i_4__50_n_0;
  wire derivative1_i_4__51_n_0;
  wire derivative1_i_4__52_n_0;
  wire derivative1_i_4__53_n_0;
  wire derivative1_i_4__54_n_0;
  wire derivative1_i_4__55_n_0;
  wire derivative1_i_4__56_n_0;
  wire derivative1_i_4__57_n_0;
  wire derivative1_i_4__58_n_0;
  wire derivative1_i_4__59_n_0;
  wire derivative1_i_4__60_n_0;
  wire derivative1_i_4__61_n_0;
  wire derivative1_i_4__62_n_0;
  wire derivative1_i_4__63_n_0;
  wire derivative1_i_4__64_n_0;
  wire derivative1_i_4__65_n_0;
  wire derivative1_i_4__66_n_0;
  wire derivative1_i_4__67_n_0;
  wire derivative1_i_4__68_n_0;
  wire derivative1_i_4__69_n_0;
  wire derivative1_i_4__70_n_0;
  wire derivative1_i_4__71_n_0;
  wire derivative1_i_4__72_n_0;
  wire derivative1_i_4__73_n_0;
  wire derivative1_i_4__74_n_0;
  wire derivative1_i_4__75_n_0;
  wire derivative1_i_4__76_n_0;
  wire derivative1_i_4__77_n_0;
  wire derivative1_i_4__78_n_0;
  wire derivative1_i_4__79_n_0;
  wire derivative1_i_4__7_n_0;
  wire derivative1_i_4__80_n_0;
  wire derivative1_i_4__81_n_0;
  wire derivative1_i_4__82_n_0;
  wire derivative1_i_4__83_n_0;
  wire derivative1_i_4__84_n_0;
  wire derivative1_i_4__85_n_0;
  wire derivative1_i_4__86_n_0;
  wire derivative1_i_4__87_n_0;
  wire derivative1_i_4__88_n_0;
  wire derivative1_i_4__89_n_0;
  wire derivative1_i_4__8_n_0;
  wire derivative1_i_4__90_n_0;
  wire derivative1_i_4__91_n_0;
  wire derivative1_i_4__92_n_0;
  wire derivative1_i_4__93_n_0;
  wire derivative1_i_4__94_n_0;
  wire derivative1_i_4__95_n_0;
  wire derivative1_i_4__96_n_0;
  wire derivative1_i_4__97_n_0;
  wire derivative1_i_4__98_n_0;
  wire derivative1_i_4__99_n_0;
  wire derivative1_i_4__9_n_0;
  wire derivative1_i_4_n_0;
  wire derivative1_i_5__0_n_0;
  wire derivative1_i_5__0_n_1;
  wire derivative1_i_5__0_n_2;
  wire derivative1_i_5__0_n_3;
  wire derivative1_i_5__0_n_4;
  wire derivative1_i_5__0_n_5;
  wire derivative1_i_5__0_n_6;
  wire derivative1_i_5__0_n_7;
  wire derivative1_i_5__10_n_0;
  wire derivative1_i_5__11_n_0;
  wire derivative1_i_5__12_n_0;
  wire derivative1_i_5__13_n_0;
  wire derivative1_i_5__14_n_0;
  wire derivative1_i_5__15_n_0;
  wire derivative1_i_5__16_n_0;
  wire derivative1_i_5__17_n_0;
  wire derivative1_i_5__18_n_0;
  wire derivative1_i_5__19_n_0;
  wire derivative1_i_5__1_n_0;
  wire derivative1_i_5__1_n_1;
  wire derivative1_i_5__1_n_2;
  wire derivative1_i_5__1_n_3;
  wire derivative1_i_5__1_n_4;
  wire derivative1_i_5__1_n_5;
  wire derivative1_i_5__1_n_6;
  wire derivative1_i_5__1_n_7;
  wire derivative1_i_5__20_n_0;
  wire derivative1_i_5__2_n_0;
  wire derivative1_i_5__2_n_1;
  wire derivative1_i_5__2_n_2;
  wire derivative1_i_5__2_n_3;
  wire derivative1_i_5__2_n_4;
  wire derivative1_i_5__2_n_5;
  wire derivative1_i_5__2_n_6;
  wire derivative1_i_5__2_n_7;
  wire derivative1_i_5__3_n_0;
  wire derivative1_i_5__3_n_1;
  wire derivative1_i_5__3_n_2;
  wire derivative1_i_5__3_n_3;
  wire derivative1_i_5__3_n_4;
  wire derivative1_i_5__3_n_5;
  wire derivative1_i_5__3_n_6;
  wire derivative1_i_5__3_n_7;
  wire derivative1_i_5__4_n_0;
  wire derivative1_i_5__4_n_1;
  wire derivative1_i_5__4_n_2;
  wire derivative1_i_5__4_n_3;
  wire derivative1_i_5__4_n_4;
  wire derivative1_i_5__4_n_5;
  wire derivative1_i_5__4_n_6;
  wire derivative1_i_5__4_n_7;
  wire derivative1_i_5__5_n_0;
  wire derivative1_i_5__5_n_1;
  wire derivative1_i_5__5_n_2;
  wire derivative1_i_5__5_n_3;
  wire derivative1_i_5__5_n_4;
  wire derivative1_i_5__5_n_5;
  wire derivative1_i_5__5_n_6;
  wire derivative1_i_5__5_n_7;
  wire derivative1_i_5__7_n_0;
  wire derivative1_i_5__8_n_0;
  wire derivative1_i_5__9_n_0;
  wire derivative1_i_5_n_0;
  wire derivative1_i_5_n_1;
  wire derivative1_i_5_n_2;
  wire derivative1_i_5_n_3;
  wire derivative1_i_5_n_4;
  wire derivative1_i_5_n_5;
  wire derivative1_i_5_n_6;
  wire derivative1_i_5_n_7;
  wire derivative1_i_6__0_n_0;
  wire derivative1_i_6__10_n_0;
  wire derivative1_i_6__11_n_0;
  wire derivative1_i_6__12_n_0;
  wire derivative1_i_6__13_n_0;
  wire derivative1_i_6__14_n_0;
  wire derivative1_i_6__15_n_0;
  wire derivative1_i_6__16_n_0;
  wire derivative1_i_6__17_n_0;
  wire derivative1_i_6__18_n_0;
  wire derivative1_i_6__19_n_0;
  wire derivative1_i_6__1_n_0;
  wire derivative1_i_6__20_n_0;
  wire derivative1_i_6__2_n_0;
  wire derivative1_i_6__3_n_0;
  wire derivative1_i_6__4_n_0;
  wire derivative1_i_6__5_n_0;
  wire derivative1_i_6__6_n_0;
  wire derivative1_i_6__7_n_0;
  wire derivative1_i_6__8_n_0;
  wire derivative1_i_6__9_n_0;
  wire derivative1_i_7__0_n_0;
  wire derivative1_i_7__10_n_0;
  wire derivative1_i_7__11_n_0;
  wire derivative1_i_7__12_n_0;
  wire derivative1_i_7__13_n_0;
  wire derivative1_i_7__14_n_0;
  wire derivative1_i_7__15_n_0;
  wire derivative1_i_7__16_n_0;
  wire derivative1_i_7__17_n_0;
  wire derivative1_i_7__18_n_0;
  wire derivative1_i_7__19_n_0;
  wire derivative1_i_7__1_n_0;
  wire derivative1_i_7__2_n_0;
  wire derivative1_i_7__3_n_0;
  wire derivative1_i_7__4_n_0;
  wire derivative1_i_7__5_n_0;
  wire derivative1_i_7__6_n_0;
  wire derivative1_i_7__7_n_0;
  wire derivative1_i_7__8_n_0;
  wire derivative1_i_7__9_n_0;
  wire derivative1_i_8__0_n_0;
  wire derivative1_i_8__10_n_0;
  wire derivative1_i_8__11_n_0;
  wire derivative1_i_8__12_n_0;
  wire derivative1_i_8__13_n_0;
  wire derivative1_i_8__14_n_0;
  wire derivative1_i_8__15_n_0;
  wire derivative1_i_8__16_n_0;
  wire derivative1_i_8__17_n_0;
  wire derivative1_i_8__18_n_0;
  wire derivative1_i_8__1_n_0;
  wire derivative1_i_8__20_n_0;
  wire derivative1_i_8__2_n_0;
  wire derivative1_i_8__3_n_0;
  wire derivative1_i_8__4_n_0;
  wire derivative1_i_8__5_n_0;
  wire derivative1_i_8__6_n_0;
  wire derivative1_i_8__7_n_0;
  wire derivative1_i_8__8_n_0;
  wire derivative1_i_8__9_n_0;
  wire derivative1_i_8_n_0;
  wire derivative1_i_9__0_n_0;
  wire derivative1_i_9__0_n_1;
  wire derivative1_i_9__0_n_2;
  wire derivative1_i_9__0_n_3;
  wire derivative1_i_9__0_n_4;
  wire derivative1_i_9__0_n_5;
  wire derivative1_i_9__0_n_6;
  wire derivative1_i_9__0_n_7;
  wire derivative1_i_9__10_n_0;
  wire derivative1_i_9__11_n_0;
  wire derivative1_i_9__12_n_0;
  wire derivative1_i_9__13_n_0;
  wire derivative1_i_9__1_n_0;
  wire derivative1_i_9__1_n_1;
  wire derivative1_i_9__1_n_2;
  wire derivative1_i_9__1_n_3;
  wire derivative1_i_9__1_n_4;
  wire derivative1_i_9__1_n_5;
  wire derivative1_i_9__1_n_6;
  wire derivative1_i_9__1_n_7;
  wire derivative1_i_9__2_n_0;
  wire derivative1_i_9__2_n_1;
  wire derivative1_i_9__2_n_2;
  wire derivative1_i_9__2_n_3;
  wire derivative1_i_9__2_n_4;
  wire derivative1_i_9__2_n_5;
  wire derivative1_i_9__2_n_6;
  wire derivative1_i_9__2_n_7;
  wire derivative1_i_9__3_n_0;
  wire derivative1_i_9__3_n_1;
  wire derivative1_i_9__3_n_2;
  wire derivative1_i_9__3_n_3;
  wire derivative1_i_9__3_n_4;
  wire derivative1_i_9__3_n_5;
  wire derivative1_i_9__3_n_6;
  wire derivative1_i_9__3_n_7;
  wire derivative1_i_9__4_n_0;
  wire derivative1_i_9__4_n_1;
  wire derivative1_i_9__4_n_2;
  wire derivative1_i_9__4_n_3;
  wire derivative1_i_9__4_n_4;
  wire derivative1_i_9__4_n_5;
  wire derivative1_i_9__4_n_6;
  wire derivative1_i_9__4_n_7;
  wire derivative1_i_9__5_n_1;
  wire derivative1_i_9__5_n_2;
  wire derivative1_i_9__5_n_3;
  wire derivative1_i_9__5_n_5;
  wire derivative1_i_9__5_n_6;
  wire derivative1_i_9__5_n_7;
  wire derivative1_i_9__7_n_0;
  wire derivative1_i_9__8_n_0;
  wire derivative1_i_9__9_n_0;
  wire derivative1_i_9_n_0;
  wire derivative1_i_9_n_1;
  wire derivative1_i_9_n_2;
  wire derivative1_i_9_n_3;
  wire derivative1_i_9_n_4;
  wire derivative1_i_9_n_5;
  wire derivative1_i_9_n_6;
  wire derivative1_i_9_n_7;
  wire derivative1_n_0;
  wire derivative1_n_1;
  wire derivative1_n_2;
  wire derivative1_n_3;
  wire derivative1_n_4;
  wire derivative1_n_5;
  wire derivative1_n_6;
  wire derivative1_n_7;
  wire [31:1]derivative20_in;
  wire [31:0]derivative4;
  wire derivative4_carry__0_i_1_n_0;
  wire derivative4_carry__0_i_2_n_0;
  wire derivative4_carry__0_i_3_n_0;
  wire derivative4_carry__0_i_4_n_0;
  wire derivative4_carry__0_n_0;
  wire derivative4_carry__0_n_1;
  wire derivative4_carry__0_n_2;
  wire derivative4_carry__0_n_3;
  wire derivative4_carry__1_i_1_n_0;
  wire derivative4_carry__1_i_2_n_0;
  wire derivative4_carry__1_i_3_n_0;
  wire derivative4_carry__1_i_4_n_0;
  wire derivative4_carry__1_n_0;
  wire derivative4_carry__1_n_1;
  wire derivative4_carry__1_n_2;
  wire derivative4_carry__1_n_3;
  wire derivative4_carry__2_i_1_n_0;
  wire derivative4_carry__2_i_2_n_0;
  wire derivative4_carry__2_i_3_n_0;
  wire derivative4_carry__2_i_4_n_0;
  wire derivative4_carry__2_n_0;
  wire derivative4_carry__2_n_1;
  wire derivative4_carry__2_n_2;
  wire derivative4_carry__2_n_3;
  wire derivative4_carry__3_i_1_n_0;
  wire derivative4_carry__3_i_2_n_0;
  wire derivative4_carry__3_i_3_n_0;
  wire derivative4_carry__3_i_4_n_0;
  wire derivative4_carry__3_n_0;
  wire derivative4_carry__3_n_1;
  wire derivative4_carry__3_n_2;
  wire derivative4_carry__3_n_3;
  wire derivative4_carry__4_i_1_n_0;
  wire derivative4_carry__4_i_2_n_0;
  wire derivative4_carry__4_i_3_n_0;
  wire derivative4_carry__4_i_4_n_0;
  wire derivative4_carry__4_n_0;
  wire derivative4_carry__4_n_1;
  wire derivative4_carry__4_n_2;
  wire derivative4_carry__4_n_3;
  wire derivative4_carry__5_i_1_n_0;
  wire derivative4_carry__5_i_2_n_0;
  wire derivative4_carry__5_i_3_n_0;
  wire derivative4_carry__5_i_4_n_0;
  wire derivative4_carry__5_n_0;
  wire derivative4_carry__5_n_1;
  wire derivative4_carry__5_n_2;
  wire derivative4_carry__5_n_3;
  wire derivative4_carry__6_i_1_n_0;
  wire derivative4_carry__6_i_2_n_0;
  wire derivative4_carry__6_i_3_n_0;
  wire derivative4_carry__6_i_4_n_0;
  wire derivative4_carry__6_n_1;
  wire derivative4_carry__6_n_2;
  wire derivative4_carry__6_n_3;
  wire derivative4_carry_i_1_n_0;
  wire derivative4_carry_i_2_n_0;
  wire derivative4_carry_i_3_n_0;
  wire derivative4_carry_i_4_n_0;
  wire derivative4_carry_n_0;
  wire derivative4_carry_n_1;
  wire derivative4_carry_n_2;
  wire derivative4_carry_n_3;
  wire [3:0]dt0;
  wire [27:0]dt00_in;
  wire dt0_carry__0_n_0;
  wire dt0_carry__0_n_1;
  wire dt0_carry__0_n_2;
  wire dt0_carry__0_n_3;
  wire dt0_carry__1_n_0;
  wire dt0_carry__1_n_1;
  wire dt0_carry__1_n_2;
  wire dt0_carry__1_n_3;
  wire dt0_carry__2_n_0;
  wire dt0_carry__2_n_1;
  wire dt0_carry__2_n_2;
  wire dt0_carry__2_n_3;
  wire dt0_carry__3_n_0;
  wire dt0_carry__3_n_1;
  wire dt0_carry__3_n_2;
  wire dt0_carry__3_n_3;
  wire dt0_carry__4_n_0;
  wire dt0_carry__4_n_1;
  wire dt0_carry__4_n_2;
  wire dt0_carry__4_n_3;
  wire dt0_carry__5_n_0;
  wire dt0_carry__5_n_1;
  wire dt0_carry__5_n_2;
  wire dt0_carry__5_n_3;
  wire dt0_carry__6_n_1;
  wire dt0_carry__6_n_2;
  wire dt0_carry__6_n_3;
  wire dt0_carry_n_0;
  wire dt0_carry_n_1;
  wire dt0_carry_n_2;
  wire dt0_carry_n_3;
  wire [3:0]dt1_carry__0_0;
  wire [3:0]dt1_carry__0_1;
  wire dt1_carry__0_n_0;
  wire dt1_carry__0_n_1;
  wire dt1_carry__0_n_2;
  wire dt1_carry__0_n_3;
  wire [3:0]dt1_carry__1_0;
  wire [3:0]dt1_carry__1_1;
  wire dt1_carry__1_n_0;
  wire dt1_carry__1_n_1;
  wire dt1_carry__1_n_2;
  wire dt1_carry__1_n_3;
  wire [3:0]dt1_carry__2_0;
  wire [3:0]dt1_carry__2_1;
  wire dt1_carry__2_n_1;
  wire dt1_carry__2_n_2;
  wire dt1_carry__2_n_3;
  wire dt1_carry_n_0;
  wire dt1_carry_n_1;
  wire dt1_carry_n_2;
  wire dt1_carry_n_3;
  wire [31:0]error;
  wire [31:25]error0;
  wire error0_carry__0_i_1_n_0;
  wire error0_carry__0_i_2_n_0;
  wire error0_carry__0_i_3_n_0;
  wire error0_carry__0_i_4_n_0;
  wire error0_carry__0_n_0;
  wire error0_carry__0_n_1;
  wire error0_carry__0_n_2;
  wire error0_carry__0_n_3;
  wire error0_carry__1_i_1_n_0;
  wire error0_carry__1_i_2_n_0;
  wire error0_carry__1_i_3_n_0;
  wire error0_carry__1_i_4_n_0;
  wire error0_carry__1_n_0;
  wire error0_carry__1_n_1;
  wire error0_carry__1_n_2;
  wire error0_carry__1_n_3;
  wire error0_carry__2_i_1_n_0;
  wire error0_carry__2_i_2_n_0;
  wire error0_carry__2_i_3_n_0;
  wire error0_carry__2_i_4_n_0;
  wire error0_carry__2_n_0;
  wire error0_carry__2_n_1;
  wire error0_carry__2_n_2;
  wire error0_carry__2_n_3;
  wire error0_carry__3_i_1_n_0;
  wire error0_carry__3_i_2_n_0;
  wire error0_carry__3_i_3_n_0;
  wire error0_carry__3_i_4_n_0;
  wire error0_carry__3_n_0;
  wire error0_carry__3_n_1;
  wire error0_carry__3_n_2;
  wire error0_carry__3_n_3;
  wire error0_carry__4_i_1_n_0;
  wire error0_carry__4_i_2_n_0;
  wire error0_carry__4_i_3_n_0;
  wire error0_carry__4_i_4_n_0;
  wire error0_carry__4_n_0;
  wire error0_carry__4_n_1;
  wire error0_carry__4_n_2;
  wire error0_carry__4_n_3;
  wire error0_carry__5_i_1_n_0;
  wire error0_carry__5_i_2_n_0;
  wire error0_carry__5_i_3_n_0;
  wire error0_carry__5_i_4_n_0;
  wire error0_carry__5_n_0;
  wire error0_carry__5_n_1;
  wire error0_carry__5_n_2;
  wire error0_carry__5_n_3;
  wire error0_carry__6_i_1_n_0;
  wire error0_carry__6_i_2_n_0;
  wire error0_carry__6_i_3_n_0;
  wire error0_carry__6_i_4_n_0;
  wire error0_carry__6_n_1;
  wire error0_carry__6_n_2;
  wire error0_carry__6_n_3;
  wire error0_carry_i_1_n_0;
  wire error0_carry_i_2_n_0;
  wire error0_carry_i_3_n_0;
  wire error0_carry_i_4_n_0;
  wire error0_carry_n_0;
  wire error0_carry_n_1;
  wire error0_carry_n_2;
  wire error0_carry_n_3;
  wire integral0_carry__0_n_0;
  wire integral0_carry__0_n_1;
  wire integral0_carry__0_n_2;
  wire integral0_carry__0_n_3;
  wire integral0_carry__1_n_0;
  wire integral0_carry__1_n_1;
  wire integral0_carry__1_n_2;
  wire integral0_carry__1_n_3;
  wire integral0_carry__2_n_0;
  wire integral0_carry__2_n_1;
  wire integral0_carry__2_n_2;
  wire integral0_carry__2_n_3;
  wire integral0_carry__3_n_0;
  wire integral0_carry__3_n_1;
  wire integral0_carry__3_n_2;
  wire integral0_carry__3_n_3;
  wire integral0_carry__4_n_0;
  wire integral0_carry__4_n_1;
  wire integral0_carry__4_n_2;
  wire integral0_carry__4_n_3;
  wire integral0_carry__5_n_0;
  wire integral0_carry__5_n_1;
  wire integral0_carry__5_n_2;
  wire integral0_carry__5_n_3;
  wire integral0_carry__6_n_1;
  wire integral0_carry__6_n_2;
  wire integral0_carry__6_n_3;
  wire integral0_carry_n_0;
  wire integral0_carry_n_1;
  wire integral0_carry_n_2;
  wire integral0_carry_n_3;
  wire [3:0]integral1__0_0;
  wire [3:0]integral1__0_1;
  wire [3:0]integral1__0_2;
  wire [3:0]integral1__0_3;
  wire [3:0]integral1__0_4;
  wire [3:0]integral1__0_5;
  wire integral1__0_n_106;
  wire integral1__0_n_107;
  wire integral1__0_n_108;
  wire integral1__0_n_109;
  wire integral1__0_n_110;
  wire integral1__0_n_111;
  wire integral1__0_n_112;
  wire integral1__0_n_113;
  wire integral1__0_n_114;
  wire integral1__0_n_115;
  wire integral1__0_n_116;
  wire integral1__0_n_117;
  wire integral1__0_n_118;
  wire integral1__0_n_119;
  wire integral1__0_n_120;
  wire integral1__0_n_121;
  wire integral1__0_n_122;
  wire integral1__0_n_123;
  wire integral1__0_n_124;
  wire integral1__0_n_125;
  wire integral1__0_n_126;
  wire integral1__0_n_127;
  wire integral1__0_n_128;
  wire integral1__0_n_129;
  wire integral1__0_n_130;
  wire integral1__0_n_131;
  wire integral1__0_n_132;
  wire integral1__0_n_133;
  wire integral1__0_n_134;
  wire integral1__0_n_135;
  wire integral1__0_n_136;
  wire integral1__0_n_137;
  wire integral1__0_n_138;
  wire integral1__0_n_139;
  wire integral1__0_n_140;
  wire integral1__0_n_141;
  wire integral1__0_n_142;
  wire integral1__0_n_143;
  wire integral1__0_n_144;
  wire integral1__0_n_145;
  wire integral1__0_n_146;
  wire integral1__0_n_147;
  wire integral1__0_n_148;
  wire integral1__0_n_149;
  wire integral1__0_n_150;
  wire integral1__0_n_151;
  wire integral1__0_n_152;
  wire integral1__0_n_153;
  wire integral1__0_n_58;
  wire integral1__0_n_59;
  wire integral1__0_n_60;
  wire integral1__0_n_61;
  wire integral1__0_n_62;
  wire integral1__0_n_63;
  wire integral1__0_n_64;
  wire integral1__0_n_65;
  wire integral1__0_n_66;
  wire integral1__0_n_67;
  wire integral1__0_n_68;
  wire integral1__0_n_69;
  wire integral1__0_n_70;
  wire integral1__0_n_71;
  wire integral1__0_n_72;
  wire integral1__0_n_73;
  wire integral1__0_n_74;
  wire integral1__0_n_75;
  wire integral1__0_n_76;
  wire integral1__0_n_77;
  wire integral1__0_n_78;
  wire integral1__0_n_79;
  wire integral1__0_n_80;
  wire integral1__0_n_81;
  wire integral1__0_n_82;
  wire integral1__0_n_83;
  wire integral1__0_n_84;
  wire integral1__0_n_85;
  wire integral1__0_n_86;
  wire integral1__0_n_87;
  wire integral1__0_n_88;
  wire integral1__0_n_89;
  wire [3:0]integral1__1_0;
  wire [3:0]integral1__1_1;
  wire [3:0]integral1__1_2;
  wire [3:0]integral1__1_3;
  wire [3:0]integral1__1_4;
  wire [3:0]integral1__1_5;
  wire [3:0]integral1__1_6;
  wire integral1__1_i_16_n_2;
  wire integral1__1_i_16_n_3;
  wire integral1__1_i_17_n_0;
  wire integral1__1_i_17_n_1;
  wire integral1__1_i_17_n_2;
  wire integral1__1_i_17_n_3;
  wire integral1__1_i_18_n_0;
  wire integral1__1_i_18_n_1;
  wire integral1__1_i_18_n_2;
  wire integral1__1_i_18_n_3;
  wire integral1__1_i_19_n_0;
  wire integral1__1_i_19_n_1;
  wire integral1__1_i_19_n_2;
  wire integral1__1_i_19_n_3;
  wire integral1__1_i_20_n_0;
  wire integral1__1_i_21_n_0;
  wire [2:0]integral1__1_i_22_0;
  wire integral1__1_i_22_n_0;
  wire integral1__1_i_23_n_0;
  wire integral1__1_i_24_n_0;
  wire integral1__1_i_25_n_0;
  wire integral1__1_i_26_n_0;
  wire integral1__1_i_27_n_0;
  wire integral1__1_i_28_n_0;
  wire integral1__1_i_29_n_0;
  wire [3:0]integral1__1_i_30_0;
  wire integral1__1_i_30_n_0;
  wire integral1__1_i_31_n_0;
  wire integral1__1_i_32_n_0;
  wire integral1__1_i_33_n_0;
  wire [3:0]integral1__1_i_34_0;
  wire integral1__1_i_34_n_0;
  wire integral1__1_n_100;
  wire integral1__1_n_101;
  wire integral1__1_n_102;
  wire integral1__1_n_103;
  wire integral1__1_n_104;
  wire integral1__1_n_105;
  wire integral1__1_n_58;
  wire integral1__1_n_59;
  wire integral1__1_n_60;
  wire integral1__1_n_61;
  wire integral1__1_n_62;
  wire integral1__1_n_63;
  wire integral1__1_n_64;
  wire integral1__1_n_65;
  wire integral1__1_n_66;
  wire integral1__1_n_67;
  wire integral1__1_n_68;
  wire integral1__1_n_69;
  wire integral1__1_n_70;
  wire integral1__1_n_71;
  wire integral1__1_n_72;
  wire integral1__1_n_73;
  wire integral1__1_n_74;
  wire integral1__1_n_75;
  wire integral1__1_n_76;
  wire integral1__1_n_77;
  wire integral1__1_n_78;
  wire integral1__1_n_79;
  wire integral1__1_n_80;
  wire integral1__1_n_81;
  wire integral1__1_n_82;
  wire integral1__1_n_83;
  wire integral1__1_n_84;
  wire integral1__1_n_85;
  wire integral1__1_n_86;
  wire integral1__1_n_87;
  wire integral1__1_n_88;
  wire integral1__1_n_89;
  wire integral1__1_n_90;
  wire integral1__1_n_91;
  wire integral1__1_n_92;
  wire integral1__1_n_93;
  wire integral1__1_n_94;
  wire integral1__1_n_95;
  wire integral1__1_n_96;
  wire integral1__1_n_97;
  wire integral1__1_n_98;
  wire integral1__1_n_99;
  wire integral1_carry__0_i_1_n_0;
  wire integral1_carry__0_i_2_n_0;
  wire integral1_carry__0_i_3_n_0;
  wire integral1_carry__0_i_4_n_0;
  wire integral1_carry__0_n_0;
  wire integral1_carry__0_n_1;
  wire integral1_carry__0_n_2;
  wire integral1_carry__0_n_3;
  wire integral1_carry__1_i_1_n_0;
  wire integral1_carry__1_i_2_n_0;
  wire integral1_carry__1_i_3_n_0;
  wire integral1_carry__1_i_4_n_0;
  wire integral1_carry__1_n_0;
  wire integral1_carry__1_n_1;
  wire integral1_carry__1_n_2;
  wire integral1_carry__1_n_3;
  wire integral1_carry__2_i_1_n_0;
  wire integral1_carry__2_i_2_n_0;
  wire integral1_carry__2_i_3_n_0;
  wire integral1_carry__2_i_4_n_0;
  wire integral1_carry__2_n_1;
  wire integral1_carry__2_n_2;
  wire integral1_carry__2_n_3;
  wire integral1_carry_i_1_n_0;
  wire integral1_carry_i_2_n_0;
  wire integral1_carry_i_3_n_0;
  wire integral1_carry_n_0;
  wire integral1_carry_n_1;
  wire integral1_carry_n_2;
  wire integral1_carry_n_3;
  wire integral1_i_18_n_0;
  wire integral1_i_18_n_1;
  wire integral1_i_18_n_2;
  wire integral1_i_18_n_3;
  wire integral1_i_19_n_0;
  wire integral1_i_19_n_1;
  wire integral1_i_19_n_2;
  wire integral1_i_19_n_3;
  wire integral1_i_20_n_0;
  wire integral1_i_20_n_1;
  wire integral1_i_20_n_2;
  wire integral1_i_20_n_3;
  wire integral1_i_21_n_0;
  wire integral1_i_21_n_1;
  wire integral1_i_21_n_2;
  wire integral1_i_21_n_3;
  wire integral1_i_22_n_0;
  wire integral1_i_23_n_0;
  wire integral1_i_24_n_0;
  wire [3:0]integral1_i_25_0;
  wire integral1_i_25_n_0;
  wire integral1_i_26_n_0;
  wire integral1_i_27_n_0;
  wire integral1_i_28_n_0;
  wire [3:0]integral1_i_29_0;
  wire integral1_i_29_n_0;
  wire integral1_i_30_n_0;
  wire integral1_i_31_n_0;
  wire integral1_i_32_n_0;
  wire [3:0]integral1_i_33_0;
  wire integral1_i_33_n_0;
  wire integral1_i_34_n_0;
  wire integral1_i_35_n_0;
  wire integral1_i_36_n_0;
  wire integral1_i_37_n_0;
  wire [3:0]integral1_i_38_0;
  wire integral1_i_38_n_0;
  wire integral1_n_100;
  wire integral1_n_101;
  wire integral1_n_102;
  wire integral1_n_103;
  wire integral1_n_104;
  wire integral1_n_105;
  wire integral1_n_106;
  wire integral1_n_107;
  wire integral1_n_108;
  wire integral1_n_109;
  wire integral1_n_110;
  wire integral1_n_111;
  wire integral1_n_112;
  wire integral1_n_113;
  wire integral1_n_114;
  wire integral1_n_115;
  wire integral1_n_116;
  wire integral1_n_117;
  wire integral1_n_118;
  wire integral1_n_119;
  wire integral1_n_120;
  wire integral1_n_121;
  wire integral1_n_122;
  wire integral1_n_123;
  wire integral1_n_124;
  wire integral1_n_125;
  wire integral1_n_126;
  wire integral1_n_127;
  wire integral1_n_128;
  wire integral1_n_129;
  wire integral1_n_130;
  wire integral1_n_131;
  wire integral1_n_132;
  wire integral1_n_133;
  wire integral1_n_134;
  wire integral1_n_135;
  wire integral1_n_136;
  wire integral1_n_137;
  wire integral1_n_138;
  wire integral1_n_139;
  wire integral1_n_140;
  wire integral1_n_141;
  wire integral1_n_142;
  wire integral1_n_143;
  wire integral1_n_144;
  wire integral1_n_145;
  wire integral1_n_146;
  wire integral1_n_147;
  wire integral1_n_148;
  wire integral1_n_149;
  wire integral1_n_150;
  wire integral1_n_151;
  wire integral1_n_152;
  wire integral1_n_153;
  wire integral1_n_58;
  wire integral1_n_59;
  wire integral1_n_60;
  wire integral1_n_61;
  wire integral1_n_62;
  wire integral1_n_63;
  wire integral1_n_64;
  wire integral1_n_65;
  wire integral1_n_66;
  wire integral1_n_67;
  wire integral1_n_68;
  wire integral1_n_69;
  wire integral1_n_70;
  wire integral1_n_71;
  wire integral1_n_72;
  wire integral1_n_73;
  wire integral1_n_74;
  wire integral1_n_75;
  wire integral1_n_76;
  wire integral1_n_77;
  wire integral1_n_78;
  wire integral1_n_79;
  wire integral1_n_80;
  wire integral1_n_81;
  wire integral1_n_82;
  wire integral1_n_83;
  wire integral1_n_84;
  wire integral1_n_85;
  wire integral1_n_86;
  wire integral1_n_87;
  wire integral1_n_88;
  wire integral1_n_89;
  wire integral1_n_90;
  wire integral1_n_91;
  wire integral1_n_92;
  wire integral1_n_93;
  wire integral1_n_94;
  wire integral1_n_95;
  wire integral1_n_96;
  wire integral1_n_97;
  wire integral1_n_98;
  wire integral1_n_99;
  wire [3:0]\integral_reg[11]_0 ;
  wire [3:0]\integral_reg[15]_0 ;
  wire [3:0]\integral_reg[19]_0 ;
  wire [3:0]\integral_reg[23]_0 ;
  wire [3:0]\integral_reg[27]_0 ;
  wire [31:0]\integral_reg[31]_0 ;
  wire [3:0]\integral_reg[31]_1 ;
  wire [3:0]\integral_reg[7]_0 ;
  wire new_target_angle_available_0;
  wire p_0_out;
  wire [30:0]prev_value_flip_flop_0_integral_out;
  wire ps_ready_0;
  wire [0:0]ps_ready_reg_0;
  wire ps_ready_reg_1;
  wire saved_target_angle;
  wire \saved_target_angle_reg_n_0_[0] ;
  wire \saved_target_angle_reg_n_0_[10] ;
  wire \saved_target_angle_reg_n_0_[11] ;
  wire \saved_target_angle_reg_n_0_[12] ;
  wire \saved_target_angle_reg_n_0_[13] ;
  wire \saved_target_angle_reg_n_0_[14] ;
  wire \saved_target_angle_reg_n_0_[15] ;
  wire \saved_target_angle_reg_n_0_[16] ;
  wire \saved_target_angle_reg_n_0_[17] ;
  wire \saved_target_angle_reg_n_0_[18] ;
  wire \saved_target_angle_reg_n_0_[19] ;
  wire \saved_target_angle_reg_n_0_[1] ;
  wire \saved_target_angle_reg_n_0_[20] ;
  wire \saved_target_angle_reg_n_0_[21] ;
  wire \saved_target_angle_reg_n_0_[22] ;
  wire \saved_target_angle_reg_n_0_[23] ;
  wire \saved_target_angle_reg_n_0_[24] ;
  wire \saved_target_angle_reg_n_0_[25] ;
  wire \saved_target_angle_reg_n_0_[26] ;
  wire \saved_target_angle_reg_n_0_[27] ;
  wire \saved_target_angle_reg_n_0_[28] ;
  wire \saved_target_angle_reg_n_0_[29] ;
  wire \saved_target_angle_reg_n_0_[2] ;
  wire \saved_target_angle_reg_n_0_[30] ;
  wire \saved_target_angle_reg_n_0_[31] ;
  wire \saved_target_angle_reg_n_0_[3] ;
  wire \saved_target_angle_reg_n_0_[4] ;
  wire \saved_target_angle_reg_n_0_[5] ;
  wire \saved_target_angle_reg_n_0_[6] ;
  wire \saved_target_angle_reg_n_0_[7] ;
  wire \saved_target_angle_reg_n_0_[8] ;
  wire \saved_target_angle_reg_n_0_[9] ;
  wire [27:0]sel0;
  wire sys_clk;
  wire [31:0]target_angle_0;
  wire [31:0]timestamp_new_0;
  wire [3:0]\timestamp_new_0[30] ;
  wire [31:0]\timestamp_saved_reg[31]_0 ;
  wire [3:3]NLW_d_term_interim_reg_i_3_CO_UNCONNECTED;
  wire [3:2]NLW_derivative1__106_CO_UNCONNECTED;
  wire [3:1]NLW_derivative1__106_O_UNCONNECTED;
  wire [0:0]NLW_derivative1__107_O_UNCONNECTED;
  wire [3:2]NLW_derivative1__115_CO_UNCONNECTED;
  wire [3:1]NLW_derivative1__115_O_UNCONNECTED;
  wire [0:0]NLW_derivative1__116_O_UNCONNECTED;
  wire [3:2]NLW_derivative1__124_CO_UNCONNECTED;
  wire [3:1]NLW_derivative1__124_O_UNCONNECTED;
  wire [0:0]NLW_derivative1__125_O_UNCONNECTED;
  wire [3:2]NLW_derivative1__133_CO_UNCONNECTED;
  wire [3:1]NLW_derivative1__133_O_UNCONNECTED;
  wire [0:0]NLW_derivative1__134_O_UNCONNECTED;
  wire [3:2]NLW_derivative1__142_CO_UNCONNECTED;
  wire [3:1]NLW_derivative1__142_O_UNCONNECTED;
  wire [0:0]NLW_derivative1__143_O_UNCONNECTED;
  wire [3:2]NLW_derivative1__151_CO_UNCONNECTED;
  wire [3:1]NLW_derivative1__151_O_UNCONNECTED;
  wire [0:0]NLW_derivative1__152_O_UNCONNECTED;
  wire [3:2]NLW_derivative1__16_CO_UNCONNECTED;
  wire [3:1]NLW_derivative1__16_O_UNCONNECTED;
  wire [3:2]NLW_derivative1__160_CO_UNCONNECTED;
  wire [3:1]NLW_derivative1__160_O_UNCONNECTED;
  wire [0:0]NLW_derivative1__161_O_UNCONNECTED;
  wire [3:2]NLW_derivative1__169_CO_UNCONNECTED;
  wire [3:1]NLW_derivative1__169_O_UNCONNECTED;
  wire [0:0]NLW_derivative1__17_O_UNCONNECTED;
  wire [0:0]NLW_derivative1__170_O_UNCONNECTED;
  wire [3:2]NLW_derivative1__178_CO_UNCONNECTED;
  wire [3:1]NLW_derivative1__178_O_UNCONNECTED;
  wire [0:0]NLW_derivative1__179_O_UNCONNECTED;
  wire [3:2]NLW_derivative1__187_CO_UNCONNECTED;
  wire [3:1]NLW_derivative1__187_O_UNCONNECTED;
  wire [0:0]NLW_derivative1__188_O_UNCONNECTED;
  wire [3:2]NLW_derivative1__196_CO_UNCONNECTED;
  wire [3:1]NLW_derivative1__196_O_UNCONNECTED;
  wire [0:0]NLW_derivative1__197_O_UNCONNECTED;
  wire [3:2]NLW_derivative1__205_CO_UNCONNECTED;
  wire [3:1]NLW_derivative1__205_O_UNCONNECTED;
  wire [0:0]NLW_derivative1__206_O_UNCONNECTED;
  wire [3:2]NLW_derivative1__214_CO_UNCONNECTED;
  wire [3:1]NLW_derivative1__214_O_UNCONNECTED;
  wire [0:0]NLW_derivative1__215_O_UNCONNECTED;
  wire [3:2]NLW_derivative1__223_CO_UNCONNECTED;
  wire [3:1]NLW_derivative1__223_O_UNCONNECTED;
  wire [0:0]NLW_derivative1__224_O_UNCONNECTED;
  wire [3:2]NLW_derivative1__232_CO_UNCONNECTED;
  wire [3:1]NLW_derivative1__232_O_UNCONNECTED;
  wire [0:0]NLW_derivative1__233_O_UNCONNECTED;
  wire [3:2]NLW_derivative1__241_CO_UNCONNECTED;
  wire [3:1]NLW_derivative1__241_O_UNCONNECTED;
  wire [0:0]NLW_derivative1__242_O_UNCONNECTED;
  wire [3:2]NLW_derivative1__25_CO_UNCONNECTED;
  wire [3:1]NLW_derivative1__25_O_UNCONNECTED;
  wire [3:2]NLW_derivative1__250_CO_UNCONNECTED;
  wire [3:1]NLW_derivative1__250_O_UNCONNECTED;
  wire [0:0]NLW_derivative1__251_O_UNCONNECTED;
  wire [3:2]NLW_derivative1__259_CO_UNCONNECTED;
  wire [3:1]NLW_derivative1__259_O_UNCONNECTED;
  wire [0:0]NLW_derivative1__26_O_UNCONNECTED;
  wire [0:0]NLW_derivative1__260_O_UNCONNECTED;
  wire [3:2]NLW_derivative1__268_CO_UNCONNECTED;
  wire [3:1]NLW_derivative1__268_O_UNCONNECTED;
  wire [0:0]NLW_derivative1__269_O_UNCONNECTED;
  wire [3:2]NLW_derivative1__277_CO_UNCONNECTED;
  wire [3:1]NLW_derivative1__277_O_UNCONNECTED;
  wire [3:0]NLW_derivative1__278_O_UNCONNECTED;
  wire [3:0]NLW_derivative1__279_O_UNCONNECTED;
  wire [3:0]NLW_derivative1__280_O_UNCONNECTED;
  wire [3:0]NLW_derivative1__281_O_UNCONNECTED;
  wire [3:0]NLW_derivative1__282_O_UNCONNECTED;
  wire [3:0]NLW_derivative1__283_O_UNCONNECTED;
  wire [3:0]NLW_derivative1__284_O_UNCONNECTED;
  wire [3:0]NLW_derivative1__285_O_UNCONNECTED;
  wire [3:1]NLW_derivative1__286_CO_UNCONNECTED;
  wire [3:0]NLW_derivative1__286_O_UNCONNECTED;
  wire [3:2]NLW_derivative1__34_CO_UNCONNECTED;
  wire [3:1]NLW_derivative1__34_O_UNCONNECTED;
  wire [0:0]NLW_derivative1__35_O_UNCONNECTED;
  wire [3:2]NLW_derivative1__43_CO_UNCONNECTED;
  wire [3:1]NLW_derivative1__43_O_UNCONNECTED;
  wire [0:0]NLW_derivative1__44_O_UNCONNECTED;
  wire [3:2]NLW_derivative1__52_CO_UNCONNECTED;
  wire [3:1]NLW_derivative1__52_O_UNCONNECTED;
  wire [0:0]NLW_derivative1__53_O_UNCONNECTED;
  wire [3:2]NLW_derivative1__61_CO_UNCONNECTED;
  wire [3:1]NLW_derivative1__61_O_UNCONNECTED;
  wire [0:0]NLW_derivative1__62_O_UNCONNECTED;
  wire [3:1]NLW_derivative1__7_CO_UNCONNECTED;
  wire [3:0]NLW_derivative1__7_O_UNCONNECTED;
  wire [3:2]NLW_derivative1__70_CO_UNCONNECTED;
  wire [3:1]NLW_derivative1__70_O_UNCONNECTED;
  wire [0:0]NLW_derivative1__71_O_UNCONNECTED;
  wire [3:2]NLW_derivative1__79_CO_UNCONNECTED;
  wire [3:1]NLW_derivative1__79_O_UNCONNECTED;
  wire [0:0]NLW_derivative1__8_O_UNCONNECTED;
  wire [0:0]NLW_derivative1__80_O_UNCONNECTED;
  wire [3:2]NLW_derivative1__88_CO_UNCONNECTED;
  wire [3:1]NLW_derivative1__88_O_UNCONNECTED;
  wire [0:0]NLW_derivative1__89_O_UNCONNECTED;
  wire [3:2]NLW_derivative1__97_CO_UNCONNECTED;
  wire [3:1]NLW_derivative1__97_O_UNCONNECTED;
  wire [0:0]NLW_derivative1__98_O_UNCONNECTED;
  wire [3:2]NLW_derivative1_i_10_CO_UNCONNECTED;
  wire [3:3]NLW_derivative1_i_10_O_UNCONNECTED;
  wire [3:3]NLW_derivative4_carry__6_CO_UNCONNECTED;
  wire [3:3]NLW_dt0_carry__6_CO_UNCONNECTED;
  wire [3:0]NLW_dt1_carry_O_UNCONNECTED;
  wire [3:0]NLW_dt1_carry__0_O_UNCONNECTED;
  wire [3:0]NLW_dt1_carry__1_O_UNCONNECTED;
  wire [3:0]NLW_dt1_carry__2_O_UNCONNECTED;
  wire [3:3]NLW_error0_carry__6_CO_UNCONNECTED;
  wire [3:3]NLW_integral0_carry__6_CO_UNCONNECTED;
  wire NLW_integral1_CARRYCASCOUT_UNCONNECTED;
  wire NLW_integral1_MULTSIGNOUT_UNCONNECTED;
  wire NLW_integral1_OVERFLOW_UNCONNECTED;
  wire NLW_integral1_PATTERNBDETECT_UNCONNECTED;
  wire NLW_integral1_PATTERNDETECT_UNCONNECTED;
  wire NLW_integral1_UNDERFLOW_UNCONNECTED;
  wire [29:0]NLW_integral1_ACOUT_UNCONNECTED;
  wire [17:0]NLW_integral1_BCOUT_UNCONNECTED;
  wire [3:0]NLW_integral1_CARRYOUT_UNCONNECTED;
  wire NLW_integral1__0_CARRYCASCOUT_UNCONNECTED;
  wire NLW_integral1__0_MULTSIGNOUT_UNCONNECTED;
  wire NLW_integral1__0_OVERFLOW_UNCONNECTED;
  wire NLW_integral1__0_PATTERNBDETECT_UNCONNECTED;
  wire NLW_integral1__0_PATTERNDETECT_UNCONNECTED;
  wire NLW_integral1__0_UNDERFLOW_UNCONNECTED;
  wire [29:0]NLW_integral1__0_ACOUT_UNCONNECTED;
  wire [17:0]NLW_integral1__0_BCOUT_UNCONNECTED;
  wire [3:0]NLW_integral1__0_CARRYOUT_UNCONNECTED;
  wire NLW_integral1__1_CARRYCASCOUT_UNCONNECTED;
  wire NLW_integral1__1_MULTSIGNOUT_UNCONNECTED;
  wire NLW_integral1__1_OVERFLOW_UNCONNECTED;
  wire NLW_integral1__1_PATTERNBDETECT_UNCONNECTED;
  wire NLW_integral1__1_PATTERNDETECT_UNCONNECTED;
  wire NLW_integral1__1_UNDERFLOW_UNCONNECTED;
  wire [29:0]NLW_integral1__1_ACOUT_UNCONNECTED;
  wire [17:0]NLW_integral1__1_BCOUT_UNCONNECTED;
  wire [3:0]NLW_integral1__1_CARRYOUT_UNCONNECTED;
  wire [47:0]NLW_integral1__1_PCOUT_UNCONNECTED;
  wire [3:2]NLW_integral1__1_i_16_CO_UNCONNECTED;
  wire [3:3]NLW_integral1__1_i_16_O_UNCONNECTED;
  wire [3:3]NLW_integral1_carry__2_CO_UNCONNECTED;

  LUT3 #(
    .INIT(8'h7A)) 
    clock_count_i_1
       (.I0(E),
        .I1(new_target_angle_available_0),
        .I2(clock_count_reg_n_0),
        .O(clock_count_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    clock_count_reg
       (.C(sys_clk),
        .CE(1'b1),
        .D(clock_count_i_1_n_0),
        .Q(clock_count_reg_n_0),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 d_term0_i_1
       (.CI(d_term0_i_2_n_0),
        .CO({d_term0_i_1_n_0,d_term0_i_1_n_1,d_term0_i_1_n_2,d_term0_i_1_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(derivative[15:12]),
        .S({d_term0_i_5_n_0,d_term0_i_6_n_0,d_term0_i_7_n_0,d_term0_i_8_n_0}));
  LUT5 #(
    .INIT(32'h9A95656A)) 
    d_term0_i_10
       (.I0(derivative4[31]),
        .I1(\timestamp_new_0[30] [3]),
        .I2(CO),
        .I3(integral1__1_i_22_0[2]),
        .I4(derivative1__287[10]),
        .O(d_term0_i_10_n_0));
  LUT5 #(
    .INIT(32'h9A95656A)) 
    d_term0_i_11
       (.I0(derivative4[31]),
        .I1(\timestamp_new_0[30] [3]),
        .I2(CO),
        .I3(integral1__1_i_22_0[2]),
        .I4(derivative1__287[9]),
        .O(d_term0_i_11_n_0));
  LUT5 #(
    .INIT(32'h9A95656A)) 
    d_term0_i_12
       (.I0(derivative4[31]),
        .I1(\timestamp_new_0[30] [3]),
        .I2(CO),
        .I3(integral1__1_i_22_0[2]),
        .I4(derivative1__287[8]),
        .O(d_term0_i_12_n_0));
  LUT5 #(
    .INIT(32'h9A95656A)) 
    d_term0_i_13
       (.I0(derivative4[31]),
        .I1(\timestamp_new_0[30] [3]),
        .I2(CO),
        .I3(integral1__1_i_22_0[2]),
        .I4(derivative1__287[7]),
        .O(d_term0_i_13_n_0));
  LUT5 #(
    .INIT(32'h9A95656A)) 
    d_term0_i_14
       (.I0(derivative4[31]),
        .I1(\timestamp_new_0[30] [3]),
        .I2(CO),
        .I3(integral1__1_i_22_0[2]),
        .I4(derivative1__287[6]),
        .O(d_term0_i_14_n_0));
  LUT5 #(
    .INIT(32'h9A95656A)) 
    d_term0_i_15
       (.I0(derivative4[31]),
        .I1(\timestamp_new_0[30] [3]),
        .I2(CO),
        .I3(integral1__1_i_22_0[2]),
        .I4(derivative1__287[5]),
        .O(d_term0_i_15_n_0));
  LUT5 #(
    .INIT(32'h9A95656A)) 
    d_term0_i_16
       (.I0(derivative4[31]),
        .I1(\timestamp_new_0[30] [3]),
        .I2(CO),
        .I3(integral1__1_i_22_0[2]),
        .I4(derivative1__287[4]),
        .O(d_term0_i_16_n_0));
  LUT4 #(
    .INIT(16'h656A)) 
    d_term0_i_17
       (.I0(derivative4[31]),
        .I1(\timestamp_new_0[30] [3]),
        .I2(CO),
        .I3(integral1__1_i_22_0[2]),
        .O(p_0_out));
  LUT5 #(
    .INIT(32'h9A95656A)) 
    d_term0_i_18
       (.I0(derivative4[31]),
        .I1(\timestamp_new_0[30] [3]),
        .I2(CO),
        .I3(integral1__1_i_22_0[2]),
        .I4(derivative1__287[3]),
        .O(d_term0_i_18_n_0));
  LUT5 #(
    .INIT(32'h9A95656A)) 
    d_term0_i_19
       (.I0(derivative4[31]),
        .I1(\timestamp_new_0[30] [3]),
        .I2(CO),
        .I3(integral1__1_i_22_0[2]),
        .I4(derivative1__287[2]),
        .O(d_term0_i_19_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 d_term0_i_2
       (.CI(d_term0_i_3_n_0),
        .CO({d_term0_i_2_n_0,d_term0_i_2_n_1,d_term0_i_2_n_2,d_term0_i_2_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(derivative[11:8]),
        .S({d_term0_i_9_n_0,d_term0_i_10_n_0,d_term0_i_11_n_0,d_term0_i_12_n_0}));
  LUT5 #(
    .INIT(32'h9A95656A)) 
    d_term0_i_20
       (.I0(derivative4[31]),
        .I1(\timestamp_new_0[30] [3]),
        .I2(CO),
        .I3(integral1__1_i_22_0[2]),
        .I4(derivative1__287[1]),
        .O(d_term0_i_20_n_0));
  LUT1 #(
    .INIT(2'h2)) 
    d_term0_i_21
       (.I0(derivative1__287[0]),
        .O(d_term0_i_21_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 d_term0_i_3
       (.CI(d_term0_i_4_n_0),
        .CO({d_term0_i_3_n_0,d_term0_i_3_n_1,d_term0_i_3_n_2,d_term0_i_3_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(derivative[7:4]),
        .S({d_term0_i_13_n_0,d_term0_i_14_n_0,d_term0_i_15_n_0,d_term0_i_16_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 d_term0_i_4
       (.CI(1'b0),
        .CO({d_term0_i_4_n_0,d_term0_i_4_n_1,d_term0_i_4_n_2,d_term0_i_4_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,p_0_out}),
        .O(derivative[3:0]),
        .S({d_term0_i_18_n_0,d_term0_i_19_n_0,d_term0_i_20_n_0,d_term0_i_21_n_0}));
  LUT5 #(
    .INIT(32'h9A95656A)) 
    d_term0_i_5
       (.I0(derivative4[31]),
        .I1(\timestamp_new_0[30] [3]),
        .I2(CO),
        .I3(integral1__1_i_22_0[2]),
        .I4(derivative1__287[15]),
        .O(d_term0_i_5_n_0));
  LUT5 #(
    .INIT(32'h9A95656A)) 
    d_term0_i_6
       (.I0(derivative4[31]),
        .I1(\timestamp_new_0[30] [3]),
        .I2(CO),
        .I3(integral1__1_i_22_0[2]),
        .I4(derivative1__287[14]),
        .O(d_term0_i_6_n_0));
  LUT5 #(
    .INIT(32'h9A95656A)) 
    d_term0_i_7
       (.I0(derivative4[31]),
        .I1(\timestamp_new_0[30] [3]),
        .I2(CO),
        .I3(integral1__1_i_22_0[2]),
        .I4(derivative1__287[13]),
        .O(d_term0_i_7_n_0));
  LUT5 #(
    .INIT(32'h9A95656A)) 
    d_term0_i_8
       (.I0(derivative4[31]),
        .I1(\timestamp_new_0[30] [3]),
        .I2(CO),
        .I3(integral1__1_i_22_0[2]),
        .I4(derivative1__287[12]),
        .O(d_term0_i_8_n_0));
  LUT5 #(
    .INIT(32'h9A95656A)) 
    d_term0_i_9
       (.I0(derivative4[31]),
        .I1(\timestamp_new_0[30] [3]),
        .I2(CO),
        .I3(integral1__1_i_22_0[2]),
        .I4(derivative1__287[11]),
        .O(d_term0_i_9_n_0));
  LUT3 #(
    .INIT(8'h08)) 
    d_term_interim_reg_i_1
       (.I0(E),
        .I1(clock_count_reg_n_0),
        .I2(new_target_angle_available_0),
        .O(ps_ready_reg_0));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    d_term_interim_reg_i_10
       (.I0(dt00_in[27]),
        .I1(\timestamp_new_0[30] [0]),
        .I2(dt00_in[25]),
        .I3(dt00_in[26]),
        .I4(\timestamp_new_0[30] [2]),
        .I5(\timestamp_new_0[30] [1]),
        .O(d_term_interim_reg_i_10_n_0));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    d_term_interim_reg_i_11
       (.I0(dt00_in[21]),
        .I1(dt00_in[22]),
        .I2(dt00_in[19]),
        .I3(dt00_in[20]),
        .I4(dt00_in[24]),
        .I5(dt00_in[23]),
        .O(d_term_interim_reg_i_11_n_0));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    d_term_interim_reg_i_12
       (.I0(d_term0_0),
        .I1(d_term0_1),
        .I2(d_term0_2),
        .I3(d_term0_3),
        .I4(d_term_interim_reg_i_35_n_0),
        .I5(d_term0_4),
        .O(d_term_interim_reg_i_12_n_0));
  LUT5 #(
    .INIT(32'h9A95656A)) 
    d_term_interim_reg_i_13
       (.I0(derivative4[31]),
        .I1(\timestamp_new_0[30] [3]),
        .I2(CO),
        .I3(integral1__1_i_22_0[2]),
        .I4(derivative1__287[31]),
        .O(d_term_interim_reg_i_13_n_0));
  LUT5 #(
    .INIT(32'h9A95656A)) 
    d_term_interim_reg_i_14
       (.I0(derivative4[31]),
        .I1(\timestamp_new_0[30] [3]),
        .I2(CO),
        .I3(integral1__1_i_22_0[2]),
        .I4(derivative1__287[30]),
        .O(d_term_interim_reg_i_14_n_0));
  LUT5 #(
    .INIT(32'h9A95656A)) 
    d_term_interim_reg_i_15
       (.I0(derivative4[31]),
        .I1(\timestamp_new_0[30] [3]),
        .I2(CO),
        .I3(integral1__1_i_22_0[2]),
        .I4(derivative1__287[29]),
        .O(d_term_interim_reg_i_15_n_0));
  LUT5 #(
    .INIT(32'h9A95656A)) 
    d_term_interim_reg_i_16
       (.I0(derivative4[31]),
        .I1(\timestamp_new_0[30] [3]),
        .I2(CO),
        .I3(integral1__1_i_22_0[2]),
        .I4(derivative1__287[28]),
        .O(d_term_interim_reg_i_16_n_0));
  LUT5 #(
    .INIT(32'h9A95656A)) 
    d_term_interim_reg_i_17
       (.I0(derivative4[31]),
        .I1(\timestamp_new_0[30] [3]),
        .I2(CO),
        .I3(integral1__1_i_22_0[2]),
        .I4(derivative1__287[27]),
        .O(d_term_interim_reg_i_17_n_0));
  LUT5 #(
    .INIT(32'h9A95656A)) 
    d_term_interim_reg_i_18
       (.I0(derivative4[31]),
        .I1(\timestamp_new_0[30] [3]),
        .I2(CO),
        .I3(integral1__1_i_22_0[2]),
        .I4(derivative1__287[26]),
        .O(d_term_interim_reg_i_18_n_0));
  LUT5 #(
    .INIT(32'h9A95656A)) 
    d_term_interim_reg_i_19
       (.I0(derivative4[31]),
        .I1(\timestamp_new_0[30] [3]),
        .I2(CO),
        .I3(integral1__1_i_22_0[2]),
        .I4(derivative1__287[25]),
        .O(d_term_interim_reg_i_19_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFF80000000)) 
    d_term_interim_reg_i_2
       (.I0(d_term_interim_reg_i_7_n_0),
        .I1(d_term_interim_reg_i_8_n_0),
        .I2(d_term_interim_reg_i_9_n_0),
        .I3(d_term_interim_reg_i_10_n_0),
        .I4(d_term_interim_reg_i_11_n_0),
        .I5(d_term_interim_reg_i_12_n_0),
        .O(ps_ready_reg_1));
  LUT5 #(
    .INIT(32'h9A95656A)) 
    d_term_interim_reg_i_20
       (.I0(derivative4[31]),
        .I1(\timestamp_new_0[30] [3]),
        .I2(CO),
        .I3(integral1__1_i_22_0[2]),
        .I4(derivative1__287[24]),
        .O(d_term_interim_reg_i_20_n_0));
  LUT5 #(
    .INIT(32'h9A95656A)) 
    d_term_interim_reg_i_21
       (.I0(derivative4[31]),
        .I1(\timestamp_new_0[30] [3]),
        .I2(CO),
        .I3(integral1__1_i_22_0[2]),
        .I4(derivative1__287[23]),
        .O(d_term_interim_reg_i_21_n_0));
  LUT5 #(
    .INIT(32'h9A95656A)) 
    d_term_interim_reg_i_22
       (.I0(derivative4[31]),
        .I1(\timestamp_new_0[30] [3]),
        .I2(CO),
        .I3(integral1__1_i_22_0[2]),
        .I4(derivative1__287[22]),
        .O(d_term_interim_reg_i_22_n_0));
  LUT5 #(
    .INIT(32'h9A95656A)) 
    d_term_interim_reg_i_23
       (.I0(derivative4[31]),
        .I1(\timestamp_new_0[30] [3]),
        .I2(CO),
        .I3(integral1__1_i_22_0[2]),
        .I4(derivative1__287[21]),
        .O(d_term_interim_reg_i_23_n_0));
  LUT5 #(
    .INIT(32'h9A95656A)) 
    d_term_interim_reg_i_24
       (.I0(derivative4[31]),
        .I1(\timestamp_new_0[30] [3]),
        .I2(CO),
        .I3(integral1__1_i_22_0[2]),
        .I4(derivative1__287[20]),
        .O(d_term_interim_reg_i_24_n_0));
  LUT5 #(
    .INIT(32'h9A95656A)) 
    d_term_interim_reg_i_25
       (.I0(derivative4[31]),
        .I1(\timestamp_new_0[30] [3]),
        .I2(CO),
        .I3(integral1__1_i_22_0[2]),
        .I4(derivative1__287[19]),
        .O(d_term_interim_reg_i_25_n_0));
  LUT5 #(
    .INIT(32'h9A95656A)) 
    d_term_interim_reg_i_26
       (.I0(derivative4[31]),
        .I1(\timestamp_new_0[30] [3]),
        .I2(CO),
        .I3(integral1__1_i_22_0[2]),
        .I4(derivative1__287[18]),
        .O(d_term_interim_reg_i_26_n_0));
  LUT5 #(
    .INIT(32'h9A95656A)) 
    d_term_interim_reg_i_27
       (.I0(derivative4[31]),
        .I1(\timestamp_new_0[30] [3]),
        .I2(CO),
        .I3(integral1__1_i_22_0[2]),
        .I4(derivative1__287[17]),
        .O(d_term_interim_reg_i_27_n_0));
  LUT5 #(
    .INIT(32'h9A95656A)) 
    d_term_interim_reg_i_28
       (.I0(derivative4[31]),
        .I1(\timestamp_new_0[30] [3]),
        .I2(CO),
        .I3(integral1__1_i_22_0[2]),
        .I4(derivative1__287[16]),
        .O(d_term_interim_reg_i_28_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 d_term_interim_reg_i_3
       (.CI(d_term_interim_reg_i_4_n_0),
        .CO({NLW_d_term_interim_reg_i_3_CO_UNCONNECTED[3],d_term_interim_reg_i_3_n_1,d_term_interim_reg_i_3_n_2,d_term_interim_reg_i_3_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(derivative[31:28]),
        .S({d_term_interim_reg_i_13_n_0,d_term_interim_reg_i_14_n_0,d_term_interim_reg_i_15_n_0,d_term_interim_reg_i_16_n_0}));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    d_term_interim_reg_i_30
       (.I0(dt00_in[3]),
        .I1(dt00_in[4]),
        .I2(dt00_in[1]),
        .I3(dt00_in[2]),
        .I4(dt00_in[6]),
        .I5(dt00_in[5]),
        .O(d_term_interim_reg_i_30_n_0));
  LUT6 #(
    .INIT(64'h0000000000000040)) 
    d_term_interim_reg_i_35
       (.I0(new_target_angle_available_0),
        .I1(clock_count_reg_n_0),
        .I2(E),
        .I3(dt00_in[0]),
        .I4(CO),
        .I5(integral1__1_i_22_0[2]),
        .O(d_term_interim_reg_i_35_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 d_term_interim_reg_i_4
       (.CI(d_term_interim_reg_i_5_n_0),
        .CO({d_term_interim_reg_i_4_n_0,d_term_interim_reg_i_4_n_1,d_term_interim_reg_i_4_n_2,d_term_interim_reg_i_4_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(derivative[27:24]),
        .S({d_term_interim_reg_i_17_n_0,d_term_interim_reg_i_18_n_0,d_term_interim_reg_i_19_n_0,d_term_interim_reg_i_20_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 d_term_interim_reg_i_5
       (.CI(d_term_interim_reg_i_6_n_0),
        .CO({d_term_interim_reg_i_5_n_0,d_term_interim_reg_i_5_n_1,d_term_interim_reg_i_5_n_2,d_term_interim_reg_i_5_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(derivative[23:20]),
        .S({d_term_interim_reg_i_21_n_0,d_term_interim_reg_i_22_n_0,d_term_interim_reg_i_23_n_0,d_term_interim_reg_i_24_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 d_term_interim_reg_i_6
       (.CI(d_term0_i_1_n_0),
        .CO({d_term_interim_reg_i_6_n_0,d_term_interim_reg_i_6_n_1,d_term_interim_reg_i_6_n_2,d_term_interim_reg_i_6_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(derivative[19:16]),
        .S({d_term_interim_reg_i_25_n_0,d_term_interim_reg_i_26_n_0,d_term_interim_reg_i_27_n_0,d_term_interim_reg_i_28_n_0}));
  LUT6 #(
    .INIT(64'h0000200000000000)) 
    d_term_interim_reg_i_7
       (.I0(d_term0),
        .I1(dt00_in[0]),
        .I2(E),
        .I3(clock_count_reg_n_0),
        .I4(new_target_angle_available_0),
        .I5(d_term_interim_reg_i_30_n_0),
        .O(d_term_interim_reg_i_7_n_0));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    d_term_interim_reg_i_8
       (.I0(dt00_in[9]),
        .I1(dt00_in[10]),
        .I2(dt00_in[7]),
        .I3(dt00_in[8]),
        .I4(dt00_in[12]),
        .I5(dt00_in[11]),
        .O(d_term_interim_reg_i_8_n_0));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    d_term_interim_reg_i_9
       (.I0(dt00_in[15]),
        .I1(dt00_in[16]),
        .I2(dt00_in[13]),
        .I3(dt00_in[14]),
        .I4(dt00_in[18]),
        .I5(dt00_in[17]),
        .O(d_term_interim_reg_i_9_n_0));
  CARRY4 derivative1
       (.CI(1'b0),
        .CO({derivative1_n_0,derivative1_n_1,derivative1_n_2,derivative1_n_3}),
        .CYINIT(1'b1),
        .DI({derivative1_i_1_n_0,derivative1_i_2_n_0,derivative1_i_3_n_0,derivative20_in[31]}),
        .O({derivative1_n_4,derivative1_n_5,derivative1_n_6,derivative1_n_7}),
        .S({derivative1_i_5__14_n_0,derivative1_i_6__14_n_0,derivative1_i_7__13_n_0,derivative1_i_8__20_n_0}));
  CARRY4 derivative1__0
       (.CI(derivative1_n_0),
        .CO({derivative1__0_n_0,derivative1__0_n_1,derivative1__0_n_2,derivative1__0_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1_i_1__0_n_0,derivative1_i_2__0_n_0,derivative1_i_3__0_n_0,derivative1_i_4_n_0}),
        .O({derivative1__0_n_4,derivative1__0_n_5,derivative1__0_n_6,derivative1__0_n_7}),
        .S({derivative1_i_5__15_n_0,derivative1_i_6__15_n_0,derivative1_i_7__14_n_0,derivative1_i_8__13_n_0}));
  CARRY4 derivative1__1
       (.CI(derivative1__0_n_0),
        .CO({derivative1__1_n_0,derivative1__1_n_1,derivative1__1_n_2,derivative1__1_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1_i_1__1_n_0,derivative1_i_2__1_n_0,derivative1_i_3__1_n_0,derivative1_i_4__0_n_0}),
        .O({derivative1__1_n_4,derivative1__1_n_5,derivative1__1_n_6,derivative1__1_n_7}),
        .S({derivative1_i_5__16_n_0,derivative1_i_6__16_n_0,derivative1_i_7__15_n_0,derivative1_i_8__14_n_0}));
  CARRY4 derivative1__10
       (.CI(derivative1__9_n_0),
        .CO({derivative1__10_n_0,derivative1__10_n_1,derivative1__10_n_2,derivative1__10_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__1_n_6,derivative1__1_n_7,derivative1__0_n_4,derivative1__0_n_5}),
        .O({derivative1__10_n_4,derivative1__10_n_5,derivative1__10_n_6,derivative1__10_n_7}),
        .S({derivative1_i_1__38_n_0,derivative1_i_2__9_n_0,derivative1_i_3__9_n_0,derivative1_i_4__9_n_0}));
  CARRY4 derivative1__100
       (.CI(derivative1__99_n_0),
        .CO({derivative1__100_n_0,derivative1__100_n_1,derivative1__100_n_2,derivative1__100_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__91_n_5,derivative1__91_n_6,derivative1__91_n_7,derivative1__90_n_4}),
        .O({derivative1__100_n_4,derivative1__100_n_5,derivative1__100_n_6,derivative1__100_n_7}),
        .S({derivative1_i_1__118_n_0,derivative1_i_2__99_n_0,derivative1_i_3__89_n_0,derivative1_i_4__79_n_0}));
  CARRY4 derivative1__101
       (.CI(derivative1__100_n_0),
        .CO({derivative1__101_n_0,derivative1__101_n_1,derivative1__101_n_2,derivative1__101_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__92_n_5,derivative1__92_n_6,derivative1__92_n_7,derivative1__91_n_4}),
        .O({derivative1__101_n_4,derivative1__101_n_5,derivative1__101_n_6,derivative1__101_n_7}),
        .S({derivative1_i_1__119_n_0,derivative1_i_2__100_n_0,derivative1_i_3__90_n_0,derivative1_i_4__80_n_0}));
  CARRY4 derivative1__102
       (.CI(derivative1__101_n_0),
        .CO({derivative1__102_n_0,derivative1__102_n_1,derivative1__102_n_2,derivative1__102_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__93_n_5,derivative1__93_n_6,derivative1__93_n_7,derivative1__92_n_4}),
        .O({derivative1__102_n_4,derivative1__102_n_5,derivative1__102_n_6,derivative1__102_n_7}),
        .S({derivative1_i_1__120_n_0,derivative1_i_2__101_n_0,derivative1_i_3__91_n_0,derivative1_i_4__81_n_0}));
  CARRY4 derivative1__103
       (.CI(derivative1__102_n_0),
        .CO({derivative1__103_n_0,derivative1__103_n_1,derivative1__103_n_2,derivative1__103_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__94_n_5,derivative1__94_n_6,derivative1__94_n_7,derivative1__93_n_4}),
        .O({derivative1__103_n_4,derivative1__103_n_5,derivative1__103_n_6,derivative1__103_n_7}),
        .S({derivative1_i_1__121_n_0,derivative1_i_2__102_n_0,derivative1_i_3__92_n_0,derivative1_i_4__82_n_0}));
  CARRY4 derivative1__104
       (.CI(derivative1__103_n_0),
        .CO({derivative1__104_n_0,derivative1__104_n_1,derivative1__104_n_2,derivative1__104_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__95_n_5,derivative1__95_n_6,derivative1__95_n_7,derivative1__94_n_4}),
        .O({derivative1__104_n_4,derivative1__104_n_5,derivative1__104_n_6,derivative1__104_n_7}),
        .S({derivative1_i_1__122_n_0,derivative1_i_2__103_n_0,derivative1_i_3__93_n_0,derivative1_i_4__83_n_0}));
  CARRY4 derivative1__105
       (.CI(derivative1__104_n_0),
        .CO({derivative1__105_n_0,derivative1__105_n_1,derivative1__105_n_2,derivative1__105_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__96_n_5,derivative1__96_n_6,derivative1__96_n_7,derivative1__95_n_4}),
        .O({derivative1__105_n_4,derivative1__105_n_5,derivative1__105_n_6,derivative1__105_n_7}),
        .S({derivative1_i_1__123_n_0,derivative1_i_2__104_n_0,derivative1_i_3__94_n_0,derivative1_i_4__84_n_0}));
  CARRY4 derivative1__106
       (.CI(derivative1__105_n_0),
        .CO({NLW_derivative1__106_CO_UNCONNECTED[3:2],derivative1__287[20],derivative1__106_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,derivative1__287[21],derivative1__96_n_4}),
        .O({NLW_derivative1__106_O_UNCONNECTED[3:1],derivative1__106_n_7}),
        .S({1'b0,1'b0,derivative1_i_1__124_n_0,derivative1_i_2__105_n_0}));
  CARRY4 derivative1__107
       (.CI(1'b0),
        .CO({derivative1__107_n_0,derivative1__107_n_1,derivative1__107_n_2,derivative1__107_n_3}),
        .CYINIT(derivative1__287[20]),
        .DI({derivative1__98_n_5,derivative1__98_n_6,derivative20_in[19],1'b0}),
        .O({derivative1__107_n_4,derivative1__107_n_5,derivative1__107_n_6,NLW_derivative1__107_O_UNCONNECTED[0]}),
        .S({derivative1_i_2__106_n_0,derivative1_i_3__95_n_0,derivative1_i_4__236_n_0,1'b1}));
  CARRY4 derivative1__108
       (.CI(derivative1__107_n_0),
        .CO({derivative1__108_n_0,derivative1__108_n_1,derivative1__108_n_2,derivative1__108_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__99_n_5,derivative1__99_n_6,derivative1__99_n_7,derivative1__98_n_4}),
        .O({derivative1__108_n_4,derivative1__108_n_5,derivative1__108_n_6,derivative1__108_n_7}),
        .S({derivative1_i_1__125_n_0,derivative1_i_2__107_n_0,derivative1_i_3__96_n_0,derivative1_i_4__85_n_0}));
  CARRY4 derivative1__109
       (.CI(derivative1__108_n_0),
        .CO({derivative1__109_n_0,derivative1__109_n_1,derivative1__109_n_2,derivative1__109_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__100_n_5,derivative1__100_n_6,derivative1__100_n_7,derivative1__99_n_4}),
        .O({derivative1__109_n_4,derivative1__109_n_5,derivative1__109_n_6,derivative1__109_n_7}),
        .S({derivative1_i_1__126_n_0,derivative1_i_2__108_n_0,derivative1_i_3__97_n_0,derivative1_i_4__86_n_0}));
  CARRY4 derivative1__11
       (.CI(derivative1__10_n_0),
        .CO({derivative1__11_n_0,derivative1__11_n_1,derivative1__11_n_2,derivative1__11_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__2_n_6,derivative1__2_n_7,derivative1__1_n_4,derivative1__1_n_5}),
        .O({derivative1__11_n_4,derivative1__11_n_5,derivative1__11_n_6,derivative1__11_n_7}),
        .S({derivative1_i_1__39_n_0,derivative1_i_2__10_n_0,derivative1_i_3__10_n_0,derivative1_i_4__10_n_0}));
  CARRY4 derivative1__110
       (.CI(derivative1__109_n_0),
        .CO({derivative1__110_n_0,derivative1__110_n_1,derivative1__110_n_2,derivative1__110_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__101_n_5,derivative1__101_n_6,derivative1__101_n_7,derivative1__100_n_4}),
        .O({derivative1__110_n_4,derivative1__110_n_5,derivative1__110_n_6,derivative1__110_n_7}),
        .S({derivative1_i_1__127_n_0,derivative1_i_2__109_n_0,derivative1_i_3__98_n_0,derivative1_i_4__87_n_0}));
  CARRY4 derivative1__111
       (.CI(derivative1__110_n_0),
        .CO({derivative1__111_n_0,derivative1__111_n_1,derivative1__111_n_2,derivative1__111_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__102_n_5,derivative1__102_n_6,derivative1__102_n_7,derivative1__101_n_4}),
        .O({derivative1__111_n_4,derivative1__111_n_5,derivative1__111_n_6,derivative1__111_n_7}),
        .S({derivative1_i_1__128_n_0,derivative1_i_2__110_n_0,derivative1_i_3__99_n_0,derivative1_i_4__88_n_0}));
  CARRY4 derivative1__112
       (.CI(derivative1__111_n_0),
        .CO({derivative1__112_n_0,derivative1__112_n_1,derivative1__112_n_2,derivative1__112_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__103_n_5,derivative1__103_n_6,derivative1__103_n_7,derivative1__102_n_4}),
        .O({derivative1__112_n_4,derivative1__112_n_5,derivative1__112_n_6,derivative1__112_n_7}),
        .S({derivative1_i_1__129_n_0,derivative1_i_2__111_n_0,derivative1_i_3__100_n_0,derivative1_i_4__89_n_0}));
  CARRY4 derivative1__113
       (.CI(derivative1__112_n_0),
        .CO({derivative1__113_n_0,derivative1__113_n_1,derivative1__113_n_2,derivative1__113_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__104_n_5,derivative1__104_n_6,derivative1__104_n_7,derivative1__103_n_4}),
        .O({derivative1__113_n_4,derivative1__113_n_5,derivative1__113_n_6,derivative1__113_n_7}),
        .S({derivative1_i_1__130_n_0,derivative1_i_2__112_n_0,derivative1_i_3__101_n_0,derivative1_i_4__90_n_0}));
  CARRY4 derivative1__114
       (.CI(derivative1__113_n_0),
        .CO({derivative1__114_n_0,derivative1__114_n_1,derivative1__114_n_2,derivative1__114_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__105_n_5,derivative1__105_n_6,derivative1__105_n_7,derivative1__104_n_4}),
        .O({derivative1__114_n_4,derivative1__114_n_5,derivative1__114_n_6,derivative1__114_n_7}),
        .S({derivative1_i_1__131_n_0,derivative1_i_2__113_n_0,derivative1_i_3__102_n_0,derivative1_i_4__91_n_0}));
  CARRY4 derivative1__115
       (.CI(derivative1__114_n_0),
        .CO({NLW_derivative1__115_CO_UNCONNECTED[3:2],derivative1__287[19],derivative1__115_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,derivative1__287[20],derivative1__105_n_4}),
        .O({NLW_derivative1__115_O_UNCONNECTED[3:1],derivative1__115_n_7}),
        .S({1'b0,1'b0,derivative1_i_1__132_n_0,derivative1_i_2__114_n_0}));
  CARRY4 derivative1__116
       (.CI(1'b0),
        .CO({derivative1__116_n_0,derivative1__116_n_1,derivative1__116_n_2,derivative1__116_n_3}),
        .CYINIT(derivative1__287[19]),
        .DI({derivative1__107_n_5,derivative1__107_n_6,derivative20_in[18],1'b0}),
        .O({derivative1__116_n_4,derivative1__116_n_5,derivative1__116_n_6,NLW_derivative1__116_O_UNCONNECTED[0]}),
        .S({derivative1_i_2__115_n_0,derivative1_i_3__103_n_0,derivative1_i_4__237_n_0,1'b1}));
  CARRY4 derivative1__117
       (.CI(derivative1__116_n_0),
        .CO({derivative1__117_n_0,derivative1__117_n_1,derivative1__117_n_2,derivative1__117_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__108_n_5,derivative1__108_n_6,derivative1__108_n_7,derivative1__107_n_4}),
        .O({derivative1__117_n_4,derivative1__117_n_5,derivative1__117_n_6,derivative1__117_n_7}),
        .S({derivative1_i_1__133_n_0,derivative1_i_2__116_n_0,derivative1_i_3__104_n_0,derivative1_i_4__92_n_0}));
  CARRY4 derivative1__118
       (.CI(derivative1__117_n_0),
        .CO({derivative1__118_n_0,derivative1__118_n_1,derivative1__118_n_2,derivative1__118_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__109_n_5,derivative1__109_n_6,derivative1__109_n_7,derivative1__108_n_4}),
        .O({derivative1__118_n_4,derivative1__118_n_5,derivative1__118_n_6,derivative1__118_n_7}),
        .S({derivative1_i_1__134_n_0,derivative1_i_2__117_n_0,derivative1_i_3__105_n_0,derivative1_i_4__93_n_0}));
  CARRY4 derivative1__119
       (.CI(derivative1__118_n_0),
        .CO({derivative1__119_n_0,derivative1__119_n_1,derivative1__119_n_2,derivative1__119_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__110_n_5,derivative1__110_n_6,derivative1__110_n_7,derivative1__109_n_4}),
        .O({derivative1__119_n_4,derivative1__119_n_5,derivative1__119_n_6,derivative1__119_n_7}),
        .S({derivative1_i_1__135_n_0,derivative1_i_2__118_n_0,derivative1_i_3__106_n_0,derivative1_i_4__94_n_0}));
  CARRY4 derivative1__12
       (.CI(derivative1__11_n_0),
        .CO({derivative1__12_n_0,derivative1__12_n_1,derivative1__12_n_2,derivative1__12_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__3_n_6,derivative1__3_n_7,derivative1__2_n_4,derivative1__2_n_5}),
        .O({derivative1__12_n_4,derivative1__12_n_5,derivative1__12_n_6,derivative1__12_n_7}),
        .S({derivative1_i_1__40_n_0,derivative1_i_2__11_n_0,derivative1_i_3__11_n_0,derivative1_i_4__11_n_0}));
  CARRY4 derivative1__120
       (.CI(derivative1__119_n_0),
        .CO({derivative1__120_n_0,derivative1__120_n_1,derivative1__120_n_2,derivative1__120_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__111_n_5,derivative1__111_n_6,derivative1__111_n_7,derivative1__110_n_4}),
        .O({derivative1__120_n_4,derivative1__120_n_5,derivative1__120_n_6,derivative1__120_n_7}),
        .S({derivative1_i_1__136_n_0,derivative1_i_2__119_n_0,derivative1_i_3__107_n_0,derivative1_i_4__95_n_0}));
  CARRY4 derivative1__121
       (.CI(derivative1__120_n_0),
        .CO({derivative1__121_n_0,derivative1__121_n_1,derivative1__121_n_2,derivative1__121_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__112_n_5,derivative1__112_n_6,derivative1__112_n_7,derivative1__111_n_4}),
        .O({derivative1__121_n_4,derivative1__121_n_5,derivative1__121_n_6,derivative1__121_n_7}),
        .S({derivative1_i_1__137_n_0,derivative1_i_2__120_n_0,derivative1_i_3__108_n_0,derivative1_i_4__96_n_0}));
  CARRY4 derivative1__122
       (.CI(derivative1__121_n_0),
        .CO({derivative1__122_n_0,derivative1__122_n_1,derivative1__122_n_2,derivative1__122_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__113_n_5,derivative1__113_n_6,derivative1__113_n_7,derivative1__112_n_4}),
        .O({derivative1__122_n_4,derivative1__122_n_5,derivative1__122_n_6,derivative1__122_n_7}),
        .S({derivative1_i_1__138_n_0,derivative1_i_2__121_n_0,derivative1_i_3__109_n_0,derivative1_i_4__97_n_0}));
  CARRY4 derivative1__123
       (.CI(derivative1__122_n_0),
        .CO({derivative1__123_n_0,derivative1__123_n_1,derivative1__123_n_2,derivative1__123_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__114_n_5,derivative1__114_n_6,derivative1__114_n_7,derivative1__113_n_4}),
        .O({derivative1__123_n_4,derivative1__123_n_5,derivative1__123_n_6,derivative1__123_n_7}),
        .S({derivative1_i_1__139_n_0,derivative1_i_2__122_n_0,derivative1_i_3__110_n_0,derivative1_i_4__98_n_0}));
  CARRY4 derivative1__124
       (.CI(derivative1__123_n_0),
        .CO({NLW_derivative1__124_CO_UNCONNECTED[3:2],derivative1__287[18],derivative1__124_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,derivative1__287[19],derivative1__114_n_4}),
        .O({NLW_derivative1__124_O_UNCONNECTED[3:1],derivative1__124_n_7}),
        .S({1'b0,1'b0,derivative1_i_1__140_n_0,derivative1_i_2__123_n_0}));
  CARRY4 derivative1__125
       (.CI(1'b0),
        .CO({derivative1__125_n_0,derivative1__125_n_1,derivative1__125_n_2,derivative1__125_n_3}),
        .CYINIT(derivative1__287[18]),
        .DI({derivative1__116_n_5,derivative1__116_n_6,derivative20_in[17],1'b0}),
        .O({derivative1__125_n_4,derivative1__125_n_5,derivative1__125_n_6,NLW_derivative1__125_O_UNCONNECTED[0]}),
        .S({derivative1_i_2__124_n_0,derivative1_i_3__111_n_0,derivative1_i_4__238_n_0,1'b1}));
  CARRY4 derivative1__126
       (.CI(derivative1__125_n_0),
        .CO({derivative1__126_n_0,derivative1__126_n_1,derivative1__126_n_2,derivative1__126_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__117_n_5,derivative1__117_n_6,derivative1__117_n_7,derivative1__116_n_4}),
        .O({derivative1__126_n_4,derivative1__126_n_5,derivative1__126_n_6,derivative1__126_n_7}),
        .S({derivative1_i_1__141_n_0,derivative1_i_2__125_n_0,derivative1_i_3__112_n_0,derivative1_i_4__99_n_0}));
  CARRY4 derivative1__127
       (.CI(derivative1__126_n_0),
        .CO({derivative1__127_n_0,derivative1__127_n_1,derivative1__127_n_2,derivative1__127_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__118_n_5,derivative1__118_n_6,derivative1__118_n_7,derivative1__117_n_4}),
        .O({derivative1__127_n_4,derivative1__127_n_5,derivative1__127_n_6,derivative1__127_n_7}),
        .S({derivative1_i_1__142_n_0,derivative1_i_2__126_n_0,derivative1_i_3__113_n_0,derivative1_i_4__100_n_0}));
  CARRY4 derivative1__128
       (.CI(derivative1__127_n_0),
        .CO({derivative1__128_n_0,derivative1__128_n_1,derivative1__128_n_2,derivative1__128_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__119_n_5,derivative1__119_n_6,derivative1__119_n_7,derivative1__118_n_4}),
        .O({derivative1__128_n_4,derivative1__128_n_5,derivative1__128_n_6,derivative1__128_n_7}),
        .S({derivative1_i_1__143_n_0,derivative1_i_2__127_n_0,derivative1_i_3__114_n_0,derivative1_i_4__101_n_0}));
  CARRY4 derivative1__129
       (.CI(derivative1__128_n_0),
        .CO({derivative1__129_n_0,derivative1__129_n_1,derivative1__129_n_2,derivative1__129_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__120_n_5,derivative1__120_n_6,derivative1__120_n_7,derivative1__119_n_4}),
        .O({derivative1__129_n_4,derivative1__129_n_5,derivative1__129_n_6,derivative1__129_n_7}),
        .S({derivative1_i_1__144_n_0,derivative1_i_2__128_n_0,derivative1_i_3__115_n_0,derivative1_i_4__102_n_0}));
  CARRY4 derivative1__13
       (.CI(derivative1__12_n_0),
        .CO({derivative1__13_n_0,derivative1__13_n_1,derivative1__13_n_2,derivative1__13_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__4_n_6,derivative1__4_n_7,derivative1__3_n_4,derivative1__3_n_5}),
        .O({derivative1__13_n_4,derivative1__13_n_5,derivative1__13_n_6,derivative1__13_n_7}),
        .S({derivative1_i_1__41_n_0,derivative1_i_2__12_n_0,derivative1_i_3__12_n_0,derivative1_i_4__12_n_0}));
  CARRY4 derivative1__130
       (.CI(derivative1__129_n_0),
        .CO({derivative1__130_n_0,derivative1__130_n_1,derivative1__130_n_2,derivative1__130_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__121_n_5,derivative1__121_n_6,derivative1__121_n_7,derivative1__120_n_4}),
        .O({derivative1__130_n_4,derivative1__130_n_5,derivative1__130_n_6,derivative1__130_n_7}),
        .S({derivative1_i_1__145_n_0,derivative1_i_2__129_n_0,derivative1_i_3__116_n_0,derivative1_i_4__103_n_0}));
  CARRY4 derivative1__131
       (.CI(derivative1__130_n_0),
        .CO({derivative1__131_n_0,derivative1__131_n_1,derivative1__131_n_2,derivative1__131_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__122_n_5,derivative1__122_n_6,derivative1__122_n_7,derivative1__121_n_4}),
        .O({derivative1__131_n_4,derivative1__131_n_5,derivative1__131_n_6,derivative1__131_n_7}),
        .S({derivative1_i_1__146_n_0,derivative1_i_2__130_n_0,derivative1_i_3__117_n_0,derivative1_i_4__104_n_0}));
  CARRY4 derivative1__132
       (.CI(derivative1__131_n_0),
        .CO({derivative1__132_n_0,derivative1__132_n_1,derivative1__132_n_2,derivative1__132_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__123_n_5,derivative1__123_n_6,derivative1__123_n_7,derivative1__122_n_4}),
        .O({derivative1__132_n_4,derivative1__132_n_5,derivative1__132_n_6,derivative1__132_n_7}),
        .S({derivative1_i_1__147_n_0,derivative1_i_2__131_n_0,derivative1_i_3__118_n_0,derivative1_i_4__105_n_0}));
  CARRY4 derivative1__133
       (.CI(derivative1__132_n_0),
        .CO({NLW_derivative1__133_CO_UNCONNECTED[3:2],derivative1__287[17],derivative1__133_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,derivative1__287[18],derivative1__123_n_4}),
        .O({NLW_derivative1__133_O_UNCONNECTED[3:1],derivative1__133_n_7}),
        .S({1'b0,1'b0,derivative1_i_1__148_n_0,derivative1_i_2__132_n_0}));
  CARRY4 derivative1__134
       (.CI(1'b0),
        .CO({derivative1__134_n_0,derivative1__134_n_1,derivative1__134_n_2,derivative1__134_n_3}),
        .CYINIT(derivative1__287[17]),
        .DI({derivative1__125_n_5,derivative1__125_n_6,derivative20_in[16],1'b0}),
        .O({derivative1__134_n_4,derivative1__134_n_5,derivative1__134_n_6,NLW_derivative1__134_O_UNCONNECTED[0]}),
        .S({derivative1_i_2__133_n_0,derivative1_i_3__119_n_0,derivative1_i_4__239_n_0,1'b1}));
  CARRY4 derivative1__135
       (.CI(derivative1__134_n_0),
        .CO({derivative1__135_n_0,derivative1__135_n_1,derivative1__135_n_2,derivative1__135_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__126_n_5,derivative1__126_n_6,derivative1__126_n_7,derivative1__125_n_4}),
        .O({derivative1__135_n_4,derivative1__135_n_5,derivative1__135_n_6,derivative1__135_n_7}),
        .S({derivative1_i_1__149_n_0,derivative1_i_2__134_n_0,derivative1_i_3__120_n_0,derivative1_i_4__106_n_0}));
  CARRY4 derivative1__136
       (.CI(derivative1__135_n_0),
        .CO({derivative1__136_n_0,derivative1__136_n_1,derivative1__136_n_2,derivative1__136_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__127_n_5,derivative1__127_n_6,derivative1__127_n_7,derivative1__126_n_4}),
        .O({derivative1__136_n_4,derivative1__136_n_5,derivative1__136_n_6,derivative1__136_n_7}),
        .S({derivative1_i_1__150_n_0,derivative1_i_2__135_n_0,derivative1_i_3__121_n_0,derivative1_i_4__107_n_0}));
  CARRY4 derivative1__137
       (.CI(derivative1__136_n_0),
        .CO({derivative1__137_n_0,derivative1__137_n_1,derivative1__137_n_2,derivative1__137_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__128_n_5,derivative1__128_n_6,derivative1__128_n_7,derivative1__127_n_4}),
        .O({derivative1__137_n_4,derivative1__137_n_5,derivative1__137_n_6,derivative1__137_n_7}),
        .S({derivative1_i_1__151_n_0,derivative1_i_2__136_n_0,derivative1_i_3__122_n_0,derivative1_i_4__108_n_0}));
  CARRY4 derivative1__138
       (.CI(derivative1__137_n_0),
        .CO({derivative1__138_n_0,derivative1__138_n_1,derivative1__138_n_2,derivative1__138_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__129_n_5,derivative1__129_n_6,derivative1__129_n_7,derivative1__128_n_4}),
        .O({derivative1__138_n_4,derivative1__138_n_5,derivative1__138_n_6,derivative1__138_n_7}),
        .S({derivative1_i_1__152_n_0,derivative1_i_2__137_n_0,derivative1_i_3__123_n_0,derivative1_i_4__109_n_0}));
  CARRY4 derivative1__139
       (.CI(derivative1__138_n_0),
        .CO({derivative1__139_n_0,derivative1__139_n_1,derivative1__139_n_2,derivative1__139_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__130_n_5,derivative1__130_n_6,derivative1__130_n_7,derivative1__129_n_4}),
        .O({derivative1__139_n_4,derivative1__139_n_5,derivative1__139_n_6,derivative1__139_n_7}),
        .S({derivative1_i_1__153_n_0,derivative1_i_2__138_n_0,derivative1_i_3__124_n_0,derivative1_i_4__110_n_0}));
  CARRY4 derivative1__14
       (.CI(derivative1__13_n_0),
        .CO({derivative1__14_n_0,derivative1__14_n_1,derivative1__14_n_2,derivative1__14_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__5_n_6,derivative1__5_n_7,derivative1__4_n_4,derivative1__4_n_5}),
        .O({derivative1__14_n_4,derivative1__14_n_5,derivative1__14_n_6,derivative1__14_n_7}),
        .S({derivative1_i_1__42_n_0,derivative1_i_2__13_n_0,derivative1_i_3__13_n_0,derivative1_i_4__13_n_0}));
  CARRY4 derivative1__140
       (.CI(derivative1__139_n_0),
        .CO({derivative1__140_n_0,derivative1__140_n_1,derivative1__140_n_2,derivative1__140_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__131_n_5,derivative1__131_n_6,derivative1__131_n_7,derivative1__130_n_4}),
        .O({derivative1__140_n_4,derivative1__140_n_5,derivative1__140_n_6,derivative1__140_n_7}),
        .S({derivative1_i_1__154_n_0,derivative1_i_2__139_n_0,derivative1_i_3__125_n_0,derivative1_i_4__111_n_0}));
  CARRY4 derivative1__141
       (.CI(derivative1__140_n_0),
        .CO({derivative1__141_n_0,derivative1__141_n_1,derivative1__141_n_2,derivative1__141_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__132_n_5,derivative1__132_n_6,derivative1__132_n_7,derivative1__131_n_4}),
        .O({derivative1__141_n_4,derivative1__141_n_5,derivative1__141_n_6,derivative1__141_n_7}),
        .S({derivative1_i_1__155_n_0,derivative1_i_2__140_n_0,derivative1_i_3__126_n_0,derivative1_i_4__112_n_0}));
  CARRY4 derivative1__142
       (.CI(derivative1__141_n_0),
        .CO({NLW_derivative1__142_CO_UNCONNECTED[3:2],derivative1__287[16],derivative1__142_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,derivative1__287[17],derivative1__132_n_4}),
        .O({NLW_derivative1__142_O_UNCONNECTED[3:1],derivative1__142_n_7}),
        .S({1'b0,1'b0,derivative1_i_1__156_n_0,derivative1_i_2__141_n_0}));
  CARRY4 derivative1__143
       (.CI(1'b0),
        .CO({derivative1__143_n_0,derivative1__143_n_1,derivative1__143_n_2,derivative1__143_n_3}),
        .CYINIT(derivative1__287[16]),
        .DI({derivative1__134_n_5,derivative1__134_n_6,derivative20_in[15],1'b0}),
        .O({derivative1__143_n_4,derivative1__143_n_5,derivative1__143_n_6,NLW_derivative1__143_O_UNCONNECTED[0]}),
        .S({derivative1_i_2__142_n_0,derivative1_i_3__127_n_0,derivative1_i_4__240_n_0,1'b1}));
  CARRY4 derivative1__144
       (.CI(derivative1__143_n_0),
        .CO({derivative1__144_n_0,derivative1__144_n_1,derivative1__144_n_2,derivative1__144_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__135_n_5,derivative1__135_n_6,derivative1__135_n_7,derivative1__134_n_4}),
        .O({derivative1__144_n_4,derivative1__144_n_5,derivative1__144_n_6,derivative1__144_n_7}),
        .S({derivative1_i_1__157_n_0,derivative1_i_2__143_n_0,derivative1_i_3__128_n_0,derivative1_i_4__113_n_0}));
  CARRY4 derivative1__145
       (.CI(derivative1__144_n_0),
        .CO({derivative1__145_n_0,derivative1__145_n_1,derivative1__145_n_2,derivative1__145_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__136_n_5,derivative1__136_n_6,derivative1__136_n_7,derivative1__135_n_4}),
        .O({derivative1__145_n_4,derivative1__145_n_5,derivative1__145_n_6,derivative1__145_n_7}),
        .S({derivative1_i_1__158_n_0,derivative1_i_2__144_n_0,derivative1_i_3__129_n_0,derivative1_i_4__114_n_0}));
  CARRY4 derivative1__146
       (.CI(derivative1__145_n_0),
        .CO({derivative1__146_n_0,derivative1__146_n_1,derivative1__146_n_2,derivative1__146_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__137_n_5,derivative1__137_n_6,derivative1__137_n_7,derivative1__136_n_4}),
        .O({derivative1__146_n_4,derivative1__146_n_5,derivative1__146_n_6,derivative1__146_n_7}),
        .S({derivative1_i_1__159_n_0,derivative1_i_2__145_n_0,derivative1_i_3__130_n_0,derivative1_i_4__115_n_0}));
  CARRY4 derivative1__147
       (.CI(derivative1__146_n_0),
        .CO({derivative1__147_n_0,derivative1__147_n_1,derivative1__147_n_2,derivative1__147_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__138_n_5,derivative1__138_n_6,derivative1__138_n_7,derivative1__137_n_4}),
        .O({derivative1__147_n_4,derivative1__147_n_5,derivative1__147_n_6,derivative1__147_n_7}),
        .S({derivative1_i_1__160_n_0,derivative1_i_2__146_n_0,derivative1_i_3__131_n_0,derivative1_i_4__116_n_0}));
  CARRY4 derivative1__148
       (.CI(derivative1__147_n_0),
        .CO({derivative1__148_n_0,derivative1__148_n_1,derivative1__148_n_2,derivative1__148_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__139_n_5,derivative1__139_n_6,derivative1__139_n_7,derivative1__138_n_4}),
        .O({derivative1__148_n_4,derivative1__148_n_5,derivative1__148_n_6,derivative1__148_n_7}),
        .S({derivative1_i_1__161_n_0,derivative1_i_2__147_n_0,derivative1_i_3__132_n_0,derivative1_i_4__117_n_0}));
  CARRY4 derivative1__149
       (.CI(derivative1__148_n_0),
        .CO({derivative1__149_n_0,derivative1__149_n_1,derivative1__149_n_2,derivative1__149_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__140_n_5,derivative1__140_n_6,derivative1__140_n_7,derivative1__139_n_4}),
        .O({derivative1__149_n_4,derivative1__149_n_5,derivative1__149_n_6,derivative1__149_n_7}),
        .S({derivative1_i_1__162_n_0,derivative1_i_2__148_n_0,derivative1_i_3__133_n_0,derivative1_i_4__118_n_0}));
  CARRY4 derivative1__15
       (.CI(derivative1__14_n_0),
        .CO({derivative1__15_n_0,derivative1__15_n_1,derivative1__15_n_2,derivative1__15_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__6_n_6,derivative1__6_n_7,derivative1__5_n_4,derivative1__5_n_5}),
        .O({derivative1__15_n_4,derivative1__15_n_5,derivative1__15_n_6,derivative1__15_n_7}),
        .S({derivative1_i_1__43_n_0,derivative1_i_2__14_n_0,derivative1_i_3__14_n_0,derivative1_i_4__14_n_0}));
  CARRY4 derivative1__150
       (.CI(derivative1__149_n_0),
        .CO({derivative1__150_n_0,derivative1__150_n_1,derivative1__150_n_2,derivative1__150_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__141_n_5,derivative1__141_n_6,derivative1__141_n_7,derivative1__140_n_4}),
        .O({derivative1__150_n_4,derivative1__150_n_5,derivative1__150_n_6,derivative1__150_n_7}),
        .S({derivative1_i_1__163_n_0,derivative1_i_2__149_n_0,derivative1_i_3__134_n_0,derivative1_i_4__119_n_0}));
  CARRY4 derivative1__151
       (.CI(derivative1__150_n_0),
        .CO({NLW_derivative1__151_CO_UNCONNECTED[3:2],derivative1__287[15],derivative1__151_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,derivative1__287[16],derivative1__141_n_4}),
        .O({NLW_derivative1__151_O_UNCONNECTED[3:1],derivative1__151_n_7}),
        .S({1'b0,1'b0,derivative1_i_1__164_n_0,derivative1_i_2__150_n_0}));
  CARRY4 derivative1__152
       (.CI(1'b0),
        .CO({derivative1__152_n_0,derivative1__152_n_1,derivative1__152_n_2,derivative1__152_n_3}),
        .CYINIT(derivative1__287[15]),
        .DI({derivative1__143_n_5,derivative1__143_n_6,derivative20_in[14],1'b0}),
        .O({derivative1__152_n_4,derivative1__152_n_5,derivative1__152_n_6,NLW_derivative1__152_O_UNCONNECTED[0]}),
        .S({derivative1_i_2__151_n_0,derivative1_i_3__135_n_0,derivative1_i_4__241_n_0,1'b1}));
  CARRY4 derivative1__153
       (.CI(derivative1__152_n_0),
        .CO({derivative1__153_n_0,derivative1__153_n_1,derivative1__153_n_2,derivative1__153_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__144_n_5,derivative1__144_n_6,derivative1__144_n_7,derivative1__143_n_4}),
        .O({derivative1__153_n_4,derivative1__153_n_5,derivative1__153_n_6,derivative1__153_n_7}),
        .S({derivative1_i_1__165_n_0,derivative1_i_2__152_n_0,derivative1_i_3__136_n_0,derivative1_i_4__120_n_0}));
  CARRY4 derivative1__154
       (.CI(derivative1__153_n_0),
        .CO({derivative1__154_n_0,derivative1__154_n_1,derivative1__154_n_2,derivative1__154_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__145_n_5,derivative1__145_n_6,derivative1__145_n_7,derivative1__144_n_4}),
        .O({derivative1__154_n_4,derivative1__154_n_5,derivative1__154_n_6,derivative1__154_n_7}),
        .S({derivative1_i_1__166_n_0,derivative1_i_2__153_n_0,derivative1_i_3__137_n_0,derivative1_i_4__121_n_0}));
  CARRY4 derivative1__155
       (.CI(derivative1__154_n_0),
        .CO({derivative1__155_n_0,derivative1__155_n_1,derivative1__155_n_2,derivative1__155_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__146_n_5,derivative1__146_n_6,derivative1__146_n_7,derivative1__145_n_4}),
        .O({derivative1__155_n_4,derivative1__155_n_5,derivative1__155_n_6,derivative1__155_n_7}),
        .S({derivative1_i_1__167_n_0,derivative1_i_2__154_n_0,derivative1_i_3__138_n_0,derivative1_i_4__122_n_0}));
  CARRY4 derivative1__156
       (.CI(derivative1__155_n_0),
        .CO({derivative1__156_n_0,derivative1__156_n_1,derivative1__156_n_2,derivative1__156_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__147_n_5,derivative1__147_n_6,derivative1__147_n_7,derivative1__146_n_4}),
        .O({derivative1__156_n_4,derivative1__156_n_5,derivative1__156_n_6,derivative1__156_n_7}),
        .S({derivative1_i_1__168_n_0,derivative1_i_2__155_n_0,derivative1_i_3__139_n_0,derivative1_i_4__123_n_0}));
  CARRY4 derivative1__157
       (.CI(derivative1__156_n_0),
        .CO({derivative1__157_n_0,derivative1__157_n_1,derivative1__157_n_2,derivative1__157_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__148_n_5,derivative1__148_n_6,derivative1__148_n_7,derivative1__147_n_4}),
        .O({derivative1__157_n_4,derivative1__157_n_5,derivative1__157_n_6,derivative1__157_n_7}),
        .S({derivative1_i_1__169_n_0,derivative1_i_2__156_n_0,derivative1_i_3__140_n_0,derivative1_i_4__124_n_0}));
  CARRY4 derivative1__158
       (.CI(derivative1__157_n_0),
        .CO({derivative1__158_n_0,derivative1__158_n_1,derivative1__158_n_2,derivative1__158_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__149_n_5,derivative1__149_n_6,derivative1__149_n_7,derivative1__148_n_4}),
        .O({derivative1__158_n_4,derivative1__158_n_5,derivative1__158_n_6,derivative1__158_n_7}),
        .S({derivative1_i_1__170_n_0,derivative1_i_2__157_n_0,derivative1_i_3__141_n_0,derivative1_i_4__125_n_0}));
  CARRY4 derivative1__159
       (.CI(derivative1__158_n_0),
        .CO({derivative1__159_n_0,derivative1__159_n_1,derivative1__159_n_2,derivative1__159_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__150_n_5,derivative1__150_n_6,derivative1__150_n_7,derivative1__149_n_4}),
        .O({derivative1__159_n_4,derivative1__159_n_5,derivative1__159_n_6,derivative1__159_n_7}),
        .S({derivative1_i_1__171_n_0,derivative1_i_2__158_n_0,derivative1_i_3__142_n_0,derivative1_i_4__126_n_0}));
  CARRY4 derivative1__16
       (.CI(derivative1__15_n_0),
        .CO({NLW_derivative1__16_CO_UNCONNECTED[3:2],derivative1__287[30],derivative1__16_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,derivative1__287[31],derivative1__6_n_5}),
        .O({NLW_derivative1__16_O_UNCONNECTED[3:1],derivative1__16_n_7}),
        .S({1'b0,1'b0,derivative1_i_1__44_n_0,derivative1_i_2__15_n_0}));
  CARRY4 derivative1__160
       (.CI(derivative1__159_n_0),
        .CO({NLW_derivative1__160_CO_UNCONNECTED[3:2],derivative1__287[14],derivative1__160_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,derivative1__287[15],derivative1__150_n_4}),
        .O({NLW_derivative1__160_O_UNCONNECTED[3:1],derivative1__160_n_7}),
        .S({1'b0,1'b0,derivative1_i_1__172_n_0,derivative1_i_2__159_n_0}));
  CARRY4 derivative1__161
       (.CI(1'b0),
        .CO({derivative1__161_n_0,derivative1__161_n_1,derivative1__161_n_2,derivative1__161_n_3}),
        .CYINIT(derivative1__287[14]),
        .DI({derivative1__152_n_5,derivative1__152_n_6,derivative20_in[13],1'b0}),
        .O({derivative1__161_n_4,derivative1__161_n_5,derivative1__161_n_6,NLW_derivative1__161_O_UNCONNECTED[0]}),
        .S({derivative1_i_2__160_n_0,derivative1_i_3__143_n_0,derivative1_i_4__242_n_0,1'b1}));
  CARRY4 derivative1__162
       (.CI(derivative1__161_n_0),
        .CO({derivative1__162_n_0,derivative1__162_n_1,derivative1__162_n_2,derivative1__162_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__153_n_5,derivative1__153_n_6,derivative1__153_n_7,derivative1__152_n_4}),
        .O({derivative1__162_n_4,derivative1__162_n_5,derivative1__162_n_6,derivative1__162_n_7}),
        .S({derivative1_i_1__173_n_0,derivative1_i_2__161_n_0,derivative1_i_3__144_n_0,derivative1_i_4__127_n_0}));
  CARRY4 derivative1__163
       (.CI(derivative1__162_n_0),
        .CO({derivative1__163_n_0,derivative1__163_n_1,derivative1__163_n_2,derivative1__163_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__154_n_5,derivative1__154_n_6,derivative1__154_n_7,derivative1__153_n_4}),
        .O({derivative1__163_n_4,derivative1__163_n_5,derivative1__163_n_6,derivative1__163_n_7}),
        .S({derivative1_i_1__174_n_0,derivative1_i_2__162_n_0,derivative1_i_3__145_n_0,derivative1_i_4__128_n_0}));
  CARRY4 derivative1__164
       (.CI(derivative1__163_n_0),
        .CO({derivative1__164_n_0,derivative1__164_n_1,derivative1__164_n_2,derivative1__164_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__155_n_5,derivative1__155_n_6,derivative1__155_n_7,derivative1__154_n_4}),
        .O({derivative1__164_n_4,derivative1__164_n_5,derivative1__164_n_6,derivative1__164_n_7}),
        .S({derivative1_i_1__175_n_0,derivative1_i_2__163_n_0,derivative1_i_3__146_n_0,derivative1_i_4__129_n_0}));
  CARRY4 derivative1__165
       (.CI(derivative1__164_n_0),
        .CO({derivative1__165_n_0,derivative1__165_n_1,derivative1__165_n_2,derivative1__165_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__156_n_5,derivative1__156_n_6,derivative1__156_n_7,derivative1__155_n_4}),
        .O({derivative1__165_n_4,derivative1__165_n_5,derivative1__165_n_6,derivative1__165_n_7}),
        .S({derivative1_i_1__176_n_0,derivative1_i_2__164_n_0,derivative1_i_3__147_n_0,derivative1_i_4__130_n_0}));
  CARRY4 derivative1__166
       (.CI(derivative1__165_n_0),
        .CO({derivative1__166_n_0,derivative1__166_n_1,derivative1__166_n_2,derivative1__166_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__157_n_5,derivative1__157_n_6,derivative1__157_n_7,derivative1__156_n_4}),
        .O({derivative1__166_n_4,derivative1__166_n_5,derivative1__166_n_6,derivative1__166_n_7}),
        .S({derivative1_i_1__177_n_0,derivative1_i_2__165_n_0,derivative1_i_3__148_n_0,derivative1_i_4__131_n_0}));
  CARRY4 derivative1__167
       (.CI(derivative1__166_n_0),
        .CO({derivative1__167_n_0,derivative1__167_n_1,derivative1__167_n_2,derivative1__167_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__158_n_5,derivative1__158_n_6,derivative1__158_n_7,derivative1__157_n_4}),
        .O({derivative1__167_n_4,derivative1__167_n_5,derivative1__167_n_6,derivative1__167_n_7}),
        .S({derivative1_i_1__178_n_0,derivative1_i_2__166_n_0,derivative1_i_3__149_n_0,derivative1_i_4__132_n_0}));
  CARRY4 derivative1__168
       (.CI(derivative1__167_n_0),
        .CO({derivative1__168_n_0,derivative1__168_n_1,derivative1__168_n_2,derivative1__168_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__159_n_5,derivative1__159_n_6,derivative1__159_n_7,derivative1__158_n_4}),
        .O({derivative1__168_n_4,derivative1__168_n_5,derivative1__168_n_6,derivative1__168_n_7}),
        .S({derivative1_i_1__179_n_0,derivative1_i_2__167_n_0,derivative1_i_3__150_n_0,derivative1_i_4__133_n_0}));
  CARRY4 derivative1__169
       (.CI(derivative1__168_n_0),
        .CO({NLW_derivative1__169_CO_UNCONNECTED[3:2],derivative1__287[13],derivative1__169_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,derivative1__287[14],derivative1__159_n_4}),
        .O({NLW_derivative1__169_O_UNCONNECTED[3:1],derivative1__169_n_7}),
        .S({1'b0,1'b0,derivative1_i_1__180_n_0,derivative1_i_2__168_n_0}));
  CARRY4 derivative1__17
       (.CI(1'b0),
        .CO({derivative1__17_n_0,derivative1__17_n_1,derivative1__17_n_2,derivative1__17_n_3}),
        .CYINIT(derivative1__287[30]),
        .DI({derivative1__8_n_5,derivative1__8_n_6,derivative20_in[29],1'b0}),
        .O({derivative1__17_n_4,derivative1__17_n_5,derivative1__17_n_6,NLW_derivative1__17_O_UNCONNECTED[0]}),
        .S({derivative1_i_2__16_n_0,derivative1_i_3__15_n_0,derivative1_i_4__226_n_0,1'b1}));
  CARRY4 derivative1__170
       (.CI(1'b0),
        .CO({derivative1__170_n_0,derivative1__170_n_1,derivative1__170_n_2,derivative1__170_n_3}),
        .CYINIT(derivative1__287[13]),
        .DI({derivative1__161_n_5,derivative1__161_n_6,derivative20_in[12],1'b0}),
        .O({derivative1__170_n_4,derivative1__170_n_5,derivative1__170_n_6,NLW_derivative1__170_O_UNCONNECTED[0]}),
        .S({derivative1_i_2__169_n_0,derivative1_i_3__151_n_0,derivative1_i_4__243_n_0,1'b1}));
  CARRY4 derivative1__171
       (.CI(derivative1__170_n_0),
        .CO({derivative1__171_n_0,derivative1__171_n_1,derivative1__171_n_2,derivative1__171_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__162_n_5,derivative1__162_n_6,derivative1__162_n_7,derivative1__161_n_4}),
        .O({derivative1__171_n_4,derivative1__171_n_5,derivative1__171_n_6,derivative1__171_n_7}),
        .S({derivative1_i_1__181_n_0,derivative1_i_2__170_n_0,derivative1_i_3__152_n_0,derivative1_i_4__134_n_0}));
  CARRY4 derivative1__172
       (.CI(derivative1__171_n_0),
        .CO({derivative1__172_n_0,derivative1__172_n_1,derivative1__172_n_2,derivative1__172_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__163_n_5,derivative1__163_n_6,derivative1__163_n_7,derivative1__162_n_4}),
        .O({derivative1__172_n_4,derivative1__172_n_5,derivative1__172_n_6,derivative1__172_n_7}),
        .S({derivative1_i_1__182_n_0,derivative1_i_2__171_n_0,derivative1_i_3__153_n_0,derivative1_i_4__135_n_0}));
  CARRY4 derivative1__173
       (.CI(derivative1__172_n_0),
        .CO({derivative1__173_n_0,derivative1__173_n_1,derivative1__173_n_2,derivative1__173_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__164_n_5,derivative1__164_n_6,derivative1__164_n_7,derivative1__163_n_4}),
        .O({derivative1__173_n_4,derivative1__173_n_5,derivative1__173_n_6,derivative1__173_n_7}),
        .S({derivative1_i_1__183_n_0,derivative1_i_2__172_n_0,derivative1_i_3__154_n_0,derivative1_i_4__136_n_0}));
  CARRY4 derivative1__174
       (.CI(derivative1__173_n_0),
        .CO({derivative1__174_n_0,derivative1__174_n_1,derivative1__174_n_2,derivative1__174_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__165_n_5,derivative1__165_n_6,derivative1__165_n_7,derivative1__164_n_4}),
        .O({derivative1__174_n_4,derivative1__174_n_5,derivative1__174_n_6,derivative1__174_n_7}),
        .S({derivative1_i_1__184_n_0,derivative1_i_2__173_n_0,derivative1_i_3__155_n_0,derivative1_i_4__137_n_0}));
  CARRY4 derivative1__175
       (.CI(derivative1__174_n_0),
        .CO({derivative1__175_n_0,derivative1__175_n_1,derivative1__175_n_2,derivative1__175_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__166_n_5,derivative1__166_n_6,derivative1__166_n_7,derivative1__165_n_4}),
        .O({derivative1__175_n_4,derivative1__175_n_5,derivative1__175_n_6,derivative1__175_n_7}),
        .S({derivative1_i_1__185_n_0,derivative1_i_2__174_n_0,derivative1_i_3__156_n_0,derivative1_i_4__138_n_0}));
  CARRY4 derivative1__176
       (.CI(derivative1__175_n_0),
        .CO({derivative1__176_n_0,derivative1__176_n_1,derivative1__176_n_2,derivative1__176_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__167_n_5,derivative1__167_n_6,derivative1__167_n_7,derivative1__166_n_4}),
        .O({derivative1__176_n_4,derivative1__176_n_5,derivative1__176_n_6,derivative1__176_n_7}),
        .S({derivative1_i_1__186_n_0,derivative1_i_2__175_n_0,derivative1_i_3__157_n_0,derivative1_i_4__139_n_0}));
  CARRY4 derivative1__177
       (.CI(derivative1__176_n_0),
        .CO({derivative1__177_n_0,derivative1__177_n_1,derivative1__177_n_2,derivative1__177_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__168_n_5,derivative1__168_n_6,derivative1__168_n_7,derivative1__167_n_4}),
        .O({derivative1__177_n_4,derivative1__177_n_5,derivative1__177_n_6,derivative1__177_n_7}),
        .S({derivative1_i_1__187_n_0,derivative1_i_2__176_n_0,derivative1_i_3__158_n_0,derivative1_i_4__140_n_0}));
  CARRY4 derivative1__178
       (.CI(derivative1__177_n_0),
        .CO({NLW_derivative1__178_CO_UNCONNECTED[3:2],derivative1__287[12],derivative1__178_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,derivative1__287[13],derivative1__168_n_4}),
        .O({NLW_derivative1__178_O_UNCONNECTED[3:1],derivative1__178_n_7}),
        .S({1'b0,1'b0,derivative1_i_1__188_n_0,derivative1_i_2__177_n_0}));
  CARRY4 derivative1__179
       (.CI(1'b0),
        .CO({derivative1__179_n_0,derivative1__179_n_1,derivative1__179_n_2,derivative1__179_n_3}),
        .CYINIT(derivative1__287[12]),
        .DI({derivative1__170_n_5,derivative1__170_n_6,derivative20_in[11],1'b0}),
        .O({derivative1__179_n_4,derivative1__179_n_5,derivative1__179_n_6,NLW_derivative1__179_O_UNCONNECTED[0]}),
        .S({derivative1_i_2__178_n_0,derivative1_i_3__159_n_0,derivative1_i_4__244_n_0,1'b1}));
  CARRY4 derivative1__18
       (.CI(derivative1__17_n_0),
        .CO({derivative1__18_n_0,derivative1__18_n_1,derivative1__18_n_2,derivative1__18_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__9_n_5,derivative1__9_n_6,derivative1__9_n_7,derivative1__8_n_4}),
        .O({derivative1__18_n_4,derivative1__18_n_5,derivative1__18_n_6,derivative1__18_n_7}),
        .S({derivative1_i_1__45_n_0,derivative1_i_2__17_n_0,derivative1_i_3__16_n_0,derivative1_i_4__15_n_0}));
  CARRY4 derivative1__180
       (.CI(derivative1__179_n_0),
        .CO({derivative1__180_n_0,derivative1__180_n_1,derivative1__180_n_2,derivative1__180_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__171_n_5,derivative1__171_n_6,derivative1__171_n_7,derivative1__170_n_4}),
        .O({derivative1__180_n_4,derivative1__180_n_5,derivative1__180_n_6,derivative1__180_n_7}),
        .S({derivative1_i_1__189_n_0,derivative1_i_2__179_n_0,derivative1_i_3__160_n_0,derivative1_i_4__141_n_0}));
  CARRY4 derivative1__181
       (.CI(derivative1__180_n_0),
        .CO({derivative1__181_n_0,derivative1__181_n_1,derivative1__181_n_2,derivative1__181_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__172_n_5,derivative1__172_n_6,derivative1__172_n_7,derivative1__171_n_4}),
        .O({derivative1__181_n_4,derivative1__181_n_5,derivative1__181_n_6,derivative1__181_n_7}),
        .S({derivative1_i_1__190_n_0,derivative1_i_2__180_n_0,derivative1_i_3__161_n_0,derivative1_i_4__142_n_0}));
  CARRY4 derivative1__182
       (.CI(derivative1__181_n_0),
        .CO({derivative1__182_n_0,derivative1__182_n_1,derivative1__182_n_2,derivative1__182_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__173_n_5,derivative1__173_n_6,derivative1__173_n_7,derivative1__172_n_4}),
        .O({derivative1__182_n_4,derivative1__182_n_5,derivative1__182_n_6,derivative1__182_n_7}),
        .S({derivative1_i_1__191_n_0,derivative1_i_2__181_n_0,derivative1_i_3__162_n_0,derivative1_i_4__143_n_0}));
  CARRY4 derivative1__183
       (.CI(derivative1__182_n_0),
        .CO({derivative1__183_n_0,derivative1__183_n_1,derivative1__183_n_2,derivative1__183_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__174_n_5,derivative1__174_n_6,derivative1__174_n_7,derivative1__173_n_4}),
        .O({derivative1__183_n_4,derivative1__183_n_5,derivative1__183_n_6,derivative1__183_n_7}),
        .S({derivative1_i_1__192_n_0,derivative1_i_2__182_n_0,derivative1_i_3__163_n_0,derivative1_i_4__144_n_0}));
  CARRY4 derivative1__184
       (.CI(derivative1__183_n_0),
        .CO({derivative1__184_n_0,derivative1__184_n_1,derivative1__184_n_2,derivative1__184_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__175_n_5,derivative1__175_n_6,derivative1__175_n_7,derivative1__174_n_4}),
        .O({derivative1__184_n_4,derivative1__184_n_5,derivative1__184_n_6,derivative1__184_n_7}),
        .S({derivative1_i_1__193_n_0,derivative1_i_2__183_n_0,derivative1_i_3__164_n_0,derivative1_i_4__145_n_0}));
  CARRY4 derivative1__185
       (.CI(derivative1__184_n_0),
        .CO({derivative1__185_n_0,derivative1__185_n_1,derivative1__185_n_2,derivative1__185_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__176_n_5,derivative1__176_n_6,derivative1__176_n_7,derivative1__175_n_4}),
        .O({derivative1__185_n_4,derivative1__185_n_5,derivative1__185_n_6,derivative1__185_n_7}),
        .S({derivative1_i_1__194_n_0,derivative1_i_2__184_n_0,derivative1_i_3__165_n_0,derivative1_i_4__146_n_0}));
  CARRY4 derivative1__186
       (.CI(derivative1__185_n_0),
        .CO({derivative1__186_n_0,derivative1__186_n_1,derivative1__186_n_2,derivative1__186_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__177_n_5,derivative1__177_n_6,derivative1__177_n_7,derivative1__176_n_4}),
        .O({derivative1__186_n_4,derivative1__186_n_5,derivative1__186_n_6,derivative1__186_n_7}),
        .S({derivative1_i_1__195_n_0,derivative1_i_2__185_n_0,derivative1_i_3__166_n_0,derivative1_i_4__147_n_0}));
  CARRY4 derivative1__187
       (.CI(derivative1__186_n_0),
        .CO({NLW_derivative1__187_CO_UNCONNECTED[3:2],derivative1__287[11],derivative1__187_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,derivative1__287[12],derivative1__177_n_4}),
        .O({NLW_derivative1__187_O_UNCONNECTED[3:1],derivative1__187_n_7}),
        .S({1'b0,1'b0,derivative1_i_1__196_n_0,derivative1_i_2__186_n_0}));
  CARRY4 derivative1__188
       (.CI(1'b0),
        .CO({derivative1__188_n_0,derivative1__188_n_1,derivative1__188_n_2,derivative1__188_n_3}),
        .CYINIT(derivative1__287[11]),
        .DI({derivative1__179_n_5,derivative1__179_n_6,derivative20_in[10],1'b0}),
        .O({derivative1__188_n_4,derivative1__188_n_5,derivative1__188_n_6,NLW_derivative1__188_O_UNCONNECTED[0]}),
        .S({derivative1_i_2__187_n_0,derivative1_i_3__167_n_0,derivative1_i_4__245_n_0,1'b1}));
  CARRY4 derivative1__189
       (.CI(derivative1__188_n_0),
        .CO({derivative1__189_n_0,derivative1__189_n_1,derivative1__189_n_2,derivative1__189_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__180_n_5,derivative1__180_n_6,derivative1__180_n_7,derivative1__179_n_4}),
        .O({derivative1__189_n_4,derivative1__189_n_5,derivative1__189_n_6,derivative1__189_n_7}),
        .S({derivative1_i_1__197_n_0,derivative1_i_2__188_n_0,derivative1_i_3__168_n_0,derivative1_i_4__148_n_0}));
  CARRY4 derivative1__19
       (.CI(derivative1__18_n_0),
        .CO({derivative1__19_n_0,derivative1__19_n_1,derivative1__19_n_2,derivative1__19_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__10_n_5,derivative1__10_n_6,derivative1__10_n_7,derivative1__9_n_4}),
        .O({derivative1__19_n_4,derivative1__19_n_5,derivative1__19_n_6,derivative1__19_n_7}),
        .S({derivative1_i_1__46_n_0,derivative1_i_2__18_n_0,derivative1_i_3__17_n_0,derivative1_i_4__16_n_0}));
  CARRY4 derivative1__190
       (.CI(derivative1__189_n_0),
        .CO({derivative1__190_n_0,derivative1__190_n_1,derivative1__190_n_2,derivative1__190_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__181_n_5,derivative1__181_n_6,derivative1__181_n_7,derivative1__180_n_4}),
        .O({derivative1__190_n_4,derivative1__190_n_5,derivative1__190_n_6,derivative1__190_n_7}),
        .S({derivative1_i_1__198_n_0,derivative1_i_2__189_n_0,derivative1_i_3__169_n_0,derivative1_i_4__149_n_0}));
  CARRY4 derivative1__191
       (.CI(derivative1__190_n_0),
        .CO({derivative1__191_n_0,derivative1__191_n_1,derivative1__191_n_2,derivative1__191_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__182_n_5,derivative1__182_n_6,derivative1__182_n_7,derivative1__181_n_4}),
        .O({derivative1__191_n_4,derivative1__191_n_5,derivative1__191_n_6,derivative1__191_n_7}),
        .S({derivative1_i_1__199_n_0,derivative1_i_2__190_n_0,derivative1_i_3__170_n_0,derivative1_i_4__150_n_0}));
  CARRY4 derivative1__192
       (.CI(derivative1__191_n_0),
        .CO({derivative1__192_n_0,derivative1__192_n_1,derivative1__192_n_2,derivative1__192_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__183_n_5,derivative1__183_n_6,derivative1__183_n_7,derivative1__182_n_4}),
        .O({derivative1__192_n_4,derivative1__192_n_5,derivative1__192_n_6,derivative1__192_n_7}),
        .S({derivative1_i_1__200_n_0,derivative1_i_2__191_n_0,derivative1_i_3__171_n_0,derivative1_i_4__151_n_0}));
  CARRY4 derivative1__193
       (.CI(derivative1__192_n_0),
        .CO({derivative1__193_n_0,derivative1__193_n_1,derivative1__193_n_2,derivative1__193_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__184_n_5,derivative1__184_n_6,derivative1__184_n_7,derivative1__183_n_4}),
        .O({derivative1__193_n_4,derivative1__193_n_5,derivative1__193_n_6,derivative1__193_n_7}),
        .S({derivative1_i_1__201_n_0,derivative1_i_2__192_n_0,derivative1_i_3__172_n_0,derivative1_i_4__152_n_0}));
  CARRY4 derivative1__194
       (.CI(derivative1__193_n_0),
        .CO({derivative1__194_n_0,derivative1__194_n_1,derivative1__194_n_2,derivative1__194_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__185_n_5,derivative1__185_n_6,derivative1__185_n_7,derivative1__184_n_4}),
        .O({derivative1__194_n_4,derivative1__194_n_5,derivative1__194_n_6,derivative1__194_n_7}),
        .S({derivative1_i_1__202_n_0,derivative1_i_2__193_n_0,derivative1_i_3__173_n_0,derivative1_i_4__153_n_0}));
  CARRY4 derivative1__195
       (.CI(derivative1__194_n_0),
        .CO({derivative1__195_n_0,derivative1__195_n_1,derivative1__195_n_2,derivative1__195_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__186_n_5,derivative1__186_n_6,derivative1__186_n_7,derivative1__185_n_4}),
        .O({derivative1__195_n_4,derivative1__195_n_5,derivative1__195_n_6,derivative1__195_n_7}),
        .S({derivative1_i_1__203_n_0,derivative1_i_2__194_n_0,derivative1_i_3__174_n_0,derivative1_i_4__154_n_0}));
  CARRY4 derivative1__196
       (.CI(derivative1__195_n_0),
        .CO({NLW_derivative1__196_CO_UNCONNECTED[3:2],derivative1__287[10],derivative1__196_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,derivative1__287[11],derivative1__186_n_4}),
        .O({NLW_derivative1__196_O_UNCONNECTED[3:1],derivative1__196_n_7}),
        .S({1'b0,1'b0,derivative1_i_1__204_n_0,derivative1_i_2__195_n_0}));
  CARRY4 derivative1__197
       (.CI(1'b0),
        .CO({derivative1__197_n_0,derivative1__197_n_1,derivative1__197_n_2,derivative1__197_n_3}),
        .CYINIT(derivative1__287[10]),
        .DI({derivative1__188_n_5,derivative1__188_n_6,derivative20_in[9],1'b0}),
        .O({derivative1__197_n_4,derivative1__197_n_5,derivative1__197_n_6,NLW_derivative1__197_O_UNCONNECTED[0]}),
        .S({derivative1_i_2__196_n_0,derivative1_i_3__175_n_0,derivative1_i_4__246_n_0,1'b1}));
  CARRY4 derivative1__198
       (.CI(derivative1__197_n_0),
        .CO({derivative1__198_n_0,derivative1__198_n_1,derivative1__198_n_2,derivative1__198_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__189_n_5,derivative1__189_n_6,derivative1__189_n_7,derivative1__188_n_4}),
        .O({derivative1__198_n_4,derivative1__198_n_5,derivative1__198_n_6,derivative1__198_n_7}),
        .S({derivative1_i_1__205_n_0,derivative1_i_2__197_n_0,derivative1_i_3__176_n_0,derivative1_i_4__155_n_0}));
  CARRY4 derivative1__199
       (.CI(derivative1__198_n_0),
        .CO({derivative1__199_n_0,derivative1__199_n_1,derivative1__199_n_2,derivative1__199_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__190_n_5,derivative1__190_n_6,derivative1__190_n_7,derivative1__189_n_4}),
        .O({derivative1__199_n_4,derivative1__199_n_5,derivative1__199_n_6,derivative1__199_n_7}),
        .S({derivative1_i_1__206_n_0,derivative1_i_2__198_n_0,derivative1_i_3__177_n_0,derivative1_i_4__156_n_0}));
  CARRY4 derivative1__2
       (.CI(derivative1__1_n_0),
        .CO({derivative1__2_n_0,derivative1__2_n_1,derivative1__2_n_2,derivative1__2_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1_i_1__2_n_0,derivative1_i_2__2_n_0,derivative1_i_3__2_n_0,derivative1_i_4__1_n_0}),
        .O({derivative1__2_n_4,derivative1__2_n_5,derivative1__2_n_6,derivative1__2_n_7}),
        .S({derivative1_i_5__17_n_0,derivative1_i_6__17_n_0,derivative1_i_7__16_n_0,derivative1_i_8__15_n_0}));
  CARRY4 derivative1__20
       (.CI(derivative1__19_n_0),
        .CO({derivative1__20_n_0,derivative1__20_n_1,derivative1__20_n_2,derivative1__20_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__11_n_5,derivative1__11_n_6,derivative1__11_n_7,derivative1__10_n_4}),
        .O({derivative1__20_n_4,derivative1__20_n_5,derivative1__20_n_6,derivative1__20_n_7}),
        .S({derivative1_i_1__47_n_0,derivative1_i_2__19_n_0,derivative1_i_3__18_n_0,derivative1_i_4__17_n_0}));
  CARRY4 derivative1__200
       (.CI(derivative1__199_n_0),
        .CO({derivative1__200_n_0,derivative1__200_n_1,derivative1__200_n_2,derivative1__200_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__191_n_5,derivative1__191_n_6,derivative1__191_n_7,derivative1__190_n_4}),
        .O({derivative1__200_n_4,derivative1__200_n_5,derivative1__200_n_6,derivative1__200_n_7}),
        .S({derivative1_i_1__207_n_0,derivative1_i_2__199_n_0,derivative1_i_3__178_n_0,derivative1_i_4__157_n_0}));
  CARRY4 derivative1__201
       (.CI(derivative1__200_n_0),
        .CO({derivative1__201_n_0,derivative1__201_n_1,derivative1__201_n_2,derivative1__201_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__192_n_5,derivative1__192_n_6,derivative1__192_n_7,derivative1__191_n_4}),
        .O({derivative1__201_n_4,derivative1__201_n_5,derivative1__201_n_6,derivative1__201_n_7}),
        .S({derivative1_i_1__208_n_0,derivative1_i_2__200_n_0,derivative1_i_3__179_n_0,derivative1_i_4__158_n_0}));
  CARRY4 derivative1__202
       (.CI(derivative1__201_n_0),
        .CO({derivative1__202_n_0,derivative1__202_n_1,derivative1__202_n_2,derivative1__202_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__193_n_5,derivative1__193_n_6,derivative1__193_n_7,derivative1__192_n_4}),
        .O({derivative1__202_n_4,derivative1__202_n_5,derivative1__202_n_6,derivative1__202_n_7}),
        .S({derivative1_i_1__209_n_0,derivative1_i_2__201_n_0,derivative1_i_3__180_n_0,derivative1_i_4__159_n_0}));
  CARRY4 derivative1__203
       (.CI(derivative1__202_n_0),
        .CO({derivative1__203_n_0,derivative1__203_n_1,derivative1__203_n_2,derivative1__203_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__194_n_5,derivative1__194_n_6,derivative1__194_n_7,derivative1__193_n_4}),
        .O({derivative1__203_n_4,derivative1__203_n_5,derivative1__203_n_6,derivative1__203_n_7}),
        .S({derivative1_i_1__210_n_0,derivative1_i_2__202_n_0,derivative1_i_3__181_n_0,derivative1_i_4__160_n_0}));
  CARRY4 derivative1__204
       (.CI(derivative1__203_n_0),
        .CO({derivative1__204_n_0,derivative1__204_n_1,derivative1__204_n_2,derivative1__204_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__195_n_5,derivative1__195_n_6,derivative1__195_n_7,derivative1__194_n_4}),
        .O({derivative1__204_n_4,derivative1__204_n_5,derivative1__204_n_6,derivative1__204_n_7}),
        .S({derivative1_i_1__211_n_0,derivative1_i_2__203_n_0,derivative1_i_3__182_n_0,derivative1_i_4__161_n_0}));
  CARRY4 derivative1__205
       (.CI(derivative1__204_n_0),
        .CO({NLW_derivative1__205_CO_UNCONNECTED[3:2],derivative1__287[9],derivative1__205_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,derivative1__287[10],derivative1__195_n_4}),
        .O({NLW_derivative1__205_O_UNCONNECTED[3:1],derivative1__205_n_7}),
        .S({1'b0,1'b0,derivative1_i_1__212_n_0,derivative1_i_2__204_n_0}));
  CARRY4 derivative1__206
       (.CI(1'b0),
        .CO({derivative1__206_n_0,derivative1__206_n_1,derivative1__206_n_2,derivative1__206_n_3}),
        .CYINIT(derivative1__287[9]),
        .DI({derivative1__197_n_5,derivative1__197_n_6,derivative20_in[8],1'b0}),
        .O({derivative1__206_n_4,derivative1__206_n_5,derivative1__206_n_6,NLW_derivative1__206_O_UNCONNECTED[0]}),
        .S({derivative1_i_2__205_n_0,derivative1_i_3__183_n_0,derivative1_i_4__247_n_0,1'b1}));
  CARRY4 derivative1__207
       (.CI(derivative1__206_n_0),
        .CO({derivative1__207_n_0,derivative1__207_n_1,derivative1__207_n_2,derivative1__207_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__198_n_5,derivative1__198_n_6,derivative1__198_n_7,derivative1__197_n_4}),
        .O({derivative1__207_n_4,derivative1__207_n_5,derivative1__207_n_6,derivative1__207_n_7}),
        .S({derivative1_i_1__213_n_0,derivative1_i_2__206_n_0,derivative1_i_3__184_n_0,derivative1_i_4__162_n_0}));
  CARRY4 derivative1__208
       (.CI(derivative1__207_n_0),
        .CO({derivative1__208_n_0,derivative1__208_n_1,derivative1__208_n_2,derivative1__208_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__199_n_5,derivative1__199_n_6,derivative1__199_n_7,derivative1__198_n_4}),
        .O({derivative1__208_n_4,derivative1__208_n_5,derivative1__208_n_6,derivative1__208_n_7}),
        .S({derivative1_i_1__214_n_0,derivative1_i_2__207_n_0,derivative1_i_3__185_n_0,derivative1_i_4__163_n_0}));
  CARRY4 derivative1__209
       (.CI(derivative1__208_n_0),
        .CO({derivative1__209_n_0,derivative1__209_n_1,derivative1__209_n_2,derivative1__209_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__200_n_5,derivative1__200_n_6,derivative1__200_n_7,derivative1__199_n_4}),
        .O({derivative1__209_n_4,derivative1__209_n_5,derivative1__209_n_6,derivative1__209_n_7}),
        .S({derivative1_i_1__215_n_0,derivative1_i_2__208_n_0,derivative1_i_3__186_n_0,derivative1_i_4__164_n_0}));
  CARRY4 derivative1__21
       (.CI(derivative1__20_n_0),
        .CO({derivative1__21_n_0,derivative1__21_n_1,derivative1__21_n_2,derivative1__21_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__12_n_5,derivative1__12_n_6,derivative1__12_n_7,derivative1__11_n_4}),
        .O({derivative1__21_n_4,derivative1__21_n_5,derivative1__21_n_6,derivative1__21_n_7}),
        .S({derivative1_i_1__48_n_0,derivative1_i_2__20_n_0,derivative1_i_3__19_n_0,derivative1_i_4__18_n_0}));
  CARRY4 derivative1__210
       (.CI(derivative1__209_n_0),
        .CO({derivative1__210_n_0,derivative1__210_n_1,derivative1__210_n_2,derivative1__210_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__201_n_5,derivative1__201_n_6,derivative1__201_n_7,derivative1__200_n_4}),
        .O({derivative1__210_n_4,derivative1__210_n_5,derivative1__210_n_6,derivative1__210_n_7}),
        .S({derivative1_i_1__216_n_0,derivative1_i_2__209_n_0,derivative1_i_3__187_n_0,derivative1_i_4__165_n_0}));
  CARRY4 derivative1__211
       (.CI(derivative1__210_n_0),
        .CO({derivative1__211_n_0,derivative1__211_n_1,derivative1__211_n_2,derivative1__211_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__202_n_5,derivative1__202_n_6,derivative1__202_n_7,derivative1__201_n_4}),
        .O({derivative1__211_n_4,derivative1__211_n_5,derivative1__211_n_6,derivative1__211_n_7}),
        .S({derivative1_i_1__217_n_0,derivative1_i_2__210_n_0,derivative1_i_3__188_n_0,derivative1_i_4__166_n_0}));
  CARRY4 derivative1__212
       (.CI(derivative1__211_n_0),
        .CO({derivative1__212_n_0,derivative1__212_n_1,derivative1__212_n_2,derivative1__212_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__203_n_5,derivative1__203_n_6,derivative1__203_n_7,derivative1__202_n_4}),
        .O({derivative1__212_n_4,derivative1__212_n_5,derivative1__212_n_6,derivative1__212_n_7}),
        .S({derivative1_i_1__218_n_0,derivative1_i_2__211_n_0,derivative1_i_3__189_n_0,derivative1_i_4__167_n_0}));
  CARRY4 derivative1__213
       (.CI(derivative1__212_n_0),
        .CO({derivative1__213_n_0,derivative1__213_n_1,derivative1__213_n_2,derivative1__213_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__204_n_5,derivative1__204_n_6,derivative1__204_n_7,derivative1__203_n_4}),
        .O({derivative1__213_n_4,derivative1__213_n_5,derivative1__213_n_6,derivative1__213_n_7}),
        .S({derivative1_i_1__219_n_0,derivative1_i_2__212_n_0,derivative1_i_3__190_n_0,derivative1_i_4__168_n_0}));
  CARRY4 derivative1__214
       (.CI(derivative1__213_n_0),
        .CO({NLW_derivative1__214_CO_UNCONNECTED[3:2],derivative1__287[8],derivative1__214_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,derivative1__287[9],derivative1__204_n_4}),
        .O({NLW_derivative1__214_O_UNCONNECTED[3:1],derivative1__214_n_7}),
        .S({1'b0,1'b0,derivative1_i_1__220_n_0,derivative1_i_2__213_n_0}));
  CARRY4 derivative1__215
       (.CI(1'b0),
        .CO({derivative1__215_n_0,derivative1__215_n_1,derivative1__215_n_2,derivative1__215_n_3}),
        .CYINIT(derivative1__287[8]),
        .DI({derivative1__206_n_5,derivative1__206_n_6,derivative20_in[7],1'b0}),
        .O({derivative1__215_n_4,derivative1__215_n_5,derivative1__215_n_6,NLW_derivative1__215_O_UNCONNECTED[0]}),
        .S({derivative1_i_2__214_n_0,derivative1_i_3__191_n_0,derivative1_i_4__248_n_0,1'b1}));
  CARRY4 derivative1__216
       (.CI(derivative1__215_n_0),
        .CO({derivative1__216_n_0,derivative1__216_n_1,derivative1__216_n_2,derivative1__216_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__207_n_5,derivative1__207_n_6,derivative1__207_n_7,derivative1__206_n_4}),
        .O({derivative1__216_n_4,derivative1__216_n_5,derivative1__216_n_6,derivative1__216_n_7}),
        .S({derivative1_i_1__221_n_0,derivative1_i_2__215_n_0,derivative1_i_3__192_n_0,derivative1_i_4__169_n_0}));
  CARRY4 derivative1__217
       (.CI(derivative1__216_n_0),
        .CO({derivative1__217_n_0,derivative1__217_n_1,derivative1__217_n_2,derivative1__217_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__208_n_5,derivative1__208_n_6,derivative1__208_n_7,derivative1__207_n_4}),
        .O({derivative1__217_n_4,derivative1__217_n_5,derivative1__217_n_6,derivative1__217_n_7}),
        .S({derivative1_i_1__222_n_0,derivative1_i_2__216_n_0,derivative1_i_3__193_n_0,derivative1_i_4__170_n_0}));
  CARRY4 derivative1__218
       (.CI(derivative1__217_n_0),
        .CO({derivative1__218_n_0,derivative1__218_n_1,derivative1__218_n_2,derivative1__218_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__209_n_5,derivative1__209_n_6,derivative1__209_n_7,derivative1__208_n_4}),
        .O({derivative1__218_n_4,derivative1__218_n_5,derivative1__218_n_6,derivative1__218_n_7}),
        .S({derivative1_i_1__223_n_0,derivative1_i_2__217_n_0,derivative1_i_3__194_n_0,derivative1_i_4__171_n_0}));
  CARRY4 derivative1__219
       (.CI(derivative1__218_n_0),
        .CO({derivative1__219_n_0,derivative1__219_n_1,derivative1__219_n_2,derivative1__219_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__210_n_5,derivative1__210_n_6,derivative1__210_n_7,derivative1__209_n_4}),
        .O({derivative1__219_n_4,derivative1__219_n_5,derivative1__219_n_6,derivative1__219_n_7}),
        .S({derivative1_i_1__224_n_0,derivative1_i_2__218_n_0,derivative1_i_3__195_n_0,derivative1_i_4__172_n_0}));
  CARRY4 derivative1__22
       (.CI(derivative1__21_n_0),
        .CO({derivative1__22_n_0,derivative1__22_n_1,derivative1__22_n_2,derivative1__22_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__13_n_5,derivative1__13_n_6,derivative1__13_n_7,derivative1__12_n_4}),
        .O({derivative1__22_n_4,derivative1__22_n_5,derivative1__22_n_6,derivative1__22_n_7}),
        .S({derivative1_i_1__49_n_0,derivative1_i_2__21_n_0,derivative1_i_3__20_n_0,derivative1_i_4__19_n_0}));
  CARRY4 derivative1__220
       (.CI(derivative1__219_n_0),
        .CO({derivative1__220_n_0,derivative1__220_n_1,derivative1__220_n_2,derivative1__220_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__211_n_5,derivative1__211_n_6,derivative1__211_n_7,derivative1__210_n_4}),
        .O({derivative1__220_n_4,derivative1__220_n_5,derivative1__220_n_6,derivative1__220_n_7}),
        .S({derivative1_i_1__225_n_0,derivative1_i_2__219_n_0,derivative1_i_3__196_n_0,derivative1_i_4__173_n_0}));
  CARRY4 derivative1__221
       (.CI(derivative1__220_n_0),
        .CO({derivative1__221_n_0,derivative1__221_n_1,derivative1__221_n_2,derivative1__221_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__212_n_5,derivative1__212_n_6,derivative1__212_n_7,derivative1__211_n_4}),
        .O({derivative1__221_n_4,derivative1__221_n_5,derivative1__221_n_6,derivative1__221_n_7}),
        .S({derivative1_i_1__226_n_0,derivative1_i_2__220_n_0,derivative1_i_3__197_n_0,derivative1_i_4__174_n_0}));
  CARRY4 derivative1__222
       (.CI(derivative1__221_n_0),
        .CO({derivative1__222_n_0,derivative1__222_n_1,derivative1__222_n_2,derivative1__222_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__213_n_5,derivative1__213_n_6,derivative1__213_n_7,derivative1__212_n_4}),
        .O({derivative1__222_n_4,derivative1__222_n_5,derivative1__222_n_6,derivative1__222_n_7}),
        .S({derivative1_i_1__227_n_0,derivative1_i_2__221_n_0,derivative1_i_3__198_n_0,derivative1_i_4__175_n_0}));
  CARRY4 derivative1__223
       (.CI(derivative1__222_n_0),
        .CO({NLW_derivative1__223_CO_UNCONNECTED[3:2],derivative1__287[7],derivative1__223_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,derivative1__287[8],derivative1__213_n_4}),
        .O({NLW_derivative1__223_O_UNCONNECTED[3:1],derivative1__223_n_7}),
        .S({1'b0,1'b0,derivative1_i_1__228_n_0,derivative1_i_2__222_n_0}));
  CARRY4 derivative1__224
       (.CI(1'b0),
        .CO({derivative1__224_n_0,derivative1__224_n_1,derivative1__224_n_2,derivative1__224_n_3}),
        .CYINIT(derivative1__287[7]),
        .DI({derivative1__215_n_5,derivative1__215_n_6,derivative20_in[6],1'b0}),
        .O({derivative1__224_n_4,derivative1__224_n_5,derivative1__224_n_6,NLW_derivative1__224_O_UNCONNECTED[0]}),
        .S({derivative1_i_2__223_n_0,derivative1_i_3__199_n_0,derivative1_i_4__249_n_0,1'b1}));
  CARRY4 derivative1__225
       (.CI(derivative1__224_n_0),
        .CO({derivative1__225_n_0,derivative1__225_n_1,derivative1__225_n_2,derivative1__225_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__216_n_5,derivative1__216_n_6,derivative1__216_n_7,derivative1__215_n_4}),
        .O({derivative1__225_n_4,derivative1__225_n_5,derivative1__225_n_6,derivative1__225_n_7}),
        .S({derivative1_i_1__229_n_0,derivative1_i_2__224_n_0,derivative1_i_3__200_n_0,derivative1_i_4__176_n_0}));
  CARRY4 derivative1__226
       (.CI(derivative1__225_n_0),
        .CO({derivative1__226_n_0,derivative1__226_n_1,derivative1__226_n_2,derivative1__226_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__217_n_5,derivative1__217_n_6,derivative1__217_n_7,derivative1__216_n_4}),
        .O({derivative1__226_n_4,derivative1__226_n_5,derivative1__226_n_6,derivative1__226_n_7}),
        .S({derivative1_i_1__230_n_0,derivative1_i_2__225_n_0,derivative1_i_3__201_n_0,derivative1_i_4__177_n_0}));
  CARRY4 derivative1__227
       (.CI(derivative1__226_n_0),
        .CO({derivative1__227_n_0,derivative1__227_n_1,derivative1__227_n_2,derivative1__227_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__218_n_5,derivative1__218_n_6,derivative1__218_n_7,derivative1__217_n_4}),
        .O({derivative1__227_n_4,derivative1__227_n_5,derivative1__227_n_6,derivative1__227_n_7}),
        .S({derivative1_i_1__231_n_0,derivative1_i_2__226_n_0,derivative1_i_3__202_n_0,derivative1_i_4__178_n_0}));
  CARRY4 derivative1__228
       (.CI(derivative1__227_n_0),
        .CO({derivative1__228_n_0,derivative1__228_n_1,derivative1__228_n_2,derivative1__228_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__219_n_5,derivative1__219_n_6,derivative1__219_n_7,derivative1__218_n_4}),
        .O({derivative1__228_n_4,derivative1__228_n_5,derivative1__228_n_6,derivative1__228_n_7}),
        .S({derivative1_i_1__232_n_0,derivative1_i_2__227_n_0,derivative1_i_3__203_n_0,derivative1_i_4__179_n_0}));
  CARRY4 derivative1__229
       (.CI(derivative1__228_n_0),
        .CO({derivative1__229_n_0,derivative1__229_n_1,derivative1__229_n_2,derivative1__229_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__220_n_5,derivative1__220_n_6,derivative1__220_n_7,derivative1__219_n_4}),
        .O({derivative1__229_n_4,derivative1__229_n_5,derivative1__229_n_6,derivative1__229_n_7}),
        .S({derivative1_i_1__233_n_0,derivative1_i_2__228_n_0,derivative1_i_3__204_n_0,derivative1_i_4__180_n_0}));
  CARRY4 derivative1__23
       (.CI(derivative1__22_n_0),
        .CO({derivative1__23_n_0,derivative1__23_n_1,derivative1__23_n_2,derivative1__23_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__14_n_5,derivative1__14_n_6,derivative1__14_n_7,derivative1__13_n_4}),
        .O({derivative1__23_n_4,derivative1__23_n_5,derivative1__23_n_6,derivative1__23_n_7}),
        .S({derivative1_i_1__50_n_0,derivative1_i_2__22_n_0,derivative1_i_3__21_n_0,derivative1_i_4__20_n_0}));
  CARRY4 derivative1__230
       (.CI(derivative1__229_n_0),
        .CO({derivative1__230_n_0,derivative1__230_n_1,derivative1__230_n_2,derivative1__230_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__221_n_5,derivative1__221_n_6,derivative1__221_n_7,derivative1__220_n_4}),
        .O({derivative1__230_n_4,derivative1__230_n_5,derivative1__230_n_6,derivative1__230_n_7}),
        .S({derivative1_i_1__234_n_0,derivative1_i_2__229_n_0,derivative1_i_3__205_n_0,derivative1_i_4__181_n_0}));
  CARRY4 derivative1__231
       (.CI(derivative1__230_n_0),
        .CO({derivative1__231_n_0,derivative1__231_n_1,derivative1__231_n_2,derivative1__231_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__222_n_5,derivative1__222_n_6,derivative1__222_n_7,derivative1__221_n_4}),
        .O({derivative1__231_n_4,derivative1__231_n_5,derivative1__231_n_6,derivative1__231_n_7}),
        .S({derivative1_i_1__235_n_0,derivative1_i_2__230_n_0,derivative1_i_3__206_n_0,derivative1_i_4__182_n_0}));
  CARRY4 derivative1__232
       (.CI(derivative1__231_n_0),
        .CO({NLW_derivative1__232_CO_UNCONNECTED[3:2],derivative1__287[6],derivative1__232_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,derivative1__287[7],derivative1__222_n_4}),
        .O({NLW_derivative1__232_O_UNCONNECTED[3:1],derivative1__232_n_7}),
        .S({1'b0,1'b0,derivative1_i_1__236_n_0,derivative1_i_2__231_n_0}));
  CARRY4 derivative1__233
       (.CI(1'b0),
        .CO({derivative1__233_n_0,derivative1__233_n_1,derivative1__233_n_2,derivative1__233_n_3}),
        .CYINIT(derivative1__287[6]),
        .DI({derivative1__224_n_5,derivative1__224_n_6,derivative20_in[5],1'b0}),
        .O({derivative1__233_n_4,derivative1__233_n_5,derivative1__233_n_6,NLW_derivative1__233_O_UNCONNECTED[0]}),
        .S({derivative1_i_2__232_n_0,derivative1_i_3__207_n_0,derivative1_i_4__250_n_0,1'b1}));
  CARRY4 derivative1__234
       (.CI(derivative1__233_n_0),
        .CO({derivative1__234_n_0,derivative1__234_n_1,derivative1__234_n_2,derivative1__234_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__225_n_5,derivative1__225_n_6,derivative1__225_n_7,derivative1__224_n_4}),
        .O({derivative1__234_n_4,derivative1__234_n_5,derivative1__234_n_6,derivative1__234_n_7}),
        .S({derivative1_i_1__237_n_0,derivative1_i_2__233_n_0,derivative1_i_3__208_n_0,derivative1_i_4__183_n_0}));
  CARRY4 derivative1__235
       (.CI(derivative1__234_n_0),
        .CO({derivative1__235_n_0,derivative1__235_n_1,derivative1__235_n_2,derivative1__235_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__226_n_5,derivative1__226_n_6,derivative1__226_n_7,derivative1__225_n_4}),
        .O({derivative1__235_n_4,derivative1__235_n_5,derivative1__235_n_6,derivative1__235_n_7}),
        .S({derivative1_i_1__238_n_0,derivative1_i_2__234_n_0,derivative1_i_3__209_n_0,derivative1_i_4__184_n_0}));
  CARRY4 derivative1__236
       (.CI(derivative1__235_n_0),
        .CO({derivative1__236_n_0,derivative1__236_n_1,derivative1__236_n_2,derivative1__236_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__227_n_5,derivative1__227_n_6,derivative1__227_n_7,derivative1__226_n_4}),
        .O({derivative1__236_n_4,derivative1__236_n_5,derivative1__236_n_6,derivative1__236_n_7}),
        .S({derivative1_i_1__239_n_0,derivative1_i_2__235_n_0,derivative1_i_3__210_n_0,derivative1_i_4__185_n_0}));
  CARRY4 derivative1__237
       (.CI(derivative1__236_n_0),
        .CO({derivative1__237_n_0,derivative1__237_n_1,derivative1__237_n_2,derivative1__237_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__228_n_5,derivative1__228_n_6,derivative1__228_n_7,derivative1__227_n_4}),
        .O({derivative1__237_n_4,derivative1__237_n_5,derivative1__237_n_6,derivative1__237_n_7}),
        .S({derivative1_i_1__240_n_0,derivative1_i_2__236_n_0,derivative1_i_3__211_n_0,derivative1_i_4__186_n_0}));
  CARRY4 derivative1__238
       (.CI(derivative1__237_n_0),
        .CO({derivative1__238_n_0,derivative1__238_n_1,derivative1__238_n_2,derivative1__238_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__229_n_5,derivative1__229_n_6,derivative1__229_n_7,derivative1__228_n_4}),
        .O({derivative1__238_n_4,derivative1__238_n_5,derivative1__238_n_6,derivative1__238_n_7}),
        .S({derivative1_i_1__241_n_0,derivative1_i_2__237_n_0,derivative1_i_3__212_n_0,derivative1_i_4__187_n_0}));
  CARRY4 derivative1__239
       (.CI(derivative1__238_n_0),
        .CO({derivative1__239_n_0,derivative1__239_n_1,derivative1__239_n_2,derivative1__239_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__230_n_5,derivative1__230_n_6,derivative1__230_n_7,derivative1__229_n_4}),
        .O({derivative1__239_n_4,derivative1__239_n_5,derivative1__239_n_6,derivative1__239_n_7}),
        .S({derivative1_i_1__242_n_0,derivative1_i_2__238_n_0,derivative1_i_3__213_n_0,derivative1_i_4__188_n_0}));
  CARRY4 derivative1__24
       (.CI(derivative1__23_n_0),
        .CO({derivative1__24_n_0,derivative1__24_n_1,derivative1__24_n_2,derivative1__24_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__15_n_5,derivative1__15_n_6,derivative1__15_n_7,derivative1__14_n_4}),
        .O({derivative1__24_n_4,derivative1__24_n_5,derivative1__24_n_6,derivative1__24_n_7}),
        .S({derivative1_i_1__51_n_0,derivative1_i_2__23_n_0,derivative1_i_3__22_n_0,derivative1_i_4__21_n_0}));
  CARRY4 derivative1__240
       (.CI(derivative1__239_n_0),
        .CO({derivative1__240_n_0,derivative1__240_n_1,derivative1__240_n_2,derivative1__240_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__231_n_5,derivative1__231_n_6,derivative1__231_n_7,derivative1__230_n_4}),
        .O({derivative1__240_n_4,derivative1__240_n_5,derivative1__240_n_6,derivative1__240_n_7}),
        .S({derivative1_i_1__243_n_0,derivative1_i_2__239_n_0,derivative1_i_3__214_n_0,derivative1_i_4__189_n_0}));
  CARRY4 derivative1__241
       (.CI(derivative1__240_n_0),
        .CO({NLW_derivative1__241_CO_UNCONNECTED[3:2],derivative1__287[5],derivative1__241_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,derivative1__287[6],derivative1__231_n_4}),
        .O({NLW_derivative1__241_O_UNCONNECTED[3:1],derivative1__241_n_7}),
        .S({1'b0,1'b0,derivative1_i_1__244_n_0,derivative1_i_2__240_n_0}));
  CARRY4 derivative1__242
       (.CI(1'b0),
        .CO({derivative1__242_n_0,derivative1__242_n_1,derivative1__242_n_2,derivative1__242_n_3}),
        .CYINIT(derivative1__287[5]),
        .DI({derivative1__233_n_5,derivative1__233_n_6,derivative20_in[4],1'b0}),
        .O({derivative1__242_n_4,derivative1__242_n_5,derivative1__242_n_6,NLW_derivative1__242_O_UNCONNECTED[0]}),
        .S({derivative1_i_2__241_n_0,derivative1_i_3__215_n_0,derivative1_i_4__251_n_0,1'b1}));
  CARRY4 derivative1__243
       (.CI(derivative1__242_n_0),
        .CO({derivative1__243_n_0,derivative1__243_n_1,derivative1__243_n_2,derivative1__243_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__234_n_5,derivative1__234_n_6,derivative1__234_n_7,derivative1__233_n_4}),
        .O({derivative1__243_n_4,derivative1__243_n_5,derivative1__243_n_6,derivative1__243_n_7}),
        .S({derivative1_i_1__245_n_0,derivative1_i_2__242_n_0,derivative1_i_3__216_n_0,derivative1_i_4__190_n_0}));
  CARRY4 derivative1__244
       (.CI(derivative1__243_n_0),
        .CO({derivative1__244_n_0,derivative1__244_n_1,derivative1__244_n_2,derivative1__244_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__235_n_5,derivative1__235_n_6,derivative1__235_n_7,derivative1__234_n_4}),
        .O({derivative1__244_n_4,derivative1__244_n_5,derivative1__244_n_6,derivative1__244_n_7}),
        .S({derivative1_i_1__246_n_0,derivative1_i_2__243_n_0,derivative1_i_3__217_n_0,derivative1_i_4__191_n_0}));
  CARRY4 derivative1__245
       (.CI(derivative1__244_n_0),
        .CO({derivative1__245_n_0,derivative1__245_n_1,derivative1__245_n_2,derivative1__245_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__236_n_5,derivative1__236_n_6,derivative1__236_n_7,derivative1__235_n_4}),
        .O({derivative1__245_n_4,derivative1__245_n_5,derivative1__245_n_6,derivative1__245_n_7}),
        .S({derivative1_i_1__247_n_0,derivative1_i_2__244_n_0,derivative1_i_3__218_n_0,derivative1_i_4__192_n_0}));
  CARRY4 derivative1__246
       (.CI(derivative1__245_n_0),
        .CO({derivative1__246_n_0,derivative1__246_n_1,derivative1__246_n_2,derivative1__246_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__237_n_5,derivative1__237_n_6,derivative1__237_n_7,derivative1__236_n_4}),
        .O({derivative1__246_n_4,derivative1__246_n_5,derivative1__246_n_6,derivative1__246_n_7}),
        .S({derivative1_i_1__248_n_0,derivative1_i_2__245_n_0,derivative1_i_3__219_n_0,derivative1_i_4__193_n_0}));
  CARRY4 derivative1__247
       (.CI(derivative1__246_n_0),
        .CO({derivative1__247_n_0,derivative1__247_n_1,derivative1__247_n_2,derivative1__247_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__238_n_5,derivative1__238_n_6,derivative1__238_n_7,derivative1__237_n_4}),
        .O({derivative1__247_n_4,derivative1__247_n_5,derivative1__247_n_6,derivative1__247_n_7}),
        .S({derivative1_i_1__249_n_0,derivative1_i_2__246_n_0,derivative1_i_3__220_n_0,derivative1_i_4__194_n_0}));
  CARRY4 derivative1__248
       (.CI(derivative1__247_n_0),
        .CO({derivative1__248_n_0,derivative1__248_n_1,derivative1__248_n_2,derivative1__248_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__239_n_5,derivative1__239_n_6,derivative1__239_n_7,derivative1__238_n_4}),
        .O({derivative1__248_n_4,derivative1__248_n_5,derivative1__248_n_6,derivative1__248_n_7}),
        .S({derivative1_i_1__250_n_0,derivative1_i_2__247_n_0,derivative1_i_3__221_n_0,derivative1_i_4__195_n_0}));
  CARRY4 derivative1__249
       (.CI(derivative1__248_n_0),
        .CO({derivative1__249_n_0,derivative1__249_n_1,derivative1__249_n_2,derivative1__249_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__240_n_5,derivative1__240_n_6,derivative1__240_n_7,derivative1__239_n_4}),
        .O({derivative1__249_n_4,derivative1__249_n_5,derivative1__249_n_6,derivative1__249_n_7}),
        .S({derivative1_i_1__251_n_0,derivative1_i_2__248_n_0,derivative1_i_3__222_n_0,derivative1_i_4__196_n_0}));
  CARRY4 derivative1__25
       (.CI(derivative1__24_n_0),
        .CO({NLW_derivative1__25_CO_UNCONNECTED[3:2],derivative1__287[29],derivative1__25_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,derivative1__287[30],derivative1__15_n_4}),
        .O({NLW_derivative1__25_O_UNCONNECTED[3:1],derivative1__25_n_7}),
        .S({1'b0,1'b0,derivative1_i_1__52_n_0,derivative1_i_2__24_n_0}));
  CARRY4 derivative1__250
       (.CI(derivative1__249_n_0),
        .CO({NLW_derivative1__250_CO_UNCONNECTED[3:2],derivative1__287[4],derivative1__250_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,derivative1__287[5],derivative1__240_n_4}),
        .O({NLW_derivative1__250_O_UNCONNECTED[3:1],derivative1__250_n_7}),
        .S({1'b0,1'b0,derivative1_i_1__252_n_0,derivative1_i_2__249_n_0}));
  CARRY4 derivative1__251
       (.CI(1'b0),
        .CO({derivative1__251_n_0,derivative1__251_n_1,derivative1__251_n_2,derivative1__251_n_3}),
        .CYINIT(derivative1__287[4]),
        .DI({derivative1__242_n_5,derivative1__242_n_6,derivative20_in[3],1'b0}),
        .O({derivative1__251_n_4,derivative1__251_n_5,derivative1__251_n_6,NLW_derivative1__251_O_UNCONNECTED[0]}),
        .S({derivative1_i_2__250_n_0,derivative1_i_3__223_n_0,derivative1_i_4__252_n_0,1'b1}));
  CARRY4 derivative1__252
       (.CI(derivative1__251_n_0),
        .CO({derivative1__252_n_0,derivative1__252_n_1,derivative1__252_n_2,derivative1__252_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__243_n_5,derivative1__243_n_6,derivative1__243_n_7,derivative1__242_n_4}),
        .O({derivative1__252_n_4,derivative1__252_n_5,derivative1__252_n_6,derivative1__252_n_7}),
        .S({derivative1_i_1__253_n_0,derivative1_i_2__251_n_0,derivative1_i_3__224_n_0,derivative1_i_4__197_n_0}));
  CARRY4 derivative1__253
       (.CI(derivative1__252_n_0),
        .CO({derivative1__253_n_0,derivative1__253_n_1,derivative1__253_n_2,derivative1__253_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__244_n_5,derivative1__244_n_6,derivative1__244_n_7,derivative1__243_n_4}),
        .O({derivative1__253_n_4,derivative1__253_n_5,derivative1__253_n_6,derivative1__253_n_7}),
        .S({derivative1_i_1__254_n_0,derivative1_i_2__252_n_0,derivative1_i_3__225_n_0,derivative1_i_4__198_n_0}));
  CARRY4 derivative1__254
       (.CI(derivative1__253_n_0),
        .CO({derivative1__254_n_0,derivative1__254_n_1,derivative1__254_n_2,derivative1__254_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__245_n_5,derivative1__245_n_6,derivative1__245_n_7,derivative1__244_n_4}),
        .O({derivative1__254_n_4,derivative1__254_n_5,derivative1__254_n_6,derivative1__254_n_7}),
        .S({derivative1_i_1__255_n_0,derivative1_i_2__253_n_0,derivative1_i_3__226_n_0,derivative1_i_4__199_n_0}));
  CARRY4 derivative1__255
       (.CI(derivative1__254_n_0),
        .CO({derivative1__255_n_0,derivative1__255_n_1,derivative1__255_n_2,derivative1__255_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__246_n_5,derivative1__246_n_6,derivative1__246_n_7,derivative1__245_n_4}),
        .O({derivative1__255_n_4,derivative1__255_n_5,derivative1__255_n_6,derivative1__255_n_7}),
        .S({derivative1_i_1__256_n_0,derivative1_i_2__254_n_0,derivative1_i_3__227_n_0,derivative1_i_4__200_n_0}));
  CARRY4 derivative1__256
       (.CI(derivative1__255_n_0),
        .CO({derivative1__256_n_0,derivative1__256_n_1,derivative1__256_n_2,derivative1__256_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__247_n_5,derivative1__247_n_6,derivative1__247_n_7,derivative1__246_n_4}),
        .O({derivative1__256_n_4,derivative1__256_n_5,derivative1__256_n_6,derivative1__256_n_7}),
        .S({derivative1_i_1__257_n_0,derivative1_i_2__255_n_0,derivative1_i_3__228_n_0,derivative1_i_4__201_n_0}));
  CARRY4 derivative1__257
       (.CI(derivative1__256_n_0),
        .CO({derivative1__257_n_0,derivative1__257_n_1,derivative1__257_n_2,derivative1__257_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__248_n_5,derivative1__248_n_6,derivative1__248_n_7,derivative1__247_n_4}),
        .O({derivative1__257_n_4,derivative1__257_n_5,derivative1__257_n_6,derivative1__257_n_7}),
        .S({derivative1_i_1__258_n_0,derivative1_i_2__256_n_0,derivative1_i_3__229_n_0,derivative1_i_4__202_n_0}));
  CARRY4 derivative1__258
       (.CI(derivative1__257_n_0),
        .CO({derivative1__258_n_0,derivative1__258_n_1,derivative1__258_n_2,derivative1__258_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__249_n_5,derivative1__249_n_6,derivative1__249_n_7,derivative1__248_n_4}),
        .O({derivative1__258_n_4,derivative1__258_n_5,derivative1__258_n_6,derivative1__258_n_7}),
        .S({derivative1_i_1__259_n_0,derivative1_i_2__257_n_0,derivative1_i_3__230_n_0,derivative1_i_4__203_n_0}));
  CARRY4 derivative1__259
       (.CI(derivative1__258_n_0),
        .CO({NLW_derivative1__259_CO_UNCONNECTED[3:2],derivative1__287[3],derivative1__259_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,derivative1__287[4],derivative1__249_n_4}),
        .O({NLW_derivative1__259_O_UNCONNECTED[3:1],derivative1__259_n_7}),
        .S({1'b0,1'b0,derivative1_i_1__260_n_0,derivative1_i_2__258_n_0}));
  CARRY4 derivative1__26
       (.CI(1'b0),
        .CO({derivative1__26_n_0,derivative1__26_n_1,derivative1__26_n_2,derivative1__26_n_3}),
        .CYINIT(derivative1__287[29]),
        .DI({derivative1__17_n_5,derivative1__17_n_6,derivative20_in[28],1'b0}),
        .O({derivative1__26_n_4,derivative1__26_n_5,derivative1__26_n_6,NLW_derivative1__26_O_UNCONNECTED[0]}),
        .S({derivative1_i_2__25_n_0,derivative1_i_3__23_n_0,derivative1_i_4__227_n_0,1'b1}));
  CARRY4 derivative1__260
       (.CI(1'b0),
        .CO({derivative1__260_n_0,derivative1__260_n_1,derivative1__260_n_2,derivative1__260_n_3}),
        .CYINIT(derivative1__287[3]),
        .DI({derivative1__251_n_5,derivative1__251_n_6,derivative20_in[2],1'b0}),
        .O({derivative1__260_n_4,derivative1__260_n_5,derivative1__260_n_6,NLW_derivative1__260_O_UNCONNECTED[0]}),
        .S({derivative1_i_2__259_n_0,derivative1_i_3__231_n_0,derivative1_i_4__253_n_0,1'b1}));
  CARRY4 derivative1__261
       (.CI(derivative1__260_n_0),
        .CO({derivative1__261_n_0,derivative1__261_n_1,derivative1__261_n_2,derivative1__261_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__252_n_5,derivative1__252_n_6,derivative1__252_n_7,derivative1__251_n_4}),
        .O({derivative1__261_n_4,derivative1__261_n_5,derivative1__261_n_6,derivative1__261_n_7}),
        .S({derivative1_i_1__261_n_0,derivative1_i_2__260_n_0,derivative1_i_3__232_n_0,derivative1_i_4__204_n_0}));
  CARRY4 derivative1__262
       (.CI(derivative1__261_n_0),
        .CO({derivative1__262_n_0,derivative1__262_n_1,derivative1__262_n_2,derivative1__262_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__253_n_5,derivative1__253_n_6,derivative1__253_n_7,derivative1__252_n_4}),
        .O({derivative1__262_n_4,derivative1__262_n_5,derivative1__262_n_6,derivative1__262_n_7}),
        .S({derivative1_i_1__262_n_0,derivative1_i_2__261_n_0,derivative1_i_3__233_n_0,derivative1_i_4__205_n_0}));
  CARRY4 derivative1__263
       (.CI(derivative1__262_n_0),
        .CO({derivative1__263_n_0,derivative1__263_n_1,derivative1__263_n_2,derivative1__263_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__254_n_5,derivative1__254_n_6,derivative1__254_n_7,derivative1__253_n_4}),
        .O({derivative1__263_n_4,derivative1__263_n_5,derivative1__263_n_6,derivative1__263_n_7}),
        .S({derivative1_i_1__263_n_0,derivative1_i_2__262_n_0,derivative1_i_3__234_n_0,derivative1_i_4__206_n_0}));
  CARRY4 derivative1__264
       (.CI(derivative1__263_n_0),
        .CO({derivative1__264_n_0,derivative1__264_n_1,derivative1__264_n_2,derivative1__264_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__255_n_5,derivative1__255_n_6,derivative1__255_n_7,derivative1__254_n_4}),
        .O({derivative1__264_n_4,derivative1__264_n_5,derivative1__264_n_6,derivative1__264_n_7}),
        .S({derivative1_i_1__264_n_0,derivative1_i_2__263_n_0,derivative1_i_3__235_n_0,derivative1_i_4__207_n_0}));
  CARRY4 derivative1__265
       (.CI(derivative1__264_n_0),
        .CO({derivative1__265_n_0,derivative1__265_n_1,derivative1__265_n_2,derivative1__265_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__256_n_5,derivative1__256_n_6,derivative1__256_n_7,derivative1__255_n_4}),
        .O({derivative1__265_n_4,derivative1__265_n_5,derivative1__265_n_6,derivative1__265_n_7}),
        .S({derivative1_i_1__265_n_0,derivative1_i_2__264_n_0,derivative1_i_3__236_n_0,derivative1_i_4__208_n_0}));
  CARRY4 derivative1__266
       (.CI(derivative1__265_n_0),
        .CO({derivative1__266_n_0,derivative1__266_n_1,derivative1__266_n_2,derivative1__266_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__257_n_5,derivative1__257_n_6,derivative1__257_n_7,derivative1__256_n_4}),
        .O({derivative1__266_n_4,derivative1__266_n_5,derivative1__266_n_6,derivative1__266_n_7}),
        .S({derivative1_i_1__266_n_0,derivative1_i_2__265_n_0,derivative1_i_3__237_n_0,derivative1_i_4__209_n_0}));
  CARRY4 derivative1__267
       (.CI(derivative1__266_n_0),
        .CO({derivative1__267_n_0,derivative1__267_n_1,derivative1__267_n_2,derivative1__267_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__258_n_5,derivative1__258_n_6,derivative1__258_n_7,derivative1__257_n_4}),
        .O({derivative1__267_n_4,derivative1__267_n_5,derivative1__267_n_6,derivative1__267_n_7}),
        .S({derivative1_i_1__267_n_0,derivative1_i_2__266_n_0,derivative1_i_3__238_n_0,derivative1_i_4__210_n_0}));
  CARRY4 derivative1__268
       (.CI(derivative1__267_n_0),
        .CO({NLW_derivative1__268_CO_UNCONNECTED[3:2],derivative1__287[2],derivative1__268_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,derivative1__287[3],derivative1__258_n_4}),
        .O({NLW_derivative1__268_O_UNCONNECTED[3:1],derivative1__268_n_7}),
        .S({1'b0,1'b0,derivative1_i_1__268_n_0,derivative1_i_2__267_n_0}));
  CARRY4 derivative1__269
       (.CI(1'b0),
        .CO({derivative1__269_n_0,derivative1__269_n_1,derivative1__269_n_2,derivative1__269_n_3}),
        .CYINIT(derivative1__287[2]),
        .DI({derivative1__260_n_5,derivative1__260_n_6,derivative20_in[1],1'b0}),
        .O({derivative1__269_n_4,derivative1__269_n_5,derivative1__269_n_6,NLW_derivative1__269_O_UNCONNECTED[0]}),
        .S({derivative1_i_2__268_n_0,derivative1_i_3__239_n_0,derivative1_i_4__254_n_0,1'b1}));
  CARRY4 derivative1__27
       (.CI(derivative1__26_n_0),
        .CO({derivative1__27_n_0,derivative1__27_n_1,derivative1__27_n_2,derivative1__27_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__18_n_5,derivative1__18_n_6,derivative1__18_n_7,derivative1__17_n_4}),
        .O({derivative1__27_n_4,derivative1__27_n_5,derivative1__27_n_6,derivative1__27_n_7}),
        .S({derivative1_i_1__53_n_0,derivative1_i_2__26_n_0,derivative1_i_3__24_n_0,derivative1_i_4__22_n_0}));
  CARRY4 derivative1__270
       (.CI(derivative1__269_n_0),
        .CO({derivative1__270_n_0,derivative1__270_n_1,derivative1__270_n_2,derivative1__270_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__261_n_5,derivative1__261_n_6,derivative1__261_n_7,derivative1__260_n_4}),
        .O({derivative1__270_n_4,derivative1__270_n_5,derivative1__270_n_6,derivative1__270_n_7}),
        .S({derivative1_i_1__269_n_0,derivative1_i_2__269_n_0,derivative1_i_3__240_n_0,derivative1_i_4__211_n_0}));
  CARRY4 derivative1__271
       (.CI(derivative1__270_n_0),
        .CO({derivative1__271_n_0,derivative1__271_n_1,derivative1__271_n_2,derivative1__271_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__262_n_5,derivative1__262_n_6,derivative1__262_n_7,derivative1__261_n_4}),
        .O({derivative1__271_n_4,derivative1__271_n_5,derivative1__271_n_6,derivative1__271_n_7}),
        .S({derivative1_i_1__270_n_0,derivative1_i_2__270_n_0,derivative1_i_3__241_n_0,derivative1_i_4__212_n_0}));
  CARRY4 derivative1__272
       (.CI(derivative1__271_n_0),
        .CO({derivative1__272_n_0,derivative1__272_n_1,derivative1__272_n_2,derivative1__272_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__263_n_5,derivative1__263_n_6,derivative1__263_n_7,derivative1__262_n_4}),
        .O({derivative1__272_n_4,derivative1__272_n_5,derivative1__272_n_6,derivative1__272_n_7}),
        .S({derivative1_i_1__271_n_0,derivative1_i_2__271_n_0,derivative1_i_3__242_n_0,derivative1_i_4__213_n_0}));
  CARRY4 derivative1__273
       (.CI(derivative1__272_n_0),
        .CO({derivative1__273_n_0,derivative1__273_n_1,derivative1__273_n_2,derivative1__273_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__264_n_5,derivative1__264_n_6,derivative1__264_n_7,derivative1__263_n_4}),
        .O({derivative1__273_n_4,derivative1__273_n_5,derivative1__273_n_6,derivative1__273_n_7}),
        .S({derivative1_i_1__272_n_0,derivative1_i_2__272_n_0,derivative1_i_3__243_n_0,derivative1_i_4__214_n_0}));
  CARRY4 derivative1__274
       (.CI(derivative1__273_n_0),
        .CO({derivative1__274_n_0,derivative1__274_n_1,derivative1__274_n_2,derivative1__274_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__265_n_5,derivative1__265_n_6,derivative1__265_n_7,derivative1__264_n_4}),
        .O({derivative1__274_n_4,derivative1__274_n_5,derivative1__274_n_6,derivative1__274_n_7}),
        .S({derivative1_i_1__273_n_0,derivative1_i_2__273_n_0,derivative1_i_3__244_n_0,derivative1_i_4__215_n_0}));
  CARRY4 derivative1__275
       (.CI(derivative1__274_n_0),
        .CO({derivative1__275_n_0,derivative1__275_n_1,derivative1__275_n_2,derivative1__275_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__266_n_5,derivative1__266_n_6,derivative1__266_n_7,derivative1__265_n_4}),
        .O({derivative1__275_n_4,derivative1__275_n_5,derivative1__275_n_6,derivative1__275_n_7}),
        .S({derivative1_i_1__274_n_0,derivative1_i_2__274_n_0,derivative1_i_3__245_n_0,derivative1_i_4__216_n_0}));
  CARRY4 derivative1__276
       (.CI(derivative1__275_n_0),
        .CO({derivative1__276_n_0,derivative1__276_n_1,derivative1__276_n_2,derivative1__276_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__267_n_5,derivative1__267_n_6,derivative1__267_n_7,derivative1__266_n_4}),
        .O({derivative1__276_n_4,derivative1__276_n_5,derivative1__276_n_6,derivative1__276_n_7}),
        .S({derivative1_i_1__275_n_0,derivative1_i_2__275_n_0,derivative1_i_3__246_n_0,derivative1_i_4__217_n_0}));
  CARRY4 derivative1__277
       (.CI(derivative1__276_n_0),
        .CO({NLW_derivative1__277_CO_UNCONNECTED[3:2],derivative1__287[1],derivative1__277_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,derivative1__287[2],derivative1__267_n_4}),
        .O({NLW_derivative1__277_O_UNCONNECTED[3:1],derivative1__277_n_7}),
        .S({1'b0,1'b0,derivative1_i_1__276_n_0,derivative1_i_2__276_n_0}));
  CARRY4 derivative1__278
       (.CI(1'b0),
        .CO({derivative1__278_n_0,derivative1__278_n_1,derivative1__278_n_2,derivative1__278_n_3}),
        .CYINIT(derivative1__287[1]),
        .DI({derivative1__269_n_4,derivative1__269_n_5,derivative1__269_n_6,derivative4[0]}),
        .O(NLW_derivative1__278_O_UNCONNECTED[3:0]),
        .S({derivative1_i_1__277_n_0,derivative1_i_2__277_n_0,derivative1_i_3__247_n_0,derivative1_i_4__218_n_0}));
  CARRY4 derivative1__279
       (.CI(derivative1__278_n_0),
        .CO({derivative1__279_n_0,derivative1__279_n_1,derivative1__279_n_2,derivative1__279_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__270_n_4,derivative1__270_n_5,derivative1__270_n_6,derivative1__270_n_7}),
        .O(NLW_derivative1__279_O_UNCONNECTED[3:0]),
        .S({derivative1_i_1__278_n_0,derivative1_i_2__278_n_0,derivative1_i_3__248_n_0,derivative1_i_4__219_n_0}));
  CARRY4 derivative1__28
       (.CI(derivative1__27_n_0),
        .CO({derivative1__28_n_0,derivative1__28_n_1,derivative1__28_n_2,derivative1__28_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__19_n_5,derivative1__19_n_6,derivative1__19_n_7,derivative1__18_n_4}),
        .O({derivative1__28_n_4,derivative1__28_n_5,derivative1__28_n_6,derivative1__28_n_7}),
        .S({derivative1_i_1__54_n_0,derivative1_i_2__27_n_0,derivative1_i_3__25_n_0,derivative1_i_4__23_n_0}));
  CARRY4 derivative1__280
       (.CI(derivative1__279_n_0),
        .CO({derivative1__280_n_0,derivative1__280_n_1,derivative1__280_n_2,derivative1__280_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__271_n_4,derivative1__271_n_5,derivative1__271_n_6,derivative1__271_n_7}),
        .O(NLW_derivative1__280_O_UNCONNECTED[3:0]),
        .S({derivative1_i_1__279_n_0,derivative1_i_2__279_n_0,derivative1_i_3__249_n_0,derivative1_i_4__220_n_0}));
  CARRY4 derivative1__281
       (.CI(derivative1__280_n_0),
        .CO({derivative1__281_n_0,derivative1__281_n_1,derivative1__281_n_2,derivative1__281_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__272_n_4,derivative1__272_n_5,derivative1__272_n_6,derivative1__272_n_7}),
        .O(NLW_derivative1__281_O_UNCONNECTED[3:0]),
        .S({derivative1_i_1__280_n_0,derivative1_i_2__280_n_0,derivative1_i_3__250_n_0,derivative1_i_4__221_n_0}));
  CARRY4 derivative1__282
       (.CI(derivative1__281_n_0),
        .CO({derivative1__282_n_0,derivative1__282_n_1,derivative1__282_n_2,derivative1__282_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__273_n_4,derivative1__273_n_5,derivative1__273_n_6,derivative1__273_n_7}),
        .O(NLW_derivative1__282_O_UNCONNECTED[3:0]),
        .S({derivative1_i_1__281_n_0,derivative1_i_2__281_n_0,derivative1_i_3__251_n_0,derivative1_i_4__222_n_0}));
  CARRY4 derivative1__283
       (.CI(derivative1__282_n_0),
        .CO({derivative1__283_n_0,derivative1__283_n_1,derivative1__283_n_2,derivative1__283_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__274_n_4,derivative1__274_n_5,derivative1__274_n_6,derivative1__274_n_7}),
        .O(NLW_derivative1__283_O_UNCONNECTED[3:0]),
        .S({derivative1_i_1__282_n_0,derivative1_i_2__282_n_0,derivative1_i_3__252_n_0,derivative1_i_4__223_n_0}));
  CARRY4 derivative1__284
       (.CI(derivative1__283_n_0),
        .CO({derivative1__284_n_0,derivative1__284_n_1,derivative1__284_n_2,derivative1__284_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__275_n_4,derivative1__275_n_5,derivative1__275_n_6,derivative1__275_n_7}),
        .O(NLW_derivative1__284_O_UNCONNECTED[3:0]),
        .S({derivative1_i_1__283_n_0,derivative1_i_2__283_n_0,derivative1_i_3__253_n_0,derivative1_i_4__224_n_0}));
  CARRY4 derivative1__285
       (.CI(derivative1__284_n_0),
        .CO({derivative1__285_n_0,derivative1__285_n_1,derivative1__285_n_2,derivative1__285_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__276_n_4,derivative1__276_n_5,derivative1__276_n_6,derivative1__276_n_7}),
        .O(NLW_derivative1__285_O_UNCONNECTED[3:0]),
        .S({derivative1_i_1__284_n_0,derivative1_i_2__284_n_0,derivative1_i_3__254_n_0,derivative1_i_4__225_n_0}));
  CARRY4 derivative1__286
       (.CI(derivative1__285_n_0),
        .CO({NLW_derivative1__286_CO_UNCONNECTED[3:1],derivative1__287[0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,derivative1__287[1]}),
        .O(NLW_derivative1__286_O_UNCONNECTED[3:0]),
        .S({1'b0,1'b0,1'b0,derivative1_i_1__285_n_0}));
  CARRY4 derivative1__29
       (.CI(derivative1__28_n_0),
        .CO({derivative1__29_n_0,derivative1__29_n_1,derivative1__29_n_2,derivative1__29_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__20_n_5,derivative1__20_n_6,derivative1__20_n_7,derivative1__19_n_4}),
        .O({derivative1__29_n_4,derivative1__29_n_5,derivative1__29_n_6,derivative1__29_n_7}),
        .S({derivative1_i_1__55_n_0,derivative1_i_2__28_n_0,derivative1_i_3__26_n_0,derivative1_i_4__24_n_0}));
  CARRY4 derivative1__3
       (.CI(derivative1__2_n_0),
        .CO({derivative1__3_n_0,derivative1__3_n_1,derivative1__3_n_2,derivative1__3_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1_i_1__3_n_0,derivative1_i_2__3_n_0,derivative1_i_3__3_n_0,derivative1_i_4__2_n_0}),
        .O({derivative1__3_n_4,derivative1__3_n_5,derivative1__3_n_6,derivative1__3_n_7}),
        .S({derivative1_i_5__18_n_0,derivative1_i_6__18_n_0,derivative1_i_7__17_n_0,derivative1_i_8__16_n_0}));
  CARRY4 derivative1__30
       (.CI(derivative1__29_n_0),
        .CO({derivative1__30_n_0,derivative1__30_n_1,derivative1__30_n_2,derivative1__30_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__21_n_5,derivative1__21_n_6,derivative1__21_n_7,derivative1__20_n_4}),
        .O({derivative1__30_n_4,derivative1__30_n_5,derivative1__30_n_6,derivative1__30_n_7}),
        .S({derivative1_i_1__56_n_0,derivative1_i_2__29_n_0,derivative1_i_3__27_n_0,derivative1_i_4__25_n_0}));
  CARRY4 derivative1__31
       (.CI(derivative1__30_n_0),
        .CO({derivative1__31_n_0,derivative1__31_n_1,derivative1__31_n_2,derivative1__31_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__22_n_5,derivative1__22_n_6,derivative1__22_n_7,derivative1__21_n_4}),
        .O({derivative1__31_n_4,derivative1__31_n_5,derivative1__31_n_6,derivative1__31_n_7}),
        .S({derivative1_i_1__57_n_0,derivative1_i_2__30_n_0,derivative1_i_3__28_n_0,derivative1_i_4__26_n_0}));
  CARRY4 derivative1__32
       (.CI(derivative1__31_n_0),
        .CO({derivative1__32_n_0,derivative1__32_n_1,derivative1__32_n_2,derivative1__32_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__23_n_5,derivative1__23_n_6,derivative1__23_n_7,derivative1__22_n_4}),
        .O({derivative1__32_n_4,derivative1__32_n_5,derivative1__32_n_6,derivative1__32_n_7}),
        .S({derivative1_i_1__58_n_0,derivative1_i_2__31_n_0,derivative1_i_3__29_n_0,derivative1_i_4__27_n_0}));
  CARRY4 derivative1__33
       (.CI(derivative1__32_n_0),
        .CO({derivative1__33_n_0,derivative1__33_n_1,derivative1__33_n_2,derivative1__33_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__24_n_5,derivative1__24_n_6,derivative1__24_n_7,derivative1__23_n_4}),
        .O({derivative1__33_n_4,derivative1__33_n_5,derivative1__33_n_6,derivative1__33_n_7}),
        .S({derivative1_i_1__59_n_0,derivative1_i_2__32_n_0,derivative1_i_3__30_n_0,derivative1_i_4__28_n_0}));
  CARRY4 derivative1__34
       (.CI(derivative1__33_n_0),
        .CO({NLW_derivative1__34_CO_UNCONNECTED[3:2],derivative1__287[28],derivative1__34_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,derivative1__287[29],derivative1__24_n_4}),
        .O({NLW_derivative1__34_O_UNCONNECTED[3:1],derivative1__34_n_7}),
        .S({1'b0,1'b0,derivative1_i_1__60_n_0,derivative1_i_2__33_n_0}));
  CARRY4 derivative1__35
       (.CI(1'b0),
        .CO({derivative1__35_n_0,derivative1__35_n_1,derivative1__35_n_2,derivative1__35_n_3}),
        .CYINIT(derivative1__287[28]),
        .DI({derivative1__26_n_5,derivative1__26_n_6,derivative20_in[27],1'b0}),
        .O({derivative1__35_n_4,derivative1__35_n_5,derivative1__35_n_6,NLW_derivative1__35_O_UNCONNECTED[0]}),
        .S({derivative1_i_2__34_n_0,derivative1_i_3__31_n_0,derivative1_i_4__228_n_0,1'b1}));
  CARRY4 derivative1__36
       (.CI(derivative1__35_n_0),
        .CO({derivative1__36_n_0,derivative1__36_n_1,derivative1__36_n_2,derivative1__36_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__27_n_5,derivative1__27_n_6,derivative1__27_n_7,derivative1__26_n_4}),
        .O({derivative1__36_n_4,derivative1__36_n_5,derivative1__36_n_6,derivative1__36_n_7}),
        .S({derivative1_i_1__61_n_0,derivative1_i_2__35_n_0,derivative1_i_3__32_n_0,derivative1_i_4__29_n_0}));
  CARRY4 derivative1__37
       (.CI(derivative1__36_n_0),
        .CO({derivative1__37_n_0,derivative1__37_n_1,derivative1__37_n_2,derivative1__37_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__28_n_5,derivative1__28_n_6,derivative1__28_n_7,derivative1__27_n_4}),
        .O({derivative1__37_n_4,derivative1__37_n_5,derivative1__37_n_6,derivative1__37_n_7}),
        .S({derivative1_i_1__62_n_0,derivative1_i_2__36_n_0,derivative1_i_3__33_n_0,derivative1_i_4__30_n_0}));
  CARRY4 derivative1__38
       (.CI(derivative1__37_n_0),
        .CO({derivative1__38_n_0,derivative1__38_n_1,derivative1__38_n_2,derivative1__38_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__29_n_5,derivative1__29_n_6,derivative1__29_n_7,derivative1__28_n_4}),
        .O({derivative1__38_n_4,derivative1__38_n_5,derivative1__38_n_6,derivative1__38_n_7}),
        .S({derivative1_i_1__63_n_0,derivative1_i_2__37_n_0,derivative1_i_3__34_n_0,derivative1_i_4__31_n_0}));
  CARRY4 derivative1__39
       (.CI(derivative1__38_n_0),
        .CO({derivative1__39_n_0,derivative1__39_n_1,derivative1__39_n_2,derivative1__39_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__30_n_5,derivative1__30_n_6,derivative1__30_n_7,derivative1__29_n_4}),
        .O({derivative1__39_n_4,derivative1__39_n_5,derivative1__39_n_6,derivative1__39_n_7}),
        .S({derivative1_i_1__64_n_0,derivative1_i_2__38_n_0,derivative1_i_3__35_n_0,derivative1_i_4__32_n_0}));
  CARRY4 derivative1__4
       (.CI(derivative1__3_n_0),
        .CO({derivative1__4_n_0,derivative1__4_n_1,derivative1__4_n_2,derivative1__4_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1_i_1__4_n_0,derivative1_i_2__4_n_0,derivative1_i_3__4_n_0,derivative1_i_4__3_n_0}),
        .O({derivative1__4_n_4,derivative1__4_n_5,derivative1__4_n_6,derivative1__4_n_7}),
        .S({derivative1_i_5__19_n_0,derivative1_i_6__19_n_0,derivative1_i_7__18_n_0,derivative1_i_8__17_n_0}));
  CARRY4 derivative1__40
       (.CI(derivative1__39_n_0),
        .CO({derivative1__40_n_0,derivative1__40_n_1,derivative1__40_n_2,derivative1__40_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__31_n_5,derivative1__31_n_6,derivative1__31_n_7,derivative1__30_n_4}),
        .O({derivative1__40_n_4,derivative1__40_n_5,derivative1__40_n_6,derivative1__40_n_7}),
        .S({derivative1_i_1__65_n_0,derivative1_i_2__39_n_0,derivative1_i_3__36_n_0,derivative1_i_4__33_n_0}));
  CARRY4 derivative1__41
       (.CI(derivative1__40_n_0),
        .CO({derivative1__41_n_0,derivative1__41_n_1,derivative1__41_n_2,derivative1__41_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__32_n_5,derivative1__32_n_6,derivative1__32_n_7,derivative1__31_n_4}),
        .O({derivative1__41_n_4,derivative1__41_n_5,derivative1__41_n_6,derivative1__41_n_7}),
        .S({derivative1_i_1__66_n_0,derivative1_i_2__40_n_0,derivative1_i_3__37_n_0,derivative1_i_4__34_n_0}));
  CARRY4 derivative1__42
       (.CI(derivative1__41_n_0),
        .CO({derivative1__42_n_0,derivative1__42_n_1,derivative1__42_n_2,derivative1__42_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__33_n_5,derivative1__33_n_6,derivative1__33_n_7,derivative1__32_n_4}),
        .O({derivative1__42_n_4,derivative1__42_n_5,derivative1__42_n_6,derivative1__42_n_7}),
        .S({derivative1_i_1__67_n_0,derivative1_i_2__41_n_0,derivative1_i_3__38_n_0,derivative1_i_4__35_n_0}));
  CARRY4 derivative1__43
       (.CI(derivative1__42_n_0),
        .CO({NLW_derivative1__43_CO_UNCONNECTED[3:2],derivative1__287[27],derivative1__43_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,derivative1__287[28],derivative1__33_n_4}),
        .O({NLW_derivative1__43_O_UNCONNECTED[3:1],derivative1__43_n_7}),
        .S({1'b0,1'b0,derivative1_i_1__68_n_0,derivative1_i_2__42_n_0}));
  CARRY4 derivative1__44
       (.CI(1'b0),
        .CO({derivative1__44_n_0,derivative1__44_n_1,derivative1__44_n_2,derivative1__44_n_3}),
        .CYINIT(derivative1__287[27]),
        .DI({derivative1__35_n_5,derivative1__35_n_6,derivative20_in[26],1'b0}),
        .O({derivative1__44_n_4,derivative1__44_n_5,derivative1__44_n_6,NLW_derivative1__44_O_UNCONNECTED[0]}),
        .S({derivative1_i_2__43_n_0,derivative1_i_3__39_n_0,derivative1_i_4__229_n_0,1'b1}));
  CARRY4 derivative1__45
       (.CI(derivative1__44_n_0),
        .CO({derivative1__45_n_0,derivative1__45_n_1,derivative1__45_n_2,derivative1__45_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__36_n_5,derivative1__36_n_6,derivative1__36_n_7,derivative1__35_n_4}),
        .O({derivative1__45_n_4,derivative1__45_n_5,derivative1__45_n_6,derivative1__45_n_7}),
        .S({derivative1_i_1__69_n_0,derivative1_i_2__44_n_0,derivative1_i_3__40_n_0,derivative1_i_4__36_n_0}));
  CARRY4 derivative1__46
       (.CI(derivative1__45_n_0),
        .CO({derivative1__46_n_0,derivative1__46_n_1,derivative1__46_n_2,derivative1__46_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__37_n_5,derivative1__37_n_6,derivative1__37_n_7,derivative1__36_n_4}),
        .O({derivative1__46_n_4,derivative1__46_n_5,derivative1__46_n_6,derivative1__46_n_7}),
        .S({derivative1_i_1__70_n_0,derivative1_i_2__45_n_0,derivative1_i_3__41_n_0,derivative1_i_4__37_n_0}));
  CARRY4 derivative1__47
       (.CI(derivative1__46_n_0),
        .CO({derivative1__47_n_0,derivative1__47_n_1,derivative1__47_n_2,derivative1__47_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__38_n_5,derivative1__38_n_6,derivative1__38_n_7,derivative1__37_n_4}),
        .O({derivative1__47_n_4,derivative1__47_n_5,derivative1__47_n_6,derivative1__47_n_7}),
        .S({derivative1_i_1__71_n_0,derivative1_i_2__46_n_0,derivative1_i_3__42_n_0,derivative1_i_4__38_n_0}));
  CARRY4 derivative1__48
       (.CI(derivative1__47_n_0),
        .CO({derivative1__48_n_0,derivative1__48_n_1,derivative1__48_n_2,derivative1__48_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__39_n_5,derivative1__39_n_6,derivative1__39_n_7,derivative1__38_n_4}),
        .O({derivative1__48_n_4,derivative1__48_n_5,derivative1__48_n_6,derivative1__48_n_7}),
        .S({derivative1_i_1__72_n_0,derivative1_i_2__47_n_0,derivative1_i_3__43_n_0,derivative1_i_4__39_n_0}));
  CARRY4 derivative1__49
       (.CI(derivative1__48_n_0),
        .CO({derivative1__49_n_0,derivative1__49_n_1,derivative1__49_n_2,derivative1__49_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__40_n_5,derivative1__40_n_6,derivative1__40_n_7,derivative1__39_n_4}),
        .O({derivative1__49_n_4,derivative1__49_n_5,derivative1__49_n_6,derivative1__49_n_7}),
        .S({derivative1_i_1__73_n_0,derivative1_i_2__48_n_0,derivative1_i_3__44_n_0,derivative1_i_4__40_n_0}));
  CARRY4 derivative1__5
       (.CI(derivative1__4_n_0),
        .CO({derivative1__5_n_0,derivative1__5_n_1,derivative1__5_n_2,derivative1__5_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1_i_1__5_n_0,derivative1_i_2__5_n_0,derivative1_i_3__5_n_0,derivative1_i_4__4_n_0}),
        .O({derivative1__5_n_4,derivative1__5_n_5,derivative1__5_n_6,derivative1__5_n_7}),
        .S({derivative1_i_5__20_n_0,derivative1_i_6__20_n_0,derivative1_i_7__19_n_0,derivative1_i_8__18_n_0}));
  CARRY4 derivative1__50
       (.CI(derivative1__49_n_0),
        .CO({derivative1__50_n_0,derivative1__50_n_1,derivative1__50_n_2,derivative1__50_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__41_n_5,derivative1__41_n_6,derivative1__41_n_7,derivative1__40_n_4}),
        .O({derivative1__50_n_4,derivative1__50_n_5,derivative1__50_n_6,derivative1__50_n_7}),
        .S({derivative1_i_1__74_n_0,derivative1_i_2__49_n_0,derivative1_i_3__45_n_0,derivative1_i_4__41_n_0}));
  CARRY4 derivative1__51
       (.CI(derivative1__50_n_0),
        .CO({derivative1__51_n_0,derivative1__51_n_1,derivative1__51_n_2,derivative1__51_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__42_n_5,derivative1__42_n_6,derivative1__42_n_7,derivative1__41_n_4}),
        .O({derivative1__51_n_4,derivative1__51_n_5,derivative1__51_n_6,derivative1__51_n_7}),
        .S({derivative1_i_1__75_n_0,derivative1_i_2__50_n_0,derivative1_i_3__46_n_0,derivative1_i_4__42_n_0}));
  CARRY4 derivative1__52
       (.CI(derivative1__51_n_0),
        .CO({NLW_derivative1__52_CO_UNCONNECTED[3:2],derivative1__287[26],derivative1__52_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,derivative1__287[27],derivative1__42_n_4}),
        .O({NLW_derivative1__52_O_UNCONNECTED[3:1],derivative1__52_n_7}),
        .S({1'b0,1'b0,derivative1_i_1__76_n_0,derivative1_i_2__51_n_0}));
  CARRY4 derivative1__53
       (.CI(1'b0),
        .CO({derivative1__53_n_0,derivative1__53_n_1,derivative1__53_n_2,derivative1__53_n_3}),
        .CYINIT(derivative1__287[26]),
        .DI({derivative1__44_n_5,derivative1__44_n_6,derivative20_in[25],1'b0}),
        .O({derivative1__53_n_4,derivative1__53_n_5,derivative1__53_n_6,NLW_derivative1__53_O_UNCONNECTED[0]}),
        .S({derivative1_i_2__52_n_0,derivative1_i_3__47_n_0,derivative1_i_4__230_n_0,1'b1}));
  CARRY4 derivative1__54
       (.CI(derivative1__53_n_0),
        .CO({derivative1__54_n_0,derivative1__54_n_1,derivative1__54_n_2,derivative1__54_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__45_n_5,derivative1__45_n_6,derivative1__45_n_7,derivative1__44_n_4}),
        .O({derivative1__54_n_4,derivative1__54_n_5,derivative1__54_n_6,derivative1__54_n_7}),
        .S({derivative1_i_1__77_n_0,derivative1_i_2__53_n_0,derivative1_i_3__48_n_0,derivative1_i_4__43_n_0}));
  CARRY4 derivative1__55
       (.CI(derivative1__54_n_0),
        .CO({derivative1__55_n_0,derivative1__55_n_1,derivative1__55_n_2,derivative1__55_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__46_n_5,derivative1__46_n_6,derivative1__46_n_7,derivative1__45_n_4}),
        .O({derivative1__55_n_4,derivative1__55_n_5,derivative1__55_n_6,derivative1__55_n_7}),
        .S({derivative1_i_1__78_n_0,derivative1_i_2__54_n_0,derivative1_i_3__49_n_0,derivative1_i_4__44_n_0}));
  CARRY4 derivative1__56
       (.CI(derivative1__55_n_0),
        .CO({derivative1__56_n_0,derivative1__56_n_1,derivative1__56_n_2,derivative1__56_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__47_n_5,derivative1__47_n_6,derivative1__47_n_7,derivative1__46_n_4}),
        .O({derivative1__56_n_4,derivative1__56_n_5,derivative1__56_n_6,derivative1__56_n_7}),
        .S({derivative1_i_1__79_n_0,derivative1_i_2__55_n_0,derivative1_i_3__50_n_0,derivative1_i_4__45_n_0}));
  CARRY4 derivative1__57
       (.CI(derivative1__56_n_0),
        .CO({derivative1__57_n_0,derivative1__57_n_1,derivative1__57_n_2,derivative1__57_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__48_n_5,derivative1__48_n_6,derivative1__48_n_7,derivative1__47_n_4}),
        .O({derivative1__57_n_4,derivative1__57_n_5,derivative1__57_n_6,derivative1__57_n_7}),
        .S({derivative1_i_1__80_n_0,derivative1_i_2__56_n_0,derivative1_i_3__51_n_0,derivative1_i_4__46_n_0}));
  CARRY4 derivative1__58
       (.CI(derivative1__57_n_0),
        .CO({derivative1__58_n_0,derivative1__58_n_1,derivative1__58_n_2,derivative1__58_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__49_n_5,derivative1__49_n_6,derivative1__49_n_7,derivative1__48_n_4}),
        .O({derivative1__58_n_4,derivative1__58_n_5,derivative1__58_n_6,derivative1__58_n_7}),
        .S({derivative1_i_1__81_n_0,derivative1_i_2__57_n_0,derivative1_i_3__52_n_0,derivative1_i_4__47_n_0}));
  CARRY4 derivative1__59
       (.CI(derivative1__58_n_0),
        .CO({derivative1__59_n_0,derivative1__59_n_1,derivative1__59_n_2,derivative1__59_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__50_n_5,derivative1__50_n_6,derivative1__50_n_7,derivative1__49_n_4}),
        .O({derivative1__59_n_4,derivative1__59_n_5,derivative1__59_n_6,derivative1__59_n_7}),
        .S({derivative1_i_1__82_n_0,derivative1_i_2__58_n_0,derivative1_i_3__53_n_0,derivative1_i_4__48_n_0}));
  CARRY4 derivative1__6
       (.CI(derivative1__5_n_0),
        .CO({derivative1__6_n_0,derivative1__6_n_1,derivative1__6_n_2,derivative1__6_n_3}),
        .CYINIT(1'b0),
        .DI(DI),
        .O({derivative1__6_n_4,derivative1__6_n_5,derivative1__6_n_6,derivative1__6_n_7}),
        .S(derivative1__15_0));
  CARRY4 derivative1__60
       (.CI(derivative1__59_n_0),
        .CO({derivative1__60_n_0,derivative1__60_n_1,derivative1__60_n_2,derivative1__60_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__51_n_5,derivative1__51_n_6,derivative1__51_n_7,derivative1__50_n_4}),
        .O({derivative1__60_n_4,derivative1__60_n_5,derivative1__60_n_6,derivative1__60_n_7}),
        .S({derivative1_i_1__83_n_0,derivative1_i_2__59_n_0,derivative1_i_3__54_n_0,derivative1_i_4__49_n_0}));
  CARRY4 derivative1__61
       (.CI(derivative1__60_n_0),
        .CO({NLW_derivative1__61_CO_UNCONNECTED[3:2],derivative1__287[25],derivative1__61_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,derivative1__287[26],derivative1__51_n_4}),
        .O({NLW_derivative1__61_O_UNCONNECTED[3:1],derivative1__61_n_7}),
        .S({1'b0,1'b0,derivative1_i_1__84_n_0,derivative1_i_2__60_n_0}));
  CARRY4 derivative1__62
       (.CI(1'b0),
        .CO({derivative1__62_n_0,derivative1__62_n_1,derivative1__62_n_2,derivative1__62_n_3}),
        .CYINIT(derivative1__287[25]),
        .DI({derivative1__53_n_5,derivative1__53_n_6,derivative20_in[24],1'b0}),
        .O({derivative1__62_n_4,derivative1__62_n_5,derivative1__62_n_6,NLW_derivative1__62_O_UNCONNECTED[0]}),
        .S({derivative1_i_2__61_n_0,derivative1_i_3__55_n_0,derivative1_i_4__231_n_0,1'b1}));
  CARRY4 derivative1__63
       (.CI(derivative1__62_n_0),
        .CO({derivative1__63_n_0,derivative1__63_n_1,derivative1__63_n_2,derivative1__63_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__54_n_5,derivative1__54_n_6,derivative1__54_n_7,derivative1__53_n_4}),
        .O({derivative1__63_n_4,derivative1__63_n_5,derivative1__63_n_6,derivative1__63_n_7}),
        .S({derivative1_i_1__85_n_0,derivative1_i_2__62_n_0,derivative1_i_3__56_n_0,derivative1_i_4__50_n_0}));
  CARRY4 derivative1__64
       (.CI(derivative1__63_n_0),
        .CO({derivative1__64_n_0,derivative1__64_n_1,derivative1__64_n_2,derivative1__64_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__55_n_5,derivative1__55_n_6,derivative1__55_n_7,derivative1__54_n_4}),
        .O({derivative1__64_n_4,derivative1__64_n_5,derivative1__64_n_6,derivative1__64_n_7}),
        .S({derivative1_i_1__86_n_0,derivative1_i_2__63_n_0,derivative1_i_3__57_n_0,derivative1_i_4__51_n_0}));
  CARRY4 derivative1__65
       (.CI(derivative1__64_n_0),
        .CO({derivative1__65_n_0,derivative1__65_n_1,derivative1__65_n_2,derivative1__65_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__56_n_5,derivative1__56_n_6,derivative1__56_n_7,derivative1__55_n_4}),
        .O({derivative1__65_n_4,derivative1__65_n_5,derivative1__65_n_6,derivative1__65_n_7}),
        .S({derivative1_i_1__87_n_0,derivative1_i_2__64_n_0,derivative1_i_3__58_n_0,derivative1_i_4__52_n_0}));
  CARRY4 derivative1__66
       (.CI(derivative1__65_n_0),
        .CO({derivative1__66_n_0,derivative1__66_n_1,derivative1__66_n_2,derivative1__66_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__57_n_5,derivative1__57_n_6,derivative1__57_n_7,derivative1__56_n_4}),
        .O({derivative1__66_n_4,derivative1__66_n_5,derivative1__66_n_6,derivative1__66_n_7}),
        .S({derivative1_i_1__88_n_0,derivative1_i_2__65_n_0,derivative1_i_3__59_n_0,derivative1_i_4__53_n_0}));
  CARRY4 derivative1__67
       (.CI(derivative1__66_n_0),
        .CO({derivative1__67_n_0,derivative1__67_n_1,derivative1__67_n_2,derivative1__67_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__58_n_5,derivative1__58_n_6,derivative1__58_n_7,derivative1__57_n_4}),
        .O({derivative1__67_n_4,derivative1__67_n_5,derivative1__67_n_6,derivative1__67_n_7}),
        .S({derivative1_i_1__89_n_0,derivative1_i_2__66_n_0,derivative1_i_3__60_n_0,derivative1_i_4__54_n_0}));
  CARRY4 derivative1__68
       (.CI(derivative1__67_n_0),
        .CO({derivative1__68_n_0,derivative1__68_n_1,derivative1__68_n_2,derivative1__68_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__59_n_5,derivative1__59_n_6,derivative1__59_n_7,derivative1__58_n_4}),
        .O({derivative1__68_n_4,derivative1__68_n_5,derivative1__68_n_6,derivative1__68_n_7}),
        .S({derivative1_i_1__90_n_0,derivative1_i_2__67_n_0,derivative1_i_3__61_n_0,derivative1_i_4__55_n_0}));
  CARRY4 derivative1__69
       (.CI(derivative1__68_n_0),
        .CO({derivative1__69_n_0,derivative1__69_n_1,derivative1__69_n_2,derivative1__69_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__60_n_5,derivative1__60_n_6,derivative1__60_n_7,derivative1__59_n_4}),
        .O({derivative1__69_n_4,derivative1__69_n_5,derivative1__69_n_6,derivative1__69_n_7}),
        .S({derivative1_i_1__91_n_0,derivative1_i_2__68_n_0,derivative1_i_3__62_n_0,derivative1_i_4__56_n_0}));
  CARRY4 derivative1__7
       (.CI(derivative1__6_n_0),
        .CO({NLW_derivative1__7_CO_UNCONNECTED[3:1],derivative1__287[31]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(NLW_derivative1__7_O_UNCONNECTED[3:0]),
        .S({1'b0,1'b0,1'b0,1'b1}));
  CARRY4 derivative1__70
       (.CI(derivative1__69_n_0),
        .CO({NLW_derivative1__70_CO_UNCONNECTED[3:2],derivative1__287[24],derivative1__70_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,derivative1__287[25],derivative1__60_n_4}),
        .O({NLW_derivative1__70_O_UNCONNECTED[3:1],derivative1__70_n_7}),
        .S({1'b0,1'b0,derivative1_i_1__92_n_0,derivative1_i_2__69_n_0}));
  CARRY4 derivative1__71
       (.CI(1'b0),
        .CO({derivative1__71_n_0,derivative1__71_n_1,derivative1__71_n_2,derivative1__71_n_3}),
        .CYINIT(derivative1__287[24]),
        .DI({derivative1__62_n_5,derivative1__62_n_6,derivative20_in[23],1'b0}),
        .O({derivative1__71_n_4,derivative1__71_n_5,derivative1__71_n_6,NLW_derivative1__71_O_UNCONNECTED[0]}),
        .S({derivative1_i_2__70_n_0,derivative1_i_3__63_n_0,derivative1_i_4__232_n_0,1'b1}));
  CARRY4 derivative1__72
       (.CI(derivative1__71_n_0),
        .CO({derivative1__72_n_0,derivative1__72_n_1,derivative1__72_n_2,derivative1__72_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__63_n_5,derivative1__63_n_6,derivative1__63_n_7,derivative1__62_n_4}),
        .O({derivative1__72_n_4,derivative1__72_n_5,derivative1__72_n_6,derivative1__72_n_7}),
        .S({derivative1_i_1__93_n_0,derivative1_i_2__71_n_0,derivative1_i_3__64_n_0,derivative1_i_4__57_n_0}));
  CARRY4 derivative1__73
       (.CI(derivative1__72_n_0),
        .CO({derivative1__73_n_0,derivative1__73_n_1,derivative1__73_n_2,derivative1__73_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__64_n_5,derivative1__64_n_6,derivative1__64_n_7,derivative1__63_n_4}),
        .O({derivative1__73_n_4,derivative1__73_n_5,derivative1__73_n_6,derivative1__73_n_7}),
        .S({derivative1_i_1__94_n_0,derivative1_i_2__72_n_0,derivative1_i_3__65_n_0,derivative1_i_4__58_n_0}));
  CARRY4 derivative1__74
       (.CI(derivative1__73_n_0),
        .CO({derivative1__74_n_0,derivative1__74_n_1,derivative1__74_n_2,derivative1__74_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__65_n_5,derivative1__65_n_6,derivative1__65_n_7,derivative1__64_n_4}),
        .O({derivative1__74_n_4,derivative1__74_n_5,derivative1__74_n_6,derivative1__74_n_7}),
        .S({derivative1_i_1__95_n_0,derivative1_i_2__73_n_0,derivative1_i_3__66_n_0,derivative1_i_4__59_n_0}));
  CARRY4 derivative1__75
       (.CI(derivative1__74_n_0),
        .CO({derivative1__75_n_0,derivative1__75_n_1,derivative1__75_n_2,derivative1__75_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__66_n_5,derivative1__66_n_6,derivative1__66_n_7,derivative1__65_n_4}),
        .O({derivative1__75_n_4,derivative1__75_n_5,derivative1__75_n_6,derivative1__75_n_7}),
        .S({derivative1_i_1__96_n_0,derivative1_i_2__74_n_0,derivative1_i_3__67_n_0,derivative1_i_4__60_n_0}));
  CARRY4 derivative1__76
       (.CI(derivative1__75_n_0),
        .CO({derivative1__76_n_0,derivative1__76_n_1,derivative1__76_n_2,derivative1__76_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__67_n_5,derivative1__67_n_6,derivative1__67_n_7,derivative1__66_n_4}),
        .O({derivative1__76_n_4,derivative1__76_n_5,derivative1__76_n_6,derivative1__76_n_7}),
        .S({derivative1_i_1__97_n_0,derivative1_i_2__75_n_0,derivative1_i_3__68_n_0,derivative1_i_4__61_n_0}));
  CARRY4 derivative1__77
       (.CI(derivative1__76_n_0),
        .CO({derivative1__77_n_0,derivative1__77_n_1,derivative1__77_n_2,derivative1__77_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__68_n_5,derivative1__68_n_6,derivative1__68_n_7,derivative1__67_n_4}),
        .O({derivative1__77_n_4,derivative1__77_n_5,derivative1__77_n_6,derivative1__77_n_7}),
        .S({derivative1_i_1__98_n_0,derivative1_i_2__76_n_0,derivative1_i_3__69_n_0,derivative1_i_4__62_n_0}));
  CARRY4 derivative1__78
       (.CI(derivative1__77_n_0),
        .CO({derivative1__78_n_0,derivative1__78_n_1,derivative1__78_n_2,derivative1__78_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__69_n_5,derivative1__69_n_6,derivative1__69_n_7,derivative1__68_n_4}),
        .O({derivative1__78_n_4,derivative1__78_n_5,derivative1__78_n_6,derivative1__78_n_7}),
        .S({derivative1_i_1__99_n_0,derivative1_i_2__77_n_0,derivative1_i_3__70_n_0,derivative1_i_4__63_n_0}));
  CARRY4 derivative1__79
       (.CI(derivative1__78_n_0),
        .CO({NLW_derivative1__79_CO_UNCONNECTED[3:2],derivative1__287[23],derivative1__79_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,derivative1__287[24],derivative1__69_n_4}),
        .O({NLW_derivative1__79_O_UNCONNECTED[3:1],derivative1__79_n_7}),
        .S({1'b0,1'b0,derivative1_i_1__100_n_0,derivative1_i_2__78_n_0}));
  CARRY4 derivative1__8
       (.CI(1'b0),
        .CO({derivative1__8_n_0,derivative1__8_n_1,derivative1__8_n_2,derivative1__8_n_3}),
        .CYINIT(derivative1__287[31]),
        .DI({derivative1_n_6,derivative1_n_7,derivative20_in[30],1'b0}),
        .O({derivative1__8_n_4,derivative1__8_n_5,derivative1__8_n_6,NLW_derivative1__8_O_UNCONNECTED[0]}),
        .S({derivative1_i_2__7_n_0,derivative1_i_3__7_n_0,derivative1_i_4__7_n_0,1'b1}));
  CARRY4 derivative1__80
       (.CI(1'b0),
        .CO({derivative1__80_n_0,derivative1__80_n_1,derivative1__80_n_2,derivative1__80_n_3}),
        .CYINIT(derivative1__287[23]),
        .DI({derivative1__71_n_5,derivative1__71_n_6,derivative20_in[22],1'b0}),
        .O({derivative1__80_n_4,derivative1__80_n_5,derivative1__80_n_6,NLW_derivative1__80_O_UNCONNECTED[0]}),
        .S({derivative1_i_2__79_n_0,derivative1_i_3__71_n_0,derivative1_i_4__233_n_0,1'b1}));
  CARRY4 derivative1__81
       (.CI(derivative1__80_n_0),
        .CO({derivative1__81_n_0,derivative1__81_n_1,derivative1__81_n_2,derivative1__81_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__72_n_5,derivative1__72_n_6,derivative1__72_n_7,derivative1__71_n_4}),
        .O({derivative1__81_n_4,derivative1__81_n_5,derivative1__81_n_6,derivative1__81_n_7}),
        .S({derivative1_i_1__101_n_0,derivative1_i_2__80_n_0,derivative1_i_3__72_n_0,derivative1_i_4__64_n_0}));
  CARRY4 derivative1__82
       (.CI(derivative1__81_n_0),
        .CO({derivative1__82_n_0,derivative1__82_n_1,derivative1__82_n_2,derivative1__82_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__73_n_5,derivative1__73_n_6,derivative1__73_n_7,derivative1__72_n_4}),
        .O({derivative1__82_n_4,derivative1__82_n_5,derivative1__82_n_6,derivative1__82_n_7}),
        .S({derivative1_i_1__102_n_0,derivative1_i_2__81_n_0,derivative1_i_3__73_n_0,derivative1_i_4__65_n_0}));
  CARRY4 derivative1__83
       (.CI(derivative1__82_n_0),
        .CO({derivative1__83_n_0,derivative1__83_n_1,derivative1__83_n_2,derivative1__83_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__74_n_5,derivative1__74_n_6,derivative1__74_n_7,derivative1__73_n_4}),
        .O({derivative1__83_n_4,derivative1__83_n_5,derivative1__83_n_6,derivative1__83_n_7}),
        .S({derivative1_i_1__103_n_0,derivative1_i_2__82_n_0,derivative1_i_3__74_n_0,derivative1_i_4__66_n_0}));
  CARRY4 derivative1__84
       (.CI(derivative1__83_n_0),
        .CO({derivative1__84_n_0,derivative1__84_n_1,derivative1__84_n_2,derivative1__84_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__75_n_5,derivative1__75_n_6,derivative1__75_n_7,derivative1__74_n_4}),
        .O({derivative1__84_n_4,derivative1__84_n_5,derivative1__84_n_6,derivative1__84_n_7}),
        .S({derivative1_i_1__104_n_0,derivative1_i_2__83_n_0,derivative1_i_3__75_n_0,derivative1_i_4__67_n_0}));
  CARRY4 derivative1__85
       (.CI(derivative1__84_n_0),
        .CO({derivative1__85_n_0,derivative1__85_n_1,derivative1__85_n_2,derivative1__85_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__76_n_5,derivative1__76_n_6,derivative1__76_n_7,derivative1__75_n_4}),
        .O({derivative1__85_n_4,derivative1__85_n_5,derivative1__85_n_6,derivative1__85_n_7}),
        .S({derivative1_i_1__105_n_0,derivative1_i_2__84_n_0,derivative1_i_3__76_n_0,derivative1_i_4__68_n_0}));
  CARRY4 derivative1__86
       (.CI(derivative1__85_n_0),
        .CO({derivative1__86_n_0,derivative1__86_n_1,derivative1__86_n_2,derivative1__86_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__77_n_5,derivative1__77_n_6,derivative1__77_n_7,derivative1__76_n_4}),
        .O({derivative1__86_n_4,derivative1__86_n_5,derivative1__86_n_6,derivative1__86_n_7}),
        .S({derivative1_i_1__106_n_0,derivative1_i_2__85_n_0,derivative1_i_3__77_n_0,derivative1_i_4__69_n_0}));
  CARRY4 derivative1__87
       (.CI(derivative1__86_n_0),
        .CO({derivative1__87_n_0,derivative1__87_n_1,derivative1__87_n_2,derivative1__87_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__78_n_5,derivative1__78_n_6,derivative1__78_n_7,derivative1__77_n_4}),
        .O({derivative1__87_n_4,derivative1__87_n_5,derivative1__87_n_6,derivative1__87_n_7}),
        .S({derivative1_i_1__107_n_0,derivative1_i_2__86_n_0,derivative1_i_3__78_n_0,derivative1_i_4__70_n_0}));
  CARRY4 derivative1__88
       (.CI(derivative1__87_n_0),
        .CO({NLW_derivative1__88_CO_UNCONNECTED[3:2],derivative1__287[22],derivative1__88_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,derivative1__287[23],derivative1__78_n_4}),
        .O({NLW_derivative1__88_O_UNCONNECTED[3:1],derivative1__88_n_7}),
        .S({1'b0,1'b0,derivative1_i_1__108_n_0,derivative1_i_2__87_n_0}));
  CARRY4 derivative1__89
       (.CI(1'b0),
        .CO({derivative1__89_n_0,derivative1__89_n_1,derivative1__89_n_2,derivative1__89_n_3}),
        .CYINIT(derivative1__287[22]),
        .DI({derivative1__80_n_5,derivative1__80_n_6,derivative20_in[21],1'b0}),
        .O({derivative1__89_n_4,derivative1__89_n_5,derivative1__89_n_6,NLW_derivative1__89_O_UNCONNECTED[0]}),
        .S({derivative1_i_2__88_n_0,derivative1_i_3__79_n_0,derivative1_i_4__234_n_0,1'b1}));
  CARRY4 derivative1__9
       (.CI(derivative1__8_n_0),
        .CO({derivative1__9_n_0,derivative1__9_n_1,derivative1__9_n_2,derivative1__9_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__0_n_6,derivative1__0_n_7,derivative1_n_4,derivative1_n_5}),
        .O({derivative1__9_n_4,derivative1__9_n_5,derivative1__9_n_6,derivative1__9_n_7}),
        .S({derivative1_i_1__37_n_0,derivative1_i_2__8_n_0,derivative1_i_3__8_n_0,derivative1_i_4__8_n_0}));
  CARRY4 derivative1__90
       (.CI(derivative1__89_n_0),
        .CO({derivative1__90_n_0,derivative1__90_n_1,derivative1__90_n_2,derivative1__90_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__81_n_5,derivative1__81_n_6,derivative1__81_n_7,derivative1__80_n_4}),
        .O({derivative1__90_n_4,derivative1__90_n_5,derivative1__90_n_6,derivative1__90_n_7}),
        .S({derivative1_i_1__109_n_0,derivative1_i_2__89_n_0,derivative1_i_3__80_n_0,derivative1_i_4__71_n_0}));
  CARRY4 derivative1__91
       (.CI(derivative1__90_n_0),
        .CO({derivative1__91_n_0,derivative1__91_n_1,derivative1__91_n_2,derivative1__91_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__82_n_5,derivative1__82_n_6,derivative1__82_n_7,derivative1__81_n_4}),
        .O({derivative1__91_n_4,derivative1__91_n_5,derivative1__91_n_6,derivative1__91_n_7}),
        .S({derivative1_i_1__110_n_0,derivative1_i_2__90_n_0,derivative1_i_3__81_n_0,derivative1_i_4__72_n_0}));
  CARRY4 derivative1__92
       (.CI(derivative1__91_n_0),
        .CO({derivative1__92_n_0,derivative1__92_n_1,derivative1__92_n_2,derivative1__92_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__83_n_5,derivative1__83_n_6,derivative1__83_n_7,derivative1__82_n_4}),
        .O({derivative1__92_n_4,derivative1__92_n_5,derivative1__92_n_6,derivative1__92_n_7}),
        .S({derivative1_i_1__111_n_0,derivative1_i_2__91_n_0,derivative1_i_3__82_n_0,derivative1_i_4__73_n_0}));
  CARRY4 derivative1__93
       (.CI(derivative1__92_n_0),
        .CO({derivative1__93_n_0,derivative1__93_n_1,derivative1__93_n_2,derivative1__93_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__84_n_5,derivative1__84_n_6,derivative1__84_n_7,derivative1__83_n_4}),
        .O({derivative1__93_n_4,derivative1__93_n_5,derivative1__93_n_6,derivative1__93_n_7}),
        .S({derivative1_i_1__112_n_0,derivative1_i_2__92_n_0,derivative1_i_3__83_n_0,derivative1_i_4__74_n_0}));
  CARRY4 derivative1__94
       (.CI(derivative1__93_n_0),
        .CO({derivative1__94_n_0,derivative1__94_n_1,derivative1__94_n_2,derivative1__94_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__85_n_5,derivative1__85_n_6,derivative1__85_n_7,derivative1__84_n_4}),
        .O({derivative1__94_n_4,derivative1__94_n_5,derivative1__94_n_6,derivative1__94_n_7}),
        .S({derivative1_i_1__113_n_0,derivative1_i_2__93_n_0,derivative1_i_3__84_n_0,derivative1_i_4__75_n_0}));
  CARRY4 derivative1__95
       (.CI(derivative1__94_n_0),
        .CO({derivative1__95_n_0,derivative1__95_n_1,derivative1__95_n_2,derivative1__95_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__86_n_5,derivative1__86_n_6,derivative1__86_n_7,derivative1__85_n_4}),
        .O({derivative1__95_n_4,derivative1__95_n_5,derivative1__95_n_6,derivative1__95_n_7}),
        .S({derivative1_i_1__114_n_0,derivative1_i_2__94_n_0,derivative1_i_3__85_n_0,derivative1_i_4__76_n_0}));
  CARRY4 derivative1__96
       (.CI(derivative1__95_n_0),
        .CO({derivative1__96_n_0,derivative1__96_n_1,derivative1__96_n_2,derivative1__96_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__87_n_5,derivative1__87_n_6,derivative1__87_n_7,derivative1__86_n_4}),
        .O({derivative1__96_n_4,derivative1__96_n_5,derivative1__96_n_6,derivative1__96_n_7}),
        .S({derivative1_i_1__115_n_0,derivative1_i_2__95_n_0,derivative1_i_3__86_n_0,derivative1_i_4__77_n_0}));
  CARRY4 derivative1__97
       (.CI(derivative1__96_n_0),
        .CO({NLW_derivative1__97_CO_UNCONNECTED[3:2],derivative1__287[21],derivative1__97_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,derivative1__287[22],derivative1__87_n_4}),
        .O({NLW_derivative1__97_O_UNCONNECTED[3:1],derivative1__97_n_7}),
        .S({1'b0,1'b0,derivative1_i_1__116_n_0,derivative1_i_2__96_n_0}));
  CARRY4 derivative1__98
       (.CI(1'b0),
        .CO({derivative1__98_n_0,derivative1__98_n_1,derivative1__98_n_2,derivative1__98_n_3}),
        .CYINIT(derivative1__287[21]),
        .DI({derivative1__89_n_5,derivative1__89_n_6,derivative20_in[20],1'b0}),
        .O({derivative1__98_n_4,derivative1__98_n_5,derivative1__98_n_6,NLW_derivative1__98_O_UNCONNECTED[0]}),
        .S({derivative1_i_2__97_n_0,derivative1_i_3__87_n_0,derivative1_i_4__235_n_0,1'b1}));
  CARRY4 derivative1__99
       (.CI(derivative1__98_n_0),
        .CO({derivative1__99_n_0,derivative1__99_n_1,derivative1__99_n_2,derivative1__99_n_3}),
        .CYINIT(1'b0),
        .DI({derivative1__90_n_5,derivative1__90_n_6,derivative1__90_n_7,derivative1__89_n_4}),
        .O({derivative1__99_n_4,derivative1__99_n_5,derivative1__99_n_6,derivative1__99_n_7}),
        .S({derivative1_i_1__117_n_0,derivative1_i_2__98_n_0,derivative1_i_3__88_n_0,derivative1_i_4__78_n_0}));
  LUT6 #(
    .INIT(64'h04BF04BF048C37BF)) 
    derivative1_i_1
       (.I0(\timestamp_new_0[30] [3]),
        .I1(CO),
        .I2(dt00_in[3]),
        .I3(derivative1_i_9_n_5),
        .I4(integral1_i_38_0[2]),
        .I5(integral1__1_i_22_0[2]),
        .O(derivative1_i_1_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 derivative1_i_10
       (.CI(derivative1_i_5__5_n_0),
        .CO({NLW_derivative1_i_10_CO_UNCONNECTED[3:2],derivative1_i_10_n_2,derivative1_i_10_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({NLW_derivative1_i_10_O_UNCONNECTED[3],derivative1_i_10_n_5,derivative1_i_10_n_6,derivative1_i_10_n_7}),
        .S({1'b0,derivative1_i_16_n_0,derivative1_i_17_n_0,derivative1_i_18_n_0}));
  LUT3 #(
    .INIT(8'h47)) 
    derivative1_i_10__2
       (.I0(dt00_in[24]),
        .I1(CO),
        .I2(integral1__1_i_30_0[3]),
        .O(derivative1_i_10__2_n_0));
  LUT3 #(
    .INIT(8'h47)) 
    derivative1_i_10__3
       (.I0(dt00_in[20]),
        .I1(CO),
        .I2(integral1__1_i_34_0[3]),
        .O(derivative1_i_10__3_n_0));
  LUT3 #(
    .INIT(8'h47)) 
    derivative1_i_10__4
       (.I0(dt00_in[16]),
        .I1(CO),
        .I2(integral1_i_25_0[3]),
        .O(derivative1_i_10__4_n_0));
  LUT3 #(
    .INIT(8'h47)) 
    derivative1_i_10__5
       (.I0(dt00_in[12]),
        .I1(CO),
        .I2(integral1_i_29_0[3]),
        .O(derivative1_i_10__5_n_0));
  LUT3 #(
    .INIT(8'h47)) 
    derivative1_i_10__6
       (.I0(dt00_in[8]),
        .I1(CO),
        .I2(integral1_i_33_0[3]),
        .O(derivative1_i_10__6_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    derivative1_i_10__7
       (.I0(derivative4[1]),
        .O(derivative1_i_10__7_n_0));
  LUT3 #(
    .INIT(8'h47)) 
    derivative1_i_11__0
       (.I0(dt00_in[27]),
        .I1(CO),
        .I2(dt0[2]),
        .O(derivative1_i_11__0_n_0));
  LUT3 #(
    .INIT(8'h47)) 
    derivative1_i_11__1
       (.I0(dt00_in[23]),
        .I1(CO),
        .I2(integral1__1_i_30_0[2]),
        .O(derivative1_i_11__1_n_0));
  LUT3 #(
    .INIT(8'h47)) 
    derivative1_i_11__2
       (.I0(dt00_in[19]),
        .I1(CO),
        .I2(integral1__1_i_34_0[2]),
        .O(derivative1_i_11__2_n_0));
  LUT3 #(
    .INIT(8'h47)) 
    derivative1_i_11__3
       (.I0(dt00_in[15]),
        .I1(CO),
        .I2(integral1_i_25_0[2]),
        .O(derivative1_i_11__3_n_0));
  LUT3 #(
    .INIT(8'h47)) 
    derivative1_i_11__4
       (.I0(dt00_in[11]),
        .I1(CO),
        .I2(integral1_i_29_0[2]),
        .O(derivative1_i_11__4_n_0));
  LUT3 #(
    .INIT(8'h47)) 
    derivative1_i_11__5
       (.I0(dt00_in[7]),
        .I1(CO),
        .I2(integral1_i_33_0[2]),
        .O(derivative1_i_11__5_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    derivative1_i_11__6
       (.I0(dt00_in[0]),
        .O(derivative1_i_11__6_n_0));
  LUT3 #(
    .INIT(8'h47)) 
    derivative1_i_12__0
       (.I0(dt00_in[26]),
        .I1(CO),
        .I2(dt0[1]),
        .O(derivative1_i_12__0_n_0));
  LUT3 #(
    .INIT(8'h47)) 
    derivative1_i_12__1
       (.I0(dt00_in[22]),
        .I1(CO),
        .I2(integral1__1_i_30_0[1]),
        .O(derivative1_i_12__1_n_0));
  LUT3 #(
    .INIT(8'h47)) 
    derivative1_i_12__2
       (.I0(dt00_in[18]),
        .I1(CO),
        .I2(integral1__1_i_34_0[1]),
        .O(derivative1_i_12__2_n_0));
  LUT3 #(
    .INIT(8'h47)) 
    derivative1_i_12__3
       (.I0(dt00_in[14]),
        .I1(CO),
        .I2(integral1_i_25_0[1]),
        .O(derivative1_i_12__3_n_0));
  LUT3 #(
    .INIT(8'h47)) 
    derivative1_i_12__4
       (.I0(dt00_in[10]),
        .I1(CO),
        .I2(integral1_i_29_0[1]),
        .O(derivative1_i_12__4_n_0));
  LUT3 #(
    .INIT(8'h47)) 
    derivative1_i_12__5
       (.I0(dt00_in[6]),
        .I1(CO),
        .I2(integral1_i_33_0[1]),
        .O(derivative1_i_12__5_n_0));
  LUT3 #(
    .INIT(8'h47)) 
    derivative1_i_12__6
       (.I0(dt00_in[4]),
        .I1(CO),
        .I2(integral1_i_38_0[3]),
        .O(derivative1_i_12__6_n_0));
  LUT3 #(
    .INIT(8'h47)) 
    derivative1_i_13
       (.I0(dt00_in[25]),
        .I1(CO),
        .I2(dt0[0]),
        .O(derivative1_i_13_n_0));
  LUT3 #(
    .INIT(8'h47)) 
    derivative1_i_13__0
       (.I0(dt00_in[21]),
        .I1(CO),
        .I2(integral1__1_i_30_0[0]),
        .O(derivative1_i_13__0_n_0));
  LUT3 #(
    .INIT(8'h47)) 
    derivative1_i_13__1
       (.I0(dt00_in[17]),
        .I1(CO),
        .I2(integral1__1_i_34_0[0]),
        .O(derivative1_i_13__1_n_0));
  LUT3 #(
    .INIT(8'h47)) 
    derivative1_i_13__2
       (.I0(dt00_in[13]),
        .I1(CO),
        .I2(integral1_i_25_0[0]),
        .O(derivative1_i_13__2_n_0));
  LUT3 #(
    .INIT(8'h47)) 
    derivative1_i_13__3
       (.I0(dt00_in[9]),
        .I1(CO),
        .I2(integral1_i_29_0[0]),
        .O(derivative1_i_13__3_n_0));
  LUT3 #(
    .INIT(8'h47)) 
    derivative1_i_13__4
       (.I0(dt00_in[5]),
        .I1(CO),
        .I2(integral1_i_33_0[0]),
        .O(derivative1_i_13__4_n_0));
  LUT3 #(
    .INIT(8'h47)) 
    derivative1_i_13__5
       (.I0(dt00_in[3]),
        .I1(CO),
        .I2(integral1_i_38_0[2]),
        .O(derivative1_i_13__5_n_0));
  LUT3 #(
    .INIT(8'h47)) 
    derivative1_i_14
       (.I0(dt00_in[2]),
        .I1(CO),
        .I2(integral1_i_38_0[1]),
        .O(derivative1_i_14_n_0));
  LUT3 #(
    .INIT(8'h47)) 
    derivative1_i_15
       (.I0(dt00_in[1]),
        .I1(CO),
        .I2(integral1_i_38_0[0]),
        .O(derivative1_i_15_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    derivative1_i_16
       (.I0(derivative4[31]),
        .O(derivative1_i_16_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    derivative1_i_17
       (.I0(derivative4[30]),
        .O(derivative1_i_17_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    derivative1_i_18
       (.I0(derivative4[29]),
        .O(derivative1_i_18_n_0));
  LUT6 #(
    .INIT(64'h04BF04BF048C37BF)) 
    derivative1_i_1__0
       (.I0(\timestamp_new_0[30] [3]),
        .I1(CO),
        .I2(dt00_in[7]),
        .I3(derivative1_i_9__0_n_5),
        .I4(integral1_i_33_0[2]),
        .I5(integral1__1_i_22_0[2]),
        .O(derivative1_i_1__0_n_0));
  LUT6 #(
    .INIT(64'h04BF04BF048C37BF)) 
    derivative1_i_1__1
       (.I0(\timestamp_new_0[30] [3]),
        .I1(CO),
        .I2(dt00_in[11]),
        .I3(derivative1_i_9__1_n_5),
        .I4(integral1_i_29_0[2]),
        .I5(integral1__1_i_22_0[2]),
        .O(derivative1_i_1__1_n_0));
  LUT3 #(
    .INIT(8'hB8)) 
    derivative1_i_1__10
       (.I0(derivative1_i_5__5_n_5),
        .I1(derivative4[31]),
        .I2(derivative4[27]),
        .O(derivative20_in[27]));
  LUT2 #(
    .INIT(4'h6)) 
    derivative1_i_1__100
       (.I0(derivative1__287[24]),
        .I1(derivative1__70_n_7),
        .O(derivative1_i_1__100_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__101
       (.I0(derivative1__287[23]),
        .I1(derivative1_i_5__12_n_0),
        .I2(derivative1__72_n_5),
        .O(derivative1_i_1__101_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__102
       (.I0(derivative1__287[23]),
        .I1(derivative1_i_5__11_n_0),
        .I2(derivative1__73_n_5),
        .O(derivative1_i_1__102_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__103
       (.I0(derivative1__287[23]),
        .I1(derivative1_i_5__10_n_0),
        .I2(derivative1__74_n_5),
        .O(derivative1_i_1__103_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__104
       (.I0(derivative1__287[23]),
        .I1(derivative1_i_5__9_n_0),
        .I2(derivative1__75_n_5),
        .O(derivative1_i_1__104_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__105
       (.I0(derivative1__287[23]),
        .I1(derivative1_i_5__8_n_0),
        .I2(derivative1__76_n_5),
        .O(derivative1_i_1__105_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__106
       (.I0(derivative1__287[23]),
        .I1(derivative1_i_5__7_n_0),
        .I2(derivative1__77_n_5),
        .O(derivative1_i_1__106_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__107
       (.I0(derivative1__287[23]),
        .I1(derivative1__15_3),
        .I2(derivative1__78_n_5),
        .O(derivative1_i_1__107_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    derivative1_i_1__108
       (.I0(derivative1__287[23]),
        .I1(derivative1__79_n_7),
        .O(derivative1_i_1__108_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__109
       (.I0(derivative1__287[22]),
        .I1(derivative1_i_5__12_n_0),
        .I2(derivative1__81_n_5),
        .O(derivative1_i_1__109_n_0));
  LUT3 #(
    .INIT(8'hB8)) 
    derivative1_i_1__11
       (.I0(derivative1_i_5__5_n_6),
        .I1(derivative4[31]),
        .I2(derivative4[26]),
        .O(derivative20_in[26]));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__110
       (.I0(derivative1__287[22]),
        .I1(derivative1_i_5__11_n_0),
        .I2(derivative1__82_n_5),
        .O(derivative1_i_1__110_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__111
       (.I0(derivative1__287[22]),
        .I1(derivative1_i_5__10_n_0),
        .I2(derivative1__83_n_5),
        .O(derivative1_i_1__111_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__112
       (.I0(derivative1__287[22]),
        .I1(derivative1_i_5__9_n_0),
        .I2(derivative1__84_n_5),
        .O(derivative1_i_1__112_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__113
       (.I0(derivative1__287[22]),
        .I1(derivative1_i_5__8_n_0),
        .I2(derivative1__85_n_5),
        .O(derivative1_i_1__113_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__114
       (.I0(derivative1__287[22]),
        .I1(derivative1_i_5__7_n_0),
        .I2(derivative1__86_n_5),
        .O(derivative1_i_1__114_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__115
       (.I0(derivative1__287[22]),
        .I1(derivative1__15_3),
        .I2(derivative1__87_n_5),
        .O(derivative1_i_1__115_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    derivative1_i_1__116
       (.I0(derivative1__287[22]),
        .I1(derivative1__88_n_7),
        .O(derivative1_i_1__116_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__117
       (.I0(derivative1__287[21]),
        .I1(derivative1_i_5__12_n_0),
        .I2(derivative1__90_n_5),
        .O(derivative1_i_1__117_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__118
       (.I0(derivative1__287[21]),
        .I1(derivative1_i_5__11_n_0),
        .I2(derivative1__91_n_5),
        .O(derivative1_i_1__118_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__119
       (.I0(derivative1__287[21]),
        .I1(derivative1_i_5__10_n_0),
        .I2(derivative1__92_n_5),
        .O(derivative1_i_1__119_n_0));
  LUT3 #(
    .INIT(8'hB8)) 
    derivative1_i_1__12
       (.I0(derivative1_i_5__5_n_7),
        .I1(derivative4[31]),
        .I2(derivative4[25]),
        .O(derivative20_in[25]));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__120
       (.I0(derivative1__287[21]),
        .I1(derivative1_i_5__9_n_0),
        .I2(derivative1__93_n_5),
        .O(derivative1_i_1__120_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__121
       (.I0(derivative1__287[21]),
        .I1(derivative1_i_5__8_n_0),
        .I2(derivative1__94_n_5),
        .O(derivative1_i_1__121_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__122
       (.I0(derivative1__287[21]),
        .I1(derivative1_i_5__7_n_0),
        .I2(derivative1__95_n_5),
        .O(derivative1_i_1__122_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__123
       (.I0(derivative1__287[21]),
        .I1(derivative1__15_3),
        .I2(derivative1__96_n_5),
        .O(derivative1_i_1__123_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    derivative1_i_1__124
       (.I0(derivative1__287[21]),
        .I1(derivative1__97_n_7),
        .O(derivative1_i_1__124_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__125
       (.I0(derivative1__287[20]),
        .I1(derivative1_i_5__12_n_0),
        .I2(derivative1__99_n_5),
        .O(derivative1_i_1__125_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__126
       (.I0(derivative1__287[20]),
        .I1(derivative1_i_5__11_n_0),
        .I2(derivative1__100_n_5),
        .O(derivative1_i_1__126_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__127
       (.I0(derivative1__287[20]),
        .I1(derivative1_i_5__10_n_0),
        .I2(derivative1__101_n_5),
        .O(derivative1_i_1__127_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__128
       (.I0(derivative1__287[20]),
        .I1(derivative1_i_5__9_n_0),
        .I2(derivative1__102_n_5),
        .O(derivative1_i_1__128_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__129
       (.I0(derivative1__287[20]),
        .I1(derivative1_i_5__8_n_0),
        .I2(derivative1__103_n_5),
        .O(derivative1_i_1__129_n_0));
  LUT3 #(
    .INIT(8'hB8)) 
    derivative1_i_1__13
       (.I0(derivative1_i_5__4_n_4),
        .I1(derivative4[31]),
        .I2(derivative4[24]),
        .O(derivative20_in[24]));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__130
       (.I0(derivative1__287[20]),
        .I1(derivative1_i_5__7_n_0),
        .I2(derivative1__104_n_5),
        .O(derivative1_i_1__130_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__131
       (.I0(derivative1__287[20]),
        .I1(derivative1__15_3),
        .I2(derivative1__105_n_5),
        .O(derivative1_i_1__131_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    derivative1_i_1__132
       (.I0(derivative1__287[20]),
        .I1(derivative1__106_n_7),
        .O(derivative1_i_1__132_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__133
       (.I0(derivative1__287[19]),
        .I1(derivative1_i_5__12_n_0),
        .I2(derivative1__108_n_5),
        .O(derivative1_i_1__133_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__134
       (.I0(derivative1__287[19]),
        .I1(derivative1_i_5__11_n_0),
        .I2(derivative1__109_n_5),
        .O(derivative1_i_1__134_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__135
       (.I0(derivative1__287[19]),
        .I1(derivative1_i_5__10_n_0),
        .I2(derivative1__110_n_5),
        .O(derivative1_i_1__135_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__136
       (.I0(derivative1__287[19]),
        .I1(derivative1_i_5__9_n_0),
        .I2(derivative1__111_n_5),
        .O(derivative1_i_1__136_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__137
       (.I0(derivative1__287[19]),
        .I1(derivative1_i_5__8_n_0),
        .I2(derivative1__112_n_5),
        .O(derivative1_i_1__137_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__138
       (.I0(derivative1__287[19]),
        .I1(derivative1_i_5__7_n_0),
        .I2(derivative1__113_n_5),
        .O(derivative1_i_1__138_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__139
       (.I0(derivative1__287[19]),
        .I1(derivative1__15_3),
        .I2(derivative1__114_n_5),
        .O(derivative1_i_1__139_n_0));
  LUT3 #(
    .INIT(8'hB8)) 
    derivative1_i_1__14
       (.I0(derivative1_i_5__4_n_5),
        .I1(derivative4[31]),
        .I2(derivative4[23]),
        .O(derivative20_in[23]));
  LUT2 #(
    .INIT(4'h6)) 
    derivative1_i_1__140
       (.I0(derivative1__287[19]),
        .I1(derivative1__115_n_7),
        .O(derivative1_i_1__140_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__141
       (.I0(derivative1__287[18]),
        .I1(derivative1_i_5__12_n_0),
        .I2(derivative1__117_n_5),
        .O(derivative1_i_1__141_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__142
       (.I0(derivative1__287[18]),
        .I1(derivative1_i_5__11_n_0),
        .I2(derivative1__118_n_5),
        .O(derivative1_i_1__142_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__143
       (.I0(derivative1__287[18]),
        .I1(derivative1_i_5__10_n_0),
        .I2(derivative1__119_n_5),
        .O(derivative1_i_1__143_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__144
       (.I0(derivative1__287[18]),
        .I1(derivative1_i_5__9_n_0),
        .I2(derivative1__120_n_5),
        .O(derivative1_i_1__144_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__145
       (.I0(derivative1__287[18]),
        .I1(derivative1_i_5__8_n_0),
        .I2(derivative1__121_n_5),
        .O(derivative1_i_1__145_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__146
       (.I0(derivative1__287[18]),
        .I1(derivative1_i_5__7_n_0),
        .I2(derivative1__122_n_5),
        .O(derivative1_i_1__146_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__147
       (.I0(derivative1__287[18]),
        .I1(derivative1__15_3),
        .I2(derivative1__123_n_5),
        .O(derivative1_i_1__147_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    derivative1_i_1__148
       (.I0(derivative1__287[18]),
        .I1(derivative1__124_n_7),
        .O(derivative1_i_1__148_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__149
       (.I0(derivative1__287[17]),
        .I1(derivative1_i_5__12_n_0),
        .I2(derivative1__126_n_5),
        .O(derivative1_i_1__149_n_0));
  LUT3 #(
    .INIT(8'hB8)) 
    derivative1_i_1__15
       (.I0(derivative1_i_5__4_n_6),
        .I1(derivative4[31]),
        .I2(derivative4[22]),
        .O(derivative20_in[22]));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__150
       (.I0(derivative1__287[17]),
        .I1(derivative1_i_5__11_n_0),
        .I2(derivative1__127_n_5),
        .O(derivative1_i_1__150_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__151
       (.I0(derivative1__287[17]),
        .I1(derivative1_i_5__10_n_0),
        .I2(derivative1__128_n_5),
        .O(derivative1_i_1__151_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__152
       (.I0(derivative1__287[17]),
        .I1(derivative1_i_5__9_n_0),
        .I2(derivative1__129_n_5),
        .O(derivative1_i_1__152_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__153
       (.I0(derivative1__287[17]),
        .I1(derivative1_i_5__8_n_0),
        .I2(derivative1__130_n_5),
        .O(derivative1_i_1__153_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__154
       (.I0(derivative1__287[17]),
        .I1(derivative1_i_5__7_n_0),
        .I2(derivative1__131_n_5),
        .O(derivative1_i_1__154_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__155
       (.I0(derivative1__287[17]),
        .I1(derivative1__15_3),
        .I2(derivative1__132_n_5),
        .O(derivative1_i_1__155_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    derivative1_i_1__156
       (.I0(derivative1__287[17]),
        .I1(derivative1__133_n_7),
        .O(derivative1_i_1__156_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__157
       (.I0(derivative1__287[16]),
        .I1(derivative1_i_5__12_n_0),
        .I2(derivative1__135_n_5),
        .O(derivative1_i_1__157_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__158
       (.I0(derivative1__287[16]),
        .I1(derivative1_i_5__11_n_0),
        .I2(derivative1__136_n_5),
        .O(derivative1_i_1__158_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__159
       (.I0(derivative1__287[16]),
        .I1(derivative1_i_5__10_n_0),
        .I2(derivative1__137_n_5),
        .O(derivative1_i_1__159_n_0));
  LUT3 #(
    .INIT(8'hB8)) 
    derivative1_i_1__16
       (.I0(derivative1_i_5__4_n_7),
        .I1(derivative4[31]),
        .I2(derivative4[21]),
        .O(derivative20_in[21]));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__160
       (.I0(derivative1__287[16]),
        .I1(derivative1_i_5__9_n_0),
        .I2(derivative1__138_n_5),
        .O(derivative1_i_1__160_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__161
       (.I0(derivative1__287[16]),
        .I1(derivative1_i_5__8_n_0),
        .I2(derivative1__139_n_5),
        .O(derivative1_i_1__161_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__162
       (.I0(derivative1__287[16]),
        .I1(derivative1_i_5__7_n_0),
        .I2(derivative1__140_n_5),
        .O(derivative1_i_1__162_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__163
       (.I0(derivative1__287[16]),
        .I1(derivative1__15_3),
        .I2(derivative1__141_n_5),
        .O(derivative1_i_1__163_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    derivative1_i_1__164
       (.I0(derivative1__287[16]),
        .I1(derivative1__142_n_7),
        .O(derivative1_i_1__164_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__165
       (.I0(derivative1__287[15]),
        .I1(derivative1_i_5__12_n_0),
        .I2(derivative1__144_n_5),
        .O(derivative1_i_1__165_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__166
       (.I0(derivative1__287[15]),
        .I1(derivative1_i_5__11_n_0),
        .I2(derivative1__145_n_5),
        .O(derivative1_i_1__166_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__167
       (.I0(derivative1__287[15]),
        .I1(derivative1_i_5__10_n_0),
        .I2(derivative1__146_n_5),
        .O(derivative1_i_1__167_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__168
       (.I0(derivative1__287[15]),
        .I1(derivative1_i_5__9_n_0),
        .I2(derivative1__147_n_5),
        .O(derivative1_i_1__168_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__169
       (.I0(derivative1__287[15]),
        .I1(derivative1_i_5__8_n_0),
        .I2(derivative1__148_n_5),
        .O(derivative1_i_1__169_n_0));
  LUT3 #(
    .INIT(8'hB8)) 
    derivative1_i_1__17
       (.I0(derivative1_i_5__3_n_4),
        .I1(derivative4[31]),
        .I2(derivative4[20]),
        .O(derivative20_in[20]));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__170
       (.I0(derivative1__287[15]),
        .I1(derivative1_i_5__7_n_0),
        .I2(derivative1__149_n_5),
        .O(derivative1_i_1__170_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__171
       (.I0(derivative1__287[15]),
        .I1(derivative1__15_3),
        .I2(derivative1__150_n_5),
        .O(derivative1_i_1__171_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    derivative1_i_1__172
       (.I0(derivative1__287[15]),
        .I1(derivative1__151_n_7),
        .O(derivative1_i_1__172_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__173
       (.I0(derivative1__287[14]),
        .I1(derivative1_i_5__12_n_0),
        .I2(derivative1__153_n_5),
        .O(derivative1_i_1__173_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__174
       (.I0(derivative1__287[14]),
        .I1(derivative1_i_5__11_n_0),
        .I2(derivative1__154_n_5),
        .O(derivative1_i_1__174_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__175
       (.I0(derivative1__287[14]),
        .I1(derivative1_i_5__10_n_0),
        .I2(derivative1__155_n_5),
        .O(derivative1_i_1__175_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__176
       (.I0(derivative1__287[14]),
        .I1(derivative1_i_5__9_n_0),
        .I2(derivative1__156_n_5),
        .O(derivative1_i_1__176_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__177
       (.I0(derivative1__287[14]),
        .I1(derivative1_i_5__8_n_0),
        .I2(derivative1__157_n_5),
        .O(derivative1_i_1__177_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__178
       (.I0(derivative1__287[14]),
        .I1(derivative1_i_5__7_n_0),
        .I2(derivative1__158_n_5),
        .O(derivative1_i_1__178_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__179
       (.I0(derivative1__287[14]),
        .I1(derivative1__15_3),
        .I2(derivative1__159_n_5),
        .O(derivative1_i_1__179_n_0));
  LUT3 #(
    .INIT(8'hB8)) 
    derivative1_i_1__18
       (.I0(derivative1_i_5__3_n_5),
        .I1(derivative4[31]),
        .I2(derivative4[19]),
        .O(derivative20_in[19]));
  LUT2 #(
    .INIT(4'h6)) 
    derivative1_i_1__180
       (.I0(derivative1__287[14]),
        .I1(derivative1__160_n_7),
        .O(derivative1_i_1__180_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__181
       (.I0(derivative1__287[13]),
        .I1(derivative1_i_5__12_n_0),
        .I2(derivative1__162_n_5),
        .O(derivative1_i_1__181_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__182
       (.I0(derivative1__287[13]),
        .I1(derivative1_i_5__11_n_0),
        .I2(derivative1__163_n_5),
        .O(derivative1_i_1__182_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__183
       (.I0(derivative1__287[13]),
        .I1(derivative1_i_5__10_n_0),
        .I2(derivative1__164_n_5),
        .O(derivative1_i_1__183_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__184
       (.I0(derivative1__287[13]),
        .I1(derivative1_i_5__9_n_0),
        .I2(derivative1__165_n_5),
        .O(derivative1_i_1__184_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__185
       (.I0(derivative1__287[13]),
        .I1(derivative1_i_5__8_n_0),
        .I2(derivative1__166_n_5),
        .O(derivative1_i_1__185_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__186
       (.I0(derivative1__287[13]),
        .I1(derivative1_i_5__7_n_0),
        .I2(derivative1__167_n_5),
        .O(derivative1_i_1__186_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__187
       (.I0(derivative1__287[13]),
        .I1(derivative1__15_3),
        .I2(derivative1__168_n_5),
        .O(derivative1_i_1__187_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    derivative1_i_1__188
       (.I0(derivative1__287[13]),
        .I1(derivative1__169_n_7),
        .O(derivative1_i_1__188_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__189
       (.I0(derivative1__287[12]),
        .I1(derivative1_i_5__12_n_0),
        .I2(derivative1__171_n_5),
        .O(derivative1_i_1__189_n_0));
  LUT3 #(
    .INIT(8'hB8)) 
    derivative1_i_1__19
       (.I0(derivative1_i_5__3_n_6),
        .I1(derivative4[31]),
        .I2(derivative4[18]),
        .O(derivative20_in[18]));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__190
       (.I0(derivative1__287[12]),
        .I1(derivative1_i_5__11_n_0),
        .I2(derivative1__172_n_5),
        .O(derivative1_i_1__190_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__191
       (.I0(derivative1__287[12]),
        .I1(derivative1_i_5__10_n_0),
        .I2(derivative1__173_n_5),
        .O(derivative1_i_1__191_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__192
       (.I0(derivative1__287[12]),
        .I1(derivative1_i_5__9_n_0),
        .I2(derivative1__174_n_5),
        .O(derivative1_i_1__192_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__193
       (.I0(derivative1__287[12]),
        .I1(derivative1_i_5__8_n_0),
        .I2(derivative1__175_n_5),
        .O(derivative1_i_1__193_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__194
       (.I0(derivative1__287[12]),
        .I1(derivative1_i_5__7_n_0),
        .I2(derivative1__176_n_5),
        .O(derivative1_i_1__194_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__195
       (.I0(derivative1__287[12]),
        .I1(derivative1__15_3),
        .I2(derivative1__177_n_5),
        .O(derivative1_i_1__195_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    derivative1_i_1__196
       (.I0(derivative1__287[12]),
        .I1(derivative1__178_n_7),
        .O(derivative1_i_1__196_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__197
       (.I0(derivative1__287[11]),
        .I1(derivative1_i_5__12_n_0),
        .I2(derivative1__180_n_5),
        .O(derivative1_i_1__197_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__198
       (.I0(derivative1__287[11]),
        .I1(derivative1_i_5__11_n_0),
        .I2(derivative1__181_n_5),
        .O(derivative1_i_1__198_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__199
       (.I0(derivative1__287[11]),
        .I1(derivative1_i_5__10_n_0),
        .I2(derivative1__182_n_5),
        .O(derivative1_i_1__199_n_0));
  LUT6 #(
    .INIT(64'h04BF04BF048C37BF)) 
    derivative1_i_1__2
       (.I0(\timestamp_new_0[30] [3]),
        .I1(CO),
        .I2(dt00_in[15]),
        .I3(derivative1_i_9__2_n_5),
        .I4(integral1_i_25_0[2]),
        .I5(integral1__1_i_22_0[2]),
        .O(derivative1_i_1__2_n_0));
  LUT3 #(
    .INIT(8'hB8)) 
    derivative1_i_1__20
       (.I0(derivative1_i_5__3_n_7),
        .I1(derivative4[31]),
        .I2(derivative4[17]),
        .O(derivative20_in[17]));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__200
       (.I0(derivative1__287[11]),
        .I1(derivative1_i_5__9_n_0),
        .I2(derivative1__183_n_5),
        .O(derivative1_i_1__200_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__201
       (.I0(derivative1__287[11]),
        .I1(derivative1_i_5__8_n_0),
        .I2(derivative1__184_n_5),
        .O(derivative1_i_1__201_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__202
       (.I0(derivative1__287[11]),
        .I1(derivative1_i_5__7_n_0),
        .I2(derivative1__185_n_5),
        .O(derivative1_i_1__202_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__203
       (.I0(derivative1__287[11]),
        .I1(derivative1__15_3),
        .I2(derivative1__186_n_5),
        .O(derivative1_i_1__203_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    derivative1_i_1__204
       (.I0(derivative1__287[11]),
        .I1(derivative1__187_n_7),
        .O(derivative1_i_1__204_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__205
       (.I0(derivative1__287[10]),
        .I1(derivative1_i_5__12_n_0),
        .I2(derivative1__189_n_5),
        .O(derivative1_i_1__205_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__206
       (.I0(derivative1__287[10]),
        .I1(derivative1_i_5__11_n_0),
        .I2(derivative1__190_n_5),
        .O(derivative1_i_1__206_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__207
       (.I0(derivative1__287[10]),
        .I1(derivative1_i_5__10_n_0),
        .I2(derivative1__191_n_5),
        .O(derivative1_i_1__207_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__208
       (.I0(derivative1__287[10]),
        .I1(derivative1_i_5__9_n_0),
        .I2(derivative1__192_n_5),
        .O(derivative1_i_1__208_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__209
       (.I0(derivative1__287[10]),
        .I1(derivative1_i_5__8_n_0),
        .I2(derivative1__193_n_5),
        .O(derivative1_i_1__209_n_0));
  LUT3 #(
    .INIT(8'hB8)) 
    derivative1_i_1__21
       (.I0(derivative1_i_5__2_n_4),
        .I1(derivative4[31]),
        .I2(derivative4[16]),
        .O(derivative20_in[16]));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__210
       (.I0(derivative1__287[10]),
        .I1(derivative1_i_5__7_n_0),
        .I2(derivative1__194_n_5),
        .O(derivative1_i_1__210_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__211
       (.I0(derivative1__287[10]),
        .I1(derivative1__15_3),
        .I2(derivative1__195_n_5),
        .O(derivative1_i_1__211_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    derivative1_i_1__212
       (.I0(derivative1__287[10]),
        .I1(derivative1__196_n_7),
        .O(derivative1_i_1__212_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__213
       (.I0(derivative1__287[9]),
        .I1(derivative1_i_5__12_n_0),
        .I2(derivative1__198_n_5),
        .O(derivative1_i_1__213_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__214
       (.I0(derivative1__287[9]),
        .I1(derivative1_i_5__11_n_0),
        .I2(derivative1__199_n_5),
        .O(derivative1_i_1__214_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__215
       (.I0(derivative1__287[9]),
        .I1(derivative1_i_5__10_n_0),
        .I2(derivative1__200_n_5),
        .O(derivative1_i_1__215_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__216
       (.I0(derivative1__287[9]),
        .I1(derivative1_i_5__9_n_0),
        .I2(derivative1__201_n_5),
        .O(derivative1_i_1__216_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__217
       (.I0(derivative1__287[9]),
        .I1(derivative1_i_5__8_n_0),
        .I2(derivative1__202_n_5),
        .O(derivative1_i_1__217_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__218
       (.I0(derivative1__287[9]),
        .I1(derivative1_i_5__7_n_0),
        .I2(derivative1__203_n_5),
        .O(derivative1_i_1__218_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__219
       (.I0(derivative1__287[9]),
        .I1(derivative1__15_3),
        .I2(derivative1__204_n_5),
        .O(derivative1_i_1__219_n_0));
  LUT3 #(
    .INIT(8'hB8)) 
    derivative1_i_1__22
       (.I0(derivative1_i_5__2_n_5),
        .I1(derivative4[31]),
        .I2(derivative4[15]),
        .O(derivative20_in[15]));
  LUT2 #(
    .INIT(4'h6)) 
    derivative1_i_1__220
       (.I0(derivative1__287[9]),
        .I1(derivative1__205_n_7),
        .O(derivative1_i_1__220_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__221
       (.I0(derivative1__287[8]),
        .I1(derivative1_i_5__12_n_0),
        .I2(derivative1__207_n_5),
        .O(derivative1_i_1__221_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__222
       (.I0(derivative1__287[8]),
        .I1(derivative1_i_5__11_n_0),
        .I2(derivative1__208_n_5),
        .O(derivative1_i_1__222_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__223
       (.I0(derivative1__287[8]),
        .I1(derivative1_i_5__10_n_0),
        .I2(derivative1__209_n_5),
        .O(derivative1_i_1__223_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__224
       (.I0(derivative1__287[8]),
        .I1(derivative1_i_5__9_n_0),
        .I2(derivative1__210_n_5),
        .O(derivative1_i_1__224_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__225
       (.I0(derivative1__287[8]),
        .I1(derivative1_i_5__8_n_0),
        .I2(derivative1__211_n_5),
        .O(derivative1_i_1__225_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__226
       (.I0(derivative1__287[8]),
        .I1(derivative1_i_5__7_n_0),
        .I2(derivative1__212_n_5),
        .O(derivative1_i_1__226_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__227
       (.I0(derivative1__287[8]),
        .I1(derivative1__15_3),
        .I2(derivative1__213_n_5),
        .O(derivative1_i_1__227_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    derivative1_i_1__228
       (.I0(derivative1__287[8]),
        .I1(derivative1__214_n_7),
        .O(derivative1_i_1__228_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__229
       (.I0(derivative1__287[7]),
        .I1(derivative1_i_5__12_n_0),
        .I2(derivative1__216_n_5),
        .O(derivative1_i_1__229_n_0));
  LUT3 #(
    .INIT(8'hB8)) 
    derivative1_i_1__23
       (.I0(derivative1_i_5__2_n_6),
        .I1(derivative4[31]),
        .I2(derivative4[14]),
        .O(derivative20_in[14]));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__230
       (.I0(derivative1__287[7]),
        .I1(derivative1_i_5__11_n_0),
        .I2(derivative1__217_n_5),
        .O(derivative1_i_1__230_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__231
       (.I0(derivative1__287[7]),
        .I1(derivative1_i_5__10_n_0),
        .I2(derivative1__218_n_5),
        .O(derivative1_i_1__231_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__232
       (.I0(derivative1__287[7]),
        .I1(derivative1_i_5__9_n_0),
        .I2(derivative1__219_n_5),
        .O(derivative1_i_1__232_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__233
       (.I0(derivative1__287[7]),
        .I1(derivative1_i_5__8_n_0),
        .I2(derivative1__220_n_5),
        .O(derivative1_i_1__233_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__234
       (.I0(derivative1__287[7]),
        .I1(derivative1_i_5__7_n_0),
        .I2(derivative1__221_n_5),
        .O(derivative1_i_1__234_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__235
       (.I0(derivative1__287[7]),
        .I1(derivative1__15_3),
        .I2(derivative1__222_n_5),
        .O(derivative1_i_1__235_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    derivative1_i_1__236
       (.I0(derivative1__287[7]),
        .I1(derivative1__223_n_7),
        .O(derivative1_i_1__236_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__237
       (.I0(derivative1__287[6]),
        .I1(derivative1_i_5__12_n_0),
        .I2(derivative1__225_n_5),
        .O(derivative1_i_1__237_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__238
       (.I0(derivative1__287[6]),
        .I1(derivative1_i_5__11_n_0),
        .I2(derivative1__226_n_5),
        .O(derivative1_i_1__238_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__239
       (.I0(derivative1__287[6]),
        .I1(derivative1_i_5__10_n_0),
        .I2(derivative1__227_n_5),
        .O(derivative1_i_1__239_n_0));
  LUT3 #(
    .INIT(8'hB8)) 
    derivative1_i_1__24
       (.I0(derivative1_i_5__2_n_7),
        .I1(derivative4[31]),
        .I2(derivative4[13]),
        .O(derivative20_in[13]));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__240
       (.I0(derivative1__287[6]),
        .I1(derivative1_i_5__9_n_0),
        .I2(derivative1__228_n_5),
        .O(derivative1_i_1__240_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__241
       (.I0(derivative1__287[6]),
        .I1(derivative1_i_5__8_n_0),
        .I2(derivative1__229_n_5),
        .O(derivative1_i_1__241_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__242
       (.I0(derivative1__287[6]),
        .I1(derivative1_i_5__7_n_0),
        .I2(derivative1__230_n_5),
        .O(derivative1_i_1__242_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__243
       (.I0(derivative1__287[6]),
        .I1(derivative1__15_3),
        .I2(derivative1__231_n_5),
        .O(derivative1_i_1__243_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    derivative1_i_1__244
       (.I0(derivative1__287[6]),
        .I1(derivative1__232_n_7),
        .O(derivative1_i_1__244_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__245
       (.I0(derivative1__287[5]),
        .I1(derivative1_i_5__12_n_0),
        .I2(derivative1__234_n_5),
        .O(derivative1_i_1__245_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__246
       (.I0(derivative1__287[5]),
        .I1(derivative1_i_5__11_n_0),
        .I2(derivative1__235_n_5),
        .O(derivative1_i_1__246_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__247
       (.I0(derivative1__287[5]),
        .I1(derivative1_i_5__10_n_0),
        .I2(derivative1__236_n_5),
        .O(derivative1_i_1__247_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__248
       (.I0(derivative1__287[5]),
        .I1(derivative1_i_5__9_n_0),
        .I2(derivative1__237_n_5),
        .O(derivative1_i_1__248_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__249
       (.I0(derivative1__287[5]),
        .I1(derivative1_i_5__8_n_0),
        .I2(derivative1__238_n_5),
        .O(derivative1_i_1__249_n_0));
  LUT3 #(
    .INIT(8'hB8)) 
    derivative1_i_1__25
       (.I0(derivative1_i_5__1_n_4),
        .I1(derivative4[31]),
        .I2(derivative4[12]),
        .O(derivative20_in[12]));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__250
       (.I0(derivative1__287[5]),
        .I1(derivative1_i_5__7_n_0),
        .I2(derivative1__239_n_5),
        .O(derivative1_i_1__250_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__251
       (.I0(derivative1__287[5]),
        .I1(derivative1__15_3),
        .I2(derivative1__240_n_5),
        .O(derivative1_i_1__251_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    derivative1_i_1__252
       (.I0(derivative1__287[5]),
        .I1(derivative1__241_n_7),
        .O(derivative1_i_1__252_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__253
       (.I0(derivative1__287[4]),
        .I1(derivative1_i_5__12_n_0),
        .I2(derivative1__243_n_5),
        .O(derivative1_i_1__253_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__254
       (.I0(derivative1__287[4]),
        .I1(derivative1_i_5__11_n_0),
        .I2(derivative1__244_n_5),
        .O(derivative1_i_1__254_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__255
       (.I0(derivative1__287[4]),
        .I1(derivative1_i_5__10_n_0),
        .I2(derivative1__245_n_5),
        .O(derivative1_i_1__255_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__256
       (.I0(derivative1__287[4]),
        .I1(derivative1_i_5__9_n_0),
        .I2(derivative1__246_n_5),
        .O(derivative1_i_1__256_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__257
       (.I0(derivative1__287[4]),
        .I1(derivative1_i_5__8_n_0),
        .I2(derivative1__247_n_5),
        .O(derivative1_i_1__257_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__258
       (.I0(derivative1__287[4]),
        .I1(derivative1_i_5__7_n_0),
        .I2(derivative1__248_n_5),
        .O(derivative1_i_1__258_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__259
       (.I0(derivative1__287[4]),
        .I1(derivative1__15_3),
        .I2(derivative1__249_n_5),
        .O(derivative1_i_1__259_n_0));
  LUT3 #(
    .INIT(8'hB8)) 
    derivative1_i_1__26
       (.I0(derivative1_i_5__1_n_5),
        .I1(derivative4[31]),
        .I2(derivative4[11]),
        .O(derivative20_in[11]));
  LUT2 #(
    .INIT(4'h6)) 
    derivative1_i_1__260
       (.I0(derivative1__287[4]),
        .I1(derivative1__250_n_7),
        .O(derivative1_i_1__260_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__261
       (.I0(derivative1__287[3]),
        .I1(derivative1_i_5__12_n_0),
        .I2(derivative1__252_n_5),
        .O(derivative1_i_1__261_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__262
       (.I0(derivative1__287[3]),
        .I1(derivative1_i_5__11_n_0),
        .I2(derivative1__253_n_5),
        .O(derivative1_i_1__262_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__263
       (.I0(derivative1__287[3]),
        .I1(derivative1_i_5__10_n_0),
        .I2(derivative1__254_n_5),
        .O(derivative1_i_1__263_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__264
       (.I0(derivative1__287[3]),
        .I1(derivative1_i_5__9_n_0),
        .I2(derivative1__255_n_5),
        .O(derivative1_i_1__264_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__265
       (.I0(derivative1__287[3]),
        .I1(derivative1_i_5__8_n_0),
        .I2(derivative1__256_n_5),
        .O(derivative1_i_1__265_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__266
       (.I0(derivative1__287[3]),
        .I1(derivative1_i_5__7_n_0),
        .I2(derivative1__257_n_5),
        .O(derivative1_i_1__266_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__267
       (.I0(derivative1__287[3]),
        .I1(derivative1__15_3),
        .I2(derivative1__258_n_5),
        .O(derivative1_i_1__267_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    derivative1_i_1__268
       (.I0(derivative1__287[3]),
        .I1(derivative1__259_n_7),
        .O(derivative1_i_1__268_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__269
       (.I0(derivative1__287[2]),
        .I1(derivative1_i_5__12_n_0),
        .I2(derivative1__261_n_5),
        .O(derivative1_i_1__269_n_0));
  LUT3 #(
    .INIT(8'hB8)) 
    derivative1_i_1__27
       (.I0(derivative1_i_5__1_n_6),
        .I1(derivative4[31]),
        .I2(derivative4[10]),
        .O(derivative20_in[10]));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__270
       (.I0(derivative1__287[2]),
        .I1(derivative1_i_5__11_n_0),
        .I2(derivative1__262_n_5),
        .O(derivative1_i_1__270_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__271
       (.I0(derivative1__287[2]),
        .I1(derivative1_i_5__10_n_0),
        .I2(derivative1__263_n_5),
        .O(derivative1_i_1__271_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__272
       (.I0(derivative1__287[2]),
        .I1(derivative1_i_5__9_n_0),
        .I2(derivative1__264_n_5),
        .O(derivative1_i_1__272_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__273
       (.I0(derivative1__287[2]),
        .I1(derivative1_i_5__8_n_0),
        .I2(derivative1__265_n_5),
        .O(derivative1_i_1__273_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__274
       (.I0(derivative1__287[2]),
        .I1(derivative1_i_5__7_n_0),
        .I2(derivative1__266_n_5),
        .O(derivative1_i_1__274_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__275
       (.I0(derivative1__287[2]),
        .I1(derivative1__15_3),
        .I2(derivative1__267_n_5),
        .O(derivative1_i_1__275_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    derivative1_i_1__276
       (.I0(derivative1__287[2]),
        .I1(derivative1__268_n_7),
        .O(derivative1_i_1__276_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__277
       (.I0(derivative1__287[1]),
        .I1(derivative1_i_8__5_n_0),
        .I2(derivative1__269_n_4),
        .O(derivative1_i_1__277_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__278
       (.I0(derivative1__287[1]),
        .I1(derivative1_i_8__4_n_0),
        .I2(derivative1__270_n_4),
        .O(derivative1_i_1__278_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__279
       (.I0(derivative1__287[1]),
        .I1(derivative1_i_8__3_n_0),
        .I2(derivative1__271_n_4),
        .O(derivative1_i_1__279_n_0));
  LUT3 #(
    .INIT(8'hB8)) 
    derivative1_i_1__28
       (.I0(derivative1_i_5__1_n_7),
        .I1(derivative4[31]),
        .I2(derivative4[9]),
        .O(derivative20_in[9]));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__280
       (.I0(derivative1__287[1]),
        .I1(derivative1_i_8__2_n_0),
        .I2(derivative1__272_n_4),
        .O(derivative1_i_1__280_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__281
       (.I0(derivative1__287[1]),
        .I1(derivative1_i_8__1_n_0),
        .I2(derivative1__273_n_4),
        .O(derivative1_i_1__281_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__282
       (.I0(derivative1__287[1]),
        .I1(derivative1_i_8__0_n_0),
        .I2(derivative1__274_n_4),
        .O(derivative1_i_1__282_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__283
       (.I0(derivative1__287[1]),
        .I1(derivative1_i_8_n_0),
        .I2(derivative1__275_n_4),
        .O(derivative1_i_1__283_n_0));
  LUT6 #(
    .INIT(64'h99955595666AAA6A)) 
    derivative1_i_1__284
       (.I0(derivative1__287[1]),
        .I1(derivative1__16_0),
        .I2(integral1__1_i_22_0[2]),
        .I3(CO),
        .I4(\timestamp_new_0[30] [3]),
        .I5(derivative1__276_n_4),
        .O(derivative1_i_1__284_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    derivative1_i_1__285
       (.I0(derivative1__287[1]),
        .I1(derivative1__277_n_7),
        .O(derivative1_i_1__285_n_0));
  LUT3 #(
    .INIT(8'hB8)) 
    derivative1_i_1__29
       (.I0(derivative1_i_5__0_n_4),
        .I1(derivative4[31]),
        .I2(derivative4[8]),
        .O(derivative20_in[8]));
  LUT6 #(
    .INIT(64'h04BF04BF048C37BF)) 
    derivative1_i_1__3
       (.I0(\timestamp_new_0[30] [3]),
        .I1(CO),
        .I2(dt00_in[19]),
        .I3(derivative1_i_9__3_n_5),
        .I4(integral1__1_i_34_0[2]),
        .I5(integral1__1_i_22_0[2]),
        .O(derivative1_i_1__3_n_0));
  LUT3 #(
    .INIT(8'hB8)) 
    derivative1_i_1__30
       (.I0(derivative1_i_5__0_n_5),
        .I1(derivative4[31]),
        .I2(derivative4[7]),
        .O(derivative20_in[7]));
  LUT3 #(
    .INIT(8'hB8)) 
    derivative1_i_1__31
       (.I0(derivative1_i_5__0_n_6),
        .I1(derivative4[31]),
        .I2(derivative4[6]),
        .O(derivative20_in[6]));
  LUT3 #(
    .INIT(8'hB8)) 
    derivative1_i_1__32
       (.I0(derivative1_i_5__0_n_7),
        .I1(derivative4[31]),
        .I2(derivative4[5]),
        .O(derivative20_in[5]));
  LUT3 #(
    .INIT(8'hB8)) 
    derivative1_i_1__33
       (.I0(derivative1_i_5_n_4),
        .I1(derivative4[31]),
        .I2(derivative4[4]),
        .O(derivative20_in[4]));
  LUT3 #(
    .INIT(8'hB8)) 
    derivative1_i_1__34
       (.I0(derivative1_i_5_n_5),
        .I1(derivative4[31]),
        .I2(derivative4[3]),
        .O(derivative20_in[3]));
  LUT3 #(
    .INIT(8'hB8)) 
    derivative1_i_1__35
       (.I0(derivative1_i_5_n_6),
        .I1(derivative4[31]),
        .I2(derivative4[2]),
        .O(derivative20_in[2]));
  LUT3 #(
    .INIT(8'hB8)) 
    derivative1_i_1__36
       (.I0(derivative1_i_5_n_7),
        .I1(derivative4[31]),
        .I2(derivative4[1]),
        .O(derivative20_in[1]));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__37
       (.I0(derivative1__287[31]),
        .I1(derivative1_i_5__12_n_0),
        .I2(derivative1__0_n_6),
        .O(derivative1_i_1__37_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__38
       (.I0(derivative1__287[31]),
        .I1(derivative1_i_5__11_n_0),
        .I2(derivative1__1_n_6),
        .O(derivative1_i_1__38_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__39
       (.I0(derivative1__287[31]),
        .I1(derivative1_i_5__10_n_0),
        .I2(derivative1__2_n_6),
        .O(derivative1_i_1__39_n_0));
  LUT6 #(
    .INIT(64'h04BF04BF048C37BF)) 
    derivative1_i_1__4
       (.I0(\timestamp_new_0[30] [3]),
        .I1(CO),
        .I2(dt00_in[23]),
        .I3(derivative1_i_9__4_n_5),
        .I4(integral1__1_i_30_0[2]),
        .I5(integral1__1_i_22_0[2]),
        .O(derivative1_i_1__4_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__40
       (.I0(derivative1__287[31]),
        .I1(derivative1_i_5__9_n_0),
        .I2(derivative1__3_n_6),
        .O(derivative1_i_1__40_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__41
       (.I0(derivative1__287[31]),
        .I1(derivative1_i_5__8_n_0),
        .I2(derivative1__4_n_6),
        .O(derivative1_i_1__41_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__42
       (.I0(derivative1__287[31]),
        .I1(derivative1_i_5__7_n_0),
        .I2(derivative1__5_n_6),
        .O(derivative1_i_1__42_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__43
       (.I0(derivative1__287[31]),
        .I1(derivative1__15_3),
        .I2(derivative1__6_n_6),
        .O(derivative1_i_1__43_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    derivative1_i_1__44
       (.I0(derivative1__287[31]),
        .I1(derivative1__6_n_4),
        .O(derivative1_i_1__44_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__45
       (.I0(derivative1__287[30]),
        .I1(derivative1_i_5__12_n_0),
        .I2(derivative1__9_n_5),
        .O(derivative1_i_1__45_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__46
       (.I0(derivative1__287[30]),
        .I1(derivative1_i_5__11_n_0),
        .I2(derivative1__10_n_5),
        .O(derivative1_i_1__46_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__47
       (.I0(derivative1__287[30]),
        .I1(derivative1_i_5__10_n_0),
        .I2(derivative1__11_n_5),
        .O(derivative1_i_1__47_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__48
       (.I0(derivative1__287[30]),
        .I1(derivative1_i_5__9_n_0),
        .I2(derivative1__12_n_5),
        .O(derivative1_i_1__48_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__49
       (.I0(derivative1__287[30]),
        .I1(derivative1_i_5__8_n_0),
        .I2(derivative1__13_n_5),
        .O(derivative1_i_1__49_n_0));
  LUT6 #(
    .INIT(64'h04BF04BF048C37BF)) 
    derivative1_i_1__5
       (.I0(\timestamp_new_0[30] [3]),
        .I1(CO),
        .I2(dt00_in[27]),
        .I3(derivative1_i_9__5_n_5),
        .I4(dt0[2]),
        .I5(integral1__1_i_22_0[2]),
        .O(derivative1_i_1__5_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__50
       (.I0(derivative1__287[30]),
        .I1(derivative1_i_5__7_n_0),
        .I2(derivative1__14_n_5),
        .O(derivative1_i_1__50_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__51
       (.I0(derivative1__287[30]),
        .I1(derivative1__15_3),
        .I2(derivative1__15_n_5),
        .O(derivative1_i_1__51_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    derivative1_i_1__52
       (.I0(derivative1__287[30]),
        .I1(derivative1__16_n_7),
        .O(derivative1_i_1__52_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__53
       (.I0(derivative1__287[29]),
        .I1(derivative1_i_5__12_n_0),
        .I2(derivative1__18_n_5),
        .O(derivative1_i_1__53_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__54
       (.I0(derivative1__287[29]),
        .I1(derivative1_i_5__11_n_0),
        .I2(derivative1__19_n_5),
        .O(derivative1_i_1__54_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__55
       (.I0(derivative1__287[29]),
        .I1(derivative1_i_5__10_n_0),
        .I2(derivative1__20_n_5),
        .O(derivative1_i_1__55_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__56
       (.I0(derivative1__287[29]),
        .I1(derivative1_i_5__9_n_0),
        .I2(derivative1__21_n_5),
        .O(derivative1_i_1__56_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__57
       (.I0(derivative1__287[29]),
        .I1(derivative1_i_5__8_n_0),
        .I2(derivative1__22_n_5),
        .O(derivative1_i_1__57_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__58
       (.I0(derivative1__287[29]),
        .I1(derivative1_i_5__7_n_0),
        .I2(derivative1__23_n_5),
        .O(derivative1_i_1__58_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__59
       (.I0(derivative1__287[29]),
        .I1(derivative1__15_3),
        .I2(derivative1__24_n_5),
        .O(derivative1_i_1__59_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    derivative1_i_1__60
       (.I0(derivative1__287[29]),
        .I1(derivative1__25_n_7),
        .O(derivative1_i_1__60_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__61
       (.I0(derivative1__287[28]),
        .I1(derivative1_i_5__12_n_0),
        .I2(derivative1__27_n_5),
        .O(derivative1_i_1__61_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__62
       (.I0(derivative1__287[28]),
        .I1(derivative1_i_5__11_n_0),
        .I2(derivative1__28_n_5),
        .O(derivative1_i_1__62_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__63
       (.I0(derivative1__287[28]),
        .I1(derivative1_i_5__10_n_0),
        .I2(derivative1__29_n_5),
        .O(derivative1_i_1__63_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__64
       (.I0(derivative1__287[28]),
        .I1(derivative1_i_5__9_n_0),
        .I2(derivative1__30_n_5),
        .O(derivative1_i_1__64_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__65
       (.I0(derivative1__287[28]),
        .I1(derivative1_i_5__8_n_0),
        .I2(derivative1__31_n_5),
        .O(derivative1_i_1__65_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__66
       (.I0(derivative1__287[28]),
        .I1(derivative1_i_5__7_n_0),
        .I2(derivative1__32_n_5),
        .O(derivative1_i_1__66_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__67
       (.I0(derivative1__287[28]),
        .I1(derivative1__15_3),
        .I2(derivative1__33_n_5),
        .O(derivative1_i_1__67_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    derivative1_i_1__68
       (.I0(derivative1__287[28]),
        .I1(derivative1__34_n_7),
        .O(derivative1_i_1__68_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__69
       (.I0(derivative1__287[27]),
        .I1(derivative1_i_5__12_n_0),
        .I2(derivative1__36_n_5),
        .O(derivative1_i_1__69_n_0));
  LUT3 #(
    .INIT(8'hB8)) 
    derivative1_i_1__7
       (.I0(derivative1_i_10_n_6),
        .I1(derivative4[31]),
        .I2(derivative4[30]),
        .O(derivative20_in[30]));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__70
       (.I0(derivative1__287[27]),
        .I1(derivative1_i_5__11_n_0),
        .I2(derivative1__37_n_5),
        .O(derivative1_i_1__70_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__71
       (.I0(derivative1__287[27]),
        .I1(derivative1_i_5__10_n_0),
        .I2(derivative1__38_n_5),
        .O(derivative1_i_1__71_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__72
       (.I0(derivative1__287[27]),
        .I1(derivative1_i_5__9_n_0),
        .I2(derivative1__39_n_5),
        .O(derivative1_i_1__72_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__73
       (.I0(derivative1__287[27]),
        .I1(derivative1_i_5__8_n_0),
        .I2(derivative1__40_n_5),
        .O(derivative1_i_1__73_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__74
       (.I0(derivative1__287[27]),
        .I1(derivative1_i_5__7_n_0),
        .I2(derivative1__41_n_5),
        .O(derivative1_i_1__74_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__75
       (.I0(derivative1__287[27]),
        .I1(derivative1__15_3),
        .I2(derivative1__42_n_5),
        .O(derivative1_i_1__75_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    derivative1_i_1__76
       (.I0(derivative1__287[27]),
        .I1(derivative1__43_n_7),
        .O(derivative1_i_1__76_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__77
       (.I0(derivative1__287[26]),
        .I1(derivative1_i_5__12_n_0),
        .I2(derivative1__45_n_5),
        .O(derivative1_i_1__77_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__78
       (.I0(derivative1__287[26]),
        .I1(derivative1_i_5__11_n_0),
        .I2(derivative1__46_n_5),
        .O(derivative1_i_1__78_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__79
       (.I0(derivative1__287[26]),
        .I1(derivative1_i_5__10_n_0),
        .I2(derivative1__47_n_5),
        .O(derivative1_i_1__79_n_0));
  LUT3 #(
    .INIT(8'hB8)) 
    derivative1_i_1__8
       (.I0(derivative1_i_10_n_7),
        .I1(derivative4[31]),
        .I2(derivative4[29]),
        .O(derivative20_in[29]));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__80
       (.I0(derivative1__287[26]),
        .I1(derivative1_i_5__9_n_0),
        .I2(derivative1__48_n_5),
        .O(derivative1_i_1__80_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__81
       (.I0(derivative1__287[26]),
        .I1(derivative1_i_5__8_n_0),
        .I2(derivative1__49_n_5),
        .O(derivative1_i_1__81_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__82
       (.I0(derivative1__287[26]),
        .I1(derivative1_i_5__7_n_0),
        .I2(derivative1__50_n_5),
        .O(derivative1_i_1__82_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__83
       (.I0(derivative1__287[26]),
        .I1(derivative1__15_3),
        .I2(derivative1__51_n_5),
        .O(derivative1_i_1__83_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    derivative1_i_1__84
       (.I0(derivative1__287[26]),
        .I1(derivative1__52_n_7),
        .O(derivative1_i_1__84_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__85
       (.I0(derivative1__287[25]),
        .I1(derivative1_i_5__12_n_0),
        .I2(derivative1__54_n_5),
        .O(derivative1_i_1__85_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__86
       (.I0(derivative1__287[25]),
        .I1(derivative1_i_5__11_n_0),
        .I2(derivative1__55_n_5),
        .O(derivative1_i_1__86_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__87
       (.I0(derivative1__287[25]),
        .I1(derivative1_i_5__10_n_0),
        .I2(derivative1__56_n_5),
        .O(derivative1_i_1__87_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__88
       (.I0(derivative1__287[25]),
        .I1(derivative1_i_5__9_n_0),
        .I2(derivative1__57_n_5),
        .O(derivative1_i_1__88_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__89
       (.I0(derivative1__287[25]),
        .I1(derivative1_i_5__8_n_0),
        .I2(derivative1__58_n_5),
        .O(derivative1_i_1__89_n_0));
  LUT3 #(
    .INIT(8'hB8)) 
    derivative1_i_1__9
       (.I0(derivative1_i_5__5_n_4),
        .I1(derivative4[31]),
        .I2(derivative4[28]),
        .O(derivative20_in[28]));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__90
       (.I0(derivative1__287[25]),
        .I1(derivative1_i_5__7_n_0),
        .I2(derivative1__59_n_5),
        .O(derivative1_i_1__90_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__91
       (.I0(derivative1__287[25]),
        .I1(derivative1__15_3),
        .I2(derivative1__60_n_5),
        .O(derivative1_i_1__91_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    derivative1_i_1__92
       (.I0(derivative1__287[25]),
        .I1(derivative1__61_n_7),
        .O(derivative1_i_1__92_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__93
       (.I0(derivative1__287[24]),
        .I1(derivative1_i_5__12_n_0),
        .I2(derivative1__63_n_5),
        .O(derivative1_i_1__93_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__94
       (.I0(derivative1__287[24]),
        .I1(derivative1_i_5__11_n_0),
        .I2(derivative1__64_n_5),
        .O(derivative1_i_1__94_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__95
       (.I0(derivative1__287[24]),
        .I1(derivative1_i_5__10_n_0),
        .I2(derivative1__65_n_5),
        .O(derivative1_i_1__95_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__96
       (.I0(derivative1__287[24]),
        .I1(derivative1_i_5__9_n_0),
        .I2(derivative1__66_n_5),
        .O(derivative1_i_1__96_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__97
       (.I0(derivative1__287[24]),
        .I1(derivative1_i_5__8_n_0),
        .I2(derivative1__67_n_5),
        .O(derivative1_i_1__97_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__98
       (.I0(derivative1__287[24]),
        .I1(derivative1_i_5__7_n_0),
        .I2(derivative1__68_n_5),
        .O(derivative1_i_1__98_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_1__99
       (.I0(derivative1__287[24]),
        .I1(derivative1__15_3),
        .I2(derivative1__69_n_5),
        .O(derivative1_i_1__99_n_0));
  LUT6 #(
    .INIT(64'h04BF04BF048C37BF)) 
    derivative1_i_2
       (.I0(\timestamp_new_0[30] [3]),
        .I1(CO),
        .I2(dt00_in[2]),
        .I3(derivative1_i_9_n_6),
        .I4(integral1_i_38_0[1]),
        .I5(integral1__1_i_22_0[2]),
        .O(derivative1_i_2_n_0));
  LUT6 #(
    .INIT(64'h04BF04BF048C37BF)) 
    derivative1_i_2__0
       (.I0(\timestamp_new_0[30] [3]),
        .I1(CO),
        .I2(dt00_in[6]),
        .I3(derivative1_i_9__0_n_6),
        .I4(integral1_i_33_0[1]),
        .I5(integral1__1_i_22_0[2]),
        .O(derivative1_i_2__0_n_0));
  LUT6 #(
    .INIT(64'h04BF04BF048C37BF)) 
    derivative1_i_2__1
       (.I0(\timestamp_new_0[30] [3]),
        .I1(CO),
        .I2(dt00_in[10]),
        .I3(derivative1_i_9__1_n_6),
        .I4(integral1_i_29_0[1]),
        .I5(integral1__1_i_22_0[2]),
        .O(derivative1_i_2__1_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__10
       (.I0(derivative1__287[31]),
        .I1(derivative1_i_6__3_n_0),
        .I2(derivative1__2_n_7),
        .O(derivative1_i_2__10_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__100
       (.I0(derivative1__287[21]),
        .I1(derivative1_i_6__3_n_0),
        .I2(derivative1__92_n_6),
        .O(derivative1_i_2__100_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__101
       (.I0(derivative1__287[21]),
        .I1(derivative1_i_6__2_n_0),
        .I2(derivative1__93_n_6),
        .O(derivative1_i_2__101_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__102
       (.I0(derivative1__287[21]),
        .I1(derivative1_i_6__1_n_0),
        .I2(derivative1__94_n_6),
        .O(derivative1_i_2__102_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__103
       (.I0(derivative1__287[21]),
        .I1(derivative1_i_6__0_n_0),
        .I2(derivative1__95_n_6),
        .O(derivative1_i_2__103_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__104
       (.I0(derivative1__287[21]),
        .I1(derivative1__15_2),
        .I2(derivative1__96_n_6),
        .O(derivative1_i_2__104_n_0));
  LUT6 #(
    .INIT(64'h99955595666AAA6A)) 
    derivative1_i_2__105
       (.I0(derivative1__287[21]),
        .I1(derivative1__16_0),
        .I2(integral1__1_i_22_0[2]),
        .I3(CO),
        .I4(\timestamp_new_0[30] [3]),
        .I5(derivative1__96_n_4),
        .O(derivative1_i_2__105_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__106
       (.I0(derivative1__287[20]),
        .I1(derivative1_i_5__13_n_0),
        .I2(derivative1__98_n_5),
        .O(derivative1_i_2__106_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__107
       (.I0(derivative1__287[20]),
        .I1(derivative1_i_6__5_n_0),
        .I2(derivative1__99_n_6),
        .O(derivative1_i_2__107_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__108
       (.I0(derivative1__287[20]),
        .I1(derivative1_i_6__4_n_0),
        .I2(derivative1__100_n_6),
        .O(derivative1_i_2__108_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__109
       (.I0(derivative1__287[20]),
        .I1(derivative1_i_6__3_n_0),
        .I2(derivative1__101_n_6),
        .O(derivative1_i_2__109_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__11
       (.I0(derivative1__287[31]),
        .I1(derivative1_i_6__2_n_0),
        .I2(derivative1__3_n_7),
        .O(derivative1_i_2__11_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__110
       (.I0(derivative1__287[20]),
        .I1(derivative1_i_6__2_n_0),
        .I2(derivative1__102_n_6),
        .O(derivative1_i_2__110_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__111
       (.I0(derivative1__287[20]),
        .I1(derivative1_i_6__1_n_0),
        .I2(derivative1__103_n_6),
        .O(derivative1_i_2__111_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__112
       (.I0(derivative1__287[20]),
        .I1(derivative1_i_6__0_n_0),
        .I2(derivative1__104_n_6),
        .O(derivative1_i_2__112_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__113
       (.I0(derivative1__287[20]),
        .I1(derivative1__15_2),
        .I2(derivative1__105_n_6),
        .O(derivative1_i_2__113_n_0));
  LUT6 #(
    .INIT(64'h99955595666AAA6A)) 
    derivative1_i_2__114
       (.I0(derivative1__287[20]),
        .I1(derivative1__16_0),
        .I2(integral1__1_i_22_0[2]),
        .I3(CO),
        .I4(\timestamp_new_0[30] [3]),
        .I5(derivative1__105_n_4),
        .O(derivative1_i_2__114_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__115
       (.I0(derivative1__287[19]),
        .I1(derivative1_i_5__13_n_0),
        .I2(derivative1__107_n_5),
        .O(derivative1_i_2__115_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__116
       (.I0(derivative1__287[19]),
        .I1(derivative1_i_6__5_n_0),
        .I2(derivative1__108_n_6),
        .O(derivative1_i_2__116_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__117
       (.I0(derivative1__287[19]),
        .I1(derivative1_i_6__4_n_0),
        .I2(derivative1__109_n_6),
        .O(derivative1_i_2__117_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__118
       (.I0(derivative1__287[19]),
        .I1(derivative1_i_6__3_n_0),
        .I2(derivative1__110_n_6),
        .O(derivative1_i_2__118_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__119
       (.I0(derivative1__287[19]),
        .I1(derivative1_i_6__2_n_0),
        .I2(derivative1__111_n_6),
        .O(derivative1_i_2__119_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__12
       (.I0(derivative1__287[31]),
        .I1(derivative1_i_6__1_n_0),
        .I2(derivative1__4_n_7),
        .O(derivative1_i_2__12_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__120
       (.I0(derivative1__287[19]),
        .I1(derivative1_i_6__1_n_0),
        .I2(derivative1__112_n_6),
        .O(derivative1_i_2__120_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__121
       (.I0(derivative1__287[19]),
        .I1(derivative1_i_6__0_n_0),
        .I2(derivative1__113_n_6),
        .O(derivative1_i_2__121_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__122
       (.I0(derivative1__287[19]),
        .I1(derivative1__15_2),
        .I2(derivative1__114_n_6),
        .O(derivative1_i_2__122_n_0));
  LUT6 #(
    .INIT(64'h99955595666AAA6A)) 
    derivative1_i_2__123
       (.I0(derivative1__287[19]),
        .I1(derivative1__16_0),
        .I2(integral1__1_i_22_0[2]),
        .I3(CO),
        .I4(\timestamp_new_0[30] [3]),
        .I5(derivative1__114_n_4),
        .O(derivative1_i_2__123_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__124
       (.I0(derivative1__287[18]),
        .I1(derivative1_i_5__13_n_0),
        .I2(derivative1__116_n_5),
        .O(derivative1_i_2__124_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__125
       (.I0(derivative1__287[18]),
        .I1(derivative1_i_6__5_n_0),
        .I2(derivative1__117_n_6),
        .O(derivative1_i_2__125_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__126
       (.I0(derivative1__287[18]),
        .I1(derivative1_i_6__4_n_0),
        .I2(derivative1__118_n_6),
        .O(derivative1_i_2__126_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__127
       (.I0(derivative1__287[18]),
        .I1(derivative1_i_6__3_n_0),
        .I2(derivative1__119_n_6),
        .O(derivative1_i_2__127_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__128
       (.I0(derivative1__287[18]),
        .I1(derivative1_i_6__2_n_0),
        .I2(derivative1__120_n_6),
        .O(derivative1_i_2__128_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__129
       (.I0(derivative1__287[18]),
        .I1(derivative1_i_6__1_n_0),
        .I2(derivative1__121_n_6),
        .O(derivative1_i_2__129_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__13
       (.I0(derivative1__287[31]),
        .I1(derivative1_i_6__0_n_0),
        .I2(derivative1__5_n_7),
        .O(derivative1_i_2__13_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__130
       (.I0(derivative1__287[18]),
        .I1(derivative1_i_6__0_n_0),
        .I2(derivative1__122_n_6),
        .O(derivative1_i_2__130_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__131
       (.I0(derivative1__287[18]),
        .I1(derivative1__15_2),
        .I2(derivative1__123_n_6),
        .O(derivative1_i_2__131_n_0));
  LUT6 #(
    .INIT(64'h99955595666AAA6A)) 
    derivative1_i_2__132
       (.I0(derivative1__287[18]),
        .I1(derivative1__16_0),
        .I2(integral1__1_i_22_0[2]),
        .I3(CO),
        .I4(\timestamp_new_0[30] [3]),
        .I5(derivative1__123_n_4),
        .O(derivative1_i_2__132_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__133
       (.I0(derivative1__287[17]),
        .I1(derivative1_i_5__13_n_0),
        .I2(derivative1__125_n_5),
        .O(derivative1_i_2__133_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__134
       (.I0(derivative1__287[17]),
        .I1(derivative1_i_6__5_n_0),
        .I2(derivative1__126_n_6),
        .O(derivative1_i_2__134_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__135
       (.I0(derivative1__287[17]),
        .I1(derivative1_i_6__4_n_0),
        .I2(derivative1__127_n_6),
        .O(derivative1_i_2__135_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__136
       (.I0(derivative1__287[17]),
        .I1(derivative1_i_6__3_n_0),
        .I2(derivative1__128_n_6),
        .O(derivative1_i_2__136_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__137
       (.I0(derivative1__287[17]),
        .I1(derivative1_i_6__2_n_0),
        .I2(derivative1__129_n_6),
        .O(derivative1_i_2__137_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__138
       (.I0(derivative1__287[17]),
        .I1(derivative1_i_6__1_n_0),
        .I2(derivative1__130_n_6),
        .O(derivative1_i_2__138_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__139
       (.I0(derivative1__287[17]),
        .I1(derivative1_i_6__0_n_0),
        .I2(derivative1__131_n_6),
        .O(derivative1_i_2__139_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__14
       (.I0(derivative1__287[31]),
        .I1(derivative1__15_2),
        .I2(derivative1__6_n_7),
        .O(derivative1_i_2__14_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__140
       (.I0(derivative1__287[17]),
        .I1(derivative1__15_2),
        .I2(derivative1__132_n_6),
        .O(derivative1_i_2__140_n_0));
  LUT6 #(
    .INIT(64'h99955595666AAA6A)) 
    derivative1_i_2__141
       (.I0(derivative1__287[17]),
        .I1(derivative1__16_0),
        .I2(integral1__1_i_22_0[2]),
        .I3(CO),
        .I4(\timestamp_new_0[30] [3]),
        .I5(derivative1__132_n_4),
        .O(derivative1_i_2__141_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__142
       (.I0(derivative1__287[16]),
        .I1(derivative1_i_5__13_n_0),
        .I2(derivative1__134_n_5),
        .O(derivative1_i_2__142_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__143
       (.I0(derivative1__287[16]),
        .I1(derivative1_i_6__5_n_0),
        .I2(derivative1__135_n_6),
        .O(derivative1_i_2__143_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__144
       (.I0(derivative1__287[16]),
        .I1(derivative1_i_6__4_n_0),
        .I2(derivative1__136_n_6),
        .O(derivative1_i_2__144_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__145
       (.I0(derivative1__287[16]),
        .I1(derivative1_i_6__3_n_0),
        .I2(derivative1__137_n_6),
        .O(derivative1_i_2__145_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__146
       (.I0(derivative1__287[16]),
        .I1(derivative1_i_6__2_n_0),
        .I2(derivative1__138_n_6),
        .O(derivative1_i_2__146_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__147
       (.I0(derivative1__287[16]),
        .I1(derivative1_i_6__1_n_0),
        .I2(derivative1__139_n_6),
        .O(derivative1_i_2__147_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__148
       (.I0(derivative1__287[16]),
        .I1(derivative1_i_6__0_n_0),
        .I2(derivative1__140_n_6),
        .O(derivative1_i_2__148_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__149
       (.I0(derivative1__287[16]),
        .I1(derivative1__15_2),
        .I2(derivative1__141_n_6),
        .O(derivative1_i_2__149_n_0));
  LUT6 #(
    .INIT(64'h99955595666AAA6A)) 
    derivative1_i_2__15
       (.I0(derivative1__287[31]),
        .I1(derivative1__16_0),
        .I2(integral1__1_i_22_0[2]),
        .I3(CO),
        .I4(\timestamp_new_0[30] [3]),
        .I5(derivative1__6_n_5),
        .O(derivative1_i_2__15_n_0));
  LUT6 #(
    .INIT(64'h99955595666AAA6A)) 
    derivative1_i_2__150
       (.I0(derivative1__287[16]),
        .I1(derivative1__16_0),
        .I2(integral1__1_i_22_0[2]),
        .I3(CO),
        .I4(\timestamp_new_0[30] [3]),
        .I5(derivative1__141_n_4),
        .O(derivative1_i_2__150_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__151
       (.I0(derivative1__287[15]),
        .I1(derivative1_i_5__13_n_0),
        .I2(derivative1__143_n_5),
        .O(derivative1_i_2__151_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__152
       (.I0(derivative1__287[15]),
        .I1(derivative1_i_6__5_n_0),
        .I2(derivative1__144_n_6),
        .O(derivative1_i_2__152_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__153
       (.I0(derivative1__287[15]),
        .I1(derivative1_i_6__4_n_0),
        .I2(derivative1__145_n_6),
        .O(derivative1_i_2__153_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__154
       (.I0(derivative1__287[15]),
        .I1(derivative1_i_6__3_n_0),
        .I2(derivative1__146_n_6),
        .O(derivative1_i_2__154_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__155
       (.I0(derivative1__287[15]),
        .I1(derivative1_i_6__2_n_0),
        .I2(derivative1__147_n_6),
        .O(derivative1_i_2__155_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__156
       (.I0(derivative1__287[15]),
        .I1(derivative1_i_6__1_n_0),
        .I2(derivative1__148_n_6),
        .O(derivative1_i_2__156_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__157
       (.I0(derivative1__287[15]),
        .I1(derivative1_i_6__0_n_0),
        .I2(derivative1__149_n_6),
        .O(derivative1_i_2__157_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__158
       (.I0(derivative1__287[15]),
        .I1(derivative1__15_2),
        .I2(derivative1__150_n_6),
        .O(derivative1_i_2__158_n_0));
  LUT6 #(
    .INIT(64'h99955595666AAA6A)) 
    derivative1_i_2__159
       (.I0(derivative1__287[15]),
        .I1(derivative1__16_0),
        .I2(integral1__1_i_22_0[2]),
        .I3(CO),
        .I4(\timestamp_new_0[30] [3]),
        .I5(derivative1__150_n_4),
        .O(derivative1_i_2__159_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__16
       (.I0(derivative1__287[30]),
        .I1(derivative1_i_5__13_n_0),
        .I2(derivative1__8_n_5),
        .O(derivative1_i_2__16_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__160
       (.I0(derivative1__287[14]),
        .I1(derivative1_i_5__13_n_0),
        .I2(derivative1__152_n_5),
        .O(derivative1_i_2__160_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__161
       (.I0(derivative1__287[14]),
        .I1(derivative1_i_6__5_n_0),
        .I2(derivative1__153_n_6),
        .O(derivative1_i_2__161_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__162
       (.I0(derivative1__287[14]),
        .I1(derivative1_i_6__4_n_0),
        .I2(derivative1__154_n_6),
        .O(derivative1_i_2__162_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__163
       (.I0(derivative1__287[14]),
        .I1(derivative1_i_6__3_n_0),
        .I2(derivative1__155_n_6),
        .O(derivative1_i_2__163_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__164
       (.I0(derivative1__287[14]),
        .I1(derivative1_i_6__2_n_0),
        .I2(derivative1__156_n_6),
        .O(derivative1_i_2__164_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__165
       (.I0(derivative1__287[14]),
        .I1(derivative1_i_6__1_n_0),
        .I2(derivative1__157_n_6),
        .O(derivative1_i_2__165_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__166
       (.I0(derivative1__287[14]),
        .I1(derivative1_i_6__0_n_0),
        .I2(derivative1__158_n_6),
        .O(derivative1_i_2__166_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__167
       (.I0(derivative1__287[14]),
        .I1(derivative1__15_2),
        .I2(derivative1__159_n_6),
        .O(derivative1_i_2__167_n_0));
  LUT6 #(
    .INIT(64'h99955595666AAA6A)) 
    derivative1_i_2__168
       (.I0(derivative1__287[14]),
        .I1(derivative1__16_0),
        .I2(integral1__1_i_22_0[2]),
        .I3(CO),
        .I4(\timestamp_new_0[30] [3]),
        .I5(derivative1__159_n_4),
        .O(derivative1_i_2__168_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__169
       (.I0(derivative1__287[13]),
        .I1(derivative1_i_5__13_n_0),
        .I2(derivative1__161_n_5),
        .O(derivative1_i_2__169_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__17
       (.I0(derivative1__287[30]),
        .I1(derivative1_i_6__5_n_0),
        .I2(derivative1__9_n_6),
        .O(derivative1_i_2__17_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__170
       (.I0(derivative1__287[13]),
        .I1(derivative1_i_6__5_n_0),
        .I2(derivative1__162_n_6),
        .O(derivative1_i_2__170_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__171
       (.I0(derivative1__287[13]),
        .I1(derivative1_i_6__4_n_0),
        .I2(derivative1__163_n_6),
        .O(derivative1_i_2__171_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__172
       (.I0(derivative1__287[13]),
        .I1(derivative1_i_6__3_n_0),
        .I2(derivative1__164_n_6),
        .O(derivative1_i_2__172_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__173
       (.I0(derivative1__287[13]),
        .I1(derivative1_i_6__2_n_0),
        .I2(derivative1__165_n_6),
        .O(derivative1_i_2__173_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__174
       (.I0(derivative1__287[13]),
        .I1(derivative1_i_6__1_n_0),
        .I2(derivative1__166_n_6),
        .O(derivative1_i_2__174_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__175
       (.I0(derivative1__287[13]),
        .I1(derivative1_i_6__0_n_0),
        .I2(derivative1__167_n_6),
        .O(derivative1_i_2__175_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__176
       (.I0(derivative1__287[13]),
        .I1(derivative1__15_2),
        .I2(derivative1__168_n_6),
        .O(derivative1_i_2__176_n_0));
  LUT6 #(
    .INIT(64'h99955595666AAA6A)) 
    derivative1_i_2__177
       (.I0(derivative1__287[13]),
        .I1(derivative1__16_0),
        .I2(integral1__1_i_22_0[2]),
        .I3(CO),
        .I4(\timestamp_new_0[30] [3]),
        .I5(derivative1__168_n_4),
        .O(derivative1_i_2__177_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__178
       (.I0(derivative1__287[12]),
        .I1(derivative1_i_5__13_n_0),
        .I2(derivative1__170_n_5),
        .O(derivative1_i_2__178_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__179
       (.I0(derivative1__287[12]),
        .I1(derivative1_i_6__5_n_0),
        .I2(derivative1__171_n_6),
        .O(derivative1_i_2__179_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__18
       (.I0(derivative1__287[30]),
        .I1(derivative1_i_6__4_n_0),
        .I2(derivative1__10_n_6),
        .O(derivative1_i_2__18_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__180
       (.I0(derivative1__287[12]),
        .I1(derivative1_i_6__4_n_0),
        .I2(derivative1__172_n_6),
        .O(derivative1_i_2__180_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__181
       (.I0(derivative1__287[12]),
        .I1(derivative1_i_6__3_n_0),
        .I2(derivative1__173_n_6),
        .O(derivative1_i_2__181_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__182
       (.I0(derivative1__287[12]),
        .I1(derivative1_i_6__2_n_0),
        .I2(derivative1__174_n_6),
        .O(derivative1_i_2__182_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__183
       (.I0(derivative1__287[12]),
        .I1(derivative1_i_6__1_n_0),
        .I2(derivative1__175_n_6),
        .O(derivative1_i_2__183_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__184
       (.I0(derivative1__287[12]),
        .I1(derivative1_i_6__0_n_0),
        .I2(derivative1__176_n_6),
        .O(derivative1_i_2__184_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__185
       (.I0(derivative1__287[12]),
        .I1(derivative1__15_2),
        .I2(derivative1__177_n_6),
        .O(derivative1_i_2__185_n_0));
  LUT6 #(
    .INIT(64'h99955595666AAA6A)) 
    derivative1_i_2__186
       (.I0(derivative1__287[12]),
        .I1(derivative1__16_0),
        .I2(integral1__1_i_22_0[2]),
        .I3(CO),
        .I4(\timestamp_new_0[30] [3]),
        .I5(derivative1__177_n_4),
        .O(derivative1_i_2__186_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__187
       (.I0(derivative1__287[11]),
        .I1(derivative1_i_5__13_n_0),
        .I2(derivative1__179_n_5),
        .O(derivative1_i_2__187_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__188
       (.I0(derivative1__287[11]),
        .I1(derivative1_i_6__5_n_0),
        .I2(derivative1__180_n_6),
        .O(derivative1_i_2__188_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__189
       (.I0(derivative1__287[11]),
        .I1(derivative1_i_6__4_n_0),
        .I2(derivative1__181_n_6),
        .O(derivative1_i_2__189_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__19
       (.I0(derivative1__287[30]),
        .I1(derivative1_i_6__3_n_0),
        .I2(derivative1__11_n_6),
        .O(derivative1_i_2__19_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__190
       (.I0(derivative1__287[11]),
        .I1(derivative1_i_6__3_n_0),
        .I2(derivative1__182_n_6),
        .O(derivative1_i_2__190_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__191
       (.I0(derivative1__287[11]),
        .I1(derivative1_i_6__2_n_0),
        .I2(derivative1__183_n_6),
        .O(derivative1_i_2__191_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__192
       (.I0(derivative1__287[11]),
        .I1(derivative1_i_6__1_n_0),
        .I2(derivative1__184_n_6),
        .O(derivative1_i_2__192_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__193
       (.I0(derivative1__287[11]),
        .I1(derivative1_i_6__0_n_0),
        .I2(derivative1__185_n_6),
        .O(derivative1_i_2__193_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__194
       (.I0(derivative1__287[11]),
        .I1(derivative1__15_2),
        .I2(derivative1__186_n_6),
        .O(derivative1_i_2__194_n_0));
  LUT6 #(
    .INIT(64'h99955595666AAA6A)) 
    derivative1_i_2__195
       (.I0(derivative1__287[11]),
        .I1(derivative1__16_0),
        .I2(integral1__1_i_22_0[2]),
        .I3(CO),
        .I4(\timestamp_new_0[30] [3]),
        .I5(derivative1__186_n_4),
        .O(derivative1_i_2__195_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__196
       (.I0(derivative1__287[10]),
        .I1(derivative1_i_5__13_n_0),
        .I2(derivative1__188_n_5),
        .O(derivative1_i_2__196_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__197
       (.I0(derivative1__287[10]),
        .I1(derivative1_i_6__5_n_0),
        .I2(derivative1__189_n_6),
        .O(derivative1_i_2__197_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__198
       (.I0(derivative1__287[10]),
        .I1(derivative1_i_6__4_n_0),
        .I2(derivative1__190_n_6),
        .O(derivative1_i_2__198_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__199
       (.I0(derivative1__287[10]),
        .I1(derivative1_i_6__3_n_0),
        .I2(derivative1__191_n_6),
        .O(derivative1_i_2__199_n_0));
  LUT6 #(
    .INIT(64'h04BF04BF048C37BF)) 
    derivative1_i_2__2
       (.I0(\timestamp_new_0[30] [3]),
        .I1(CO),
        .I2(dt00_in[14]),
        .I3(derivative1_i_9__2_n_6),
        .I4(integral1_i_25_0[1]),
        .I5(integral1__1_i_22_0[2]),
        .O(derivative1_i_2__2_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__20
       (.I0(derivative1__287[30]),
        .I1(derivative1_i_6__2_n_0),
        .I2(derivative1__12_n_6),
        .O(derivative1_i_2__20_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__200
       (.I0(derivative1__287[10]),
        .I1(derivative1_i_6__2_n_0),
        .I2(derivative1__192_n_6),
        .O(derivative1_i_2__200_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__201
       (.I0(derivative1__287[10]),
        .I1(derivative1_i_6__1_n_0),
        .I2(derivative1__193_n_6),
        .O(derivative1_i_2__201_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__202
       (.I0(derivative1__287[10]),
        .I1(derivative1_i_6__0_n_0),
        .I2(derivative1__194_n_6),
        .O(derivative1_i_2__202_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__203
       (.I0(derivative1__287[10]),
        .I1(derivative1__15_2),
        .I2(derivative1__195_n_6),
        .O(derivative1_i_2__203_n_0));
  LUT6 #(
    .INIT(64'h99955595666AAA6A)) 
    derivative1_i_2__204
       (.I0(derivative1__287[10]),
        .I1(derivative1__16_0),
        .I2(integral1__1_i_22_0[2]),
        .I3(CO),
        .I4(\timestamp_new_0[30] [3]),
        .I5(derivative1__195_n_4),
        .O(derivative1_i_2__204_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__205
       (.I0(derivative1__287[9]),
        .I1(derivative1_i_5__13_n_0),
        .I2(derivative1__197_n_5),
        .O(derivative1_i_2__205_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__206
       (.I0(derivative1__287[9]),
        .I1(derivative1_i_6__5_n_0),
        .I2(derivative1__198_n_6),
        .O(derivative1_i_2__206_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__207
       (.I0(derivative1__287[9]),
        .I1(derivative1_i_6__4_n_0),
        .I2(derivative1__199_n_6),
        .O(derivative1_i_2__207_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__208
       (.I0(derivative1__287[9]),
        .I1(derivative1_i_6__3_n_0),
        .I2(derivative1__200_n_6),
        .O(derivative1_i_2__208_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__209
       (.I0(derivative1__287[9]),
        .I1(derivative1_i_6__2_n_0),
        .I2(derivative1__201_n_6),
        .O(derivative1_i_2__209_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__21
       (.I0(derivative1__287[30]),
        .I1(derivative1_i_6__1_n_0),
        .I2(derivative1__13_n_6),
        .O(derivative1_i_2__21_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__210
       (.I0(derivative1__287[9]),
        .I1(derivative1_i_6__1_n_0),
        .I2(derivative1__202_n_6),
        .O(derivative1_i_2__210_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__211
       (.I0(derivative1__287[9]),
        .I1(derivative1_i_6__0_n_0),
        .I2(derivative1__203_n_6),
        .O(derivative1_i_2__211_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__212
       (.I0(derivative1__287[9]),
        .I1(derivative1__15_2),
        .I2(derivative1__204_n_6),
        .O(derivative1_i_2__212_n_0));
  LUT6 #(
    .INIT(64'h99955595666AAA6A)) 
    derivative1_i_2__213
       (.I0(derivative1__287[9]),
        .I1(derivative1__16_0),
        .I2(integral1__1_i_22_0[2]),
        .I3(CO),
        .I4(\timestamp_new_0[30] [3]),
        .I5(derivative1__204_n_4),
        .O(derivative1_i_2__213_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__214
       (.I0(derivative1__287[8]),
        .I1(derivative1_i_5__13_n_0),
        .I2(derivative1__206_n_5),
        .O(derivative1_i_2__214_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__215
       (.I0(derivative1__287[8]),
        .I1(derivative1_i_6__5_n_0),
        .I2(derivative1__207_n_6),
        .O(derivative1_i_2__215_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__216
       (.I0(derivative1__287[8]),
        .I1(derivative1_i_6__4_n_0),
        .I2(derivative1__208_n_6),
        .O(derivative1_i_2__216_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__217
       (.I0(derivative1__287[8]),
        .I1(derivative1_i_6__3_n_0),
        .I2(derivative1__209_n_6),
        .O(derivative1_i_2__217_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__218
       (.I0(derivative1__287[8]),
        .I1(derivative1_i_6__2_n_0),
        .I2(derivative1__210_n_6),
        .O(derivative1_i_2__218_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__219
       (.I0(derivative1__287[8]),
        .I1(derivative1_i_6__1_n_0),
        .I2(derivative1__211_n_6),
        .O(derivative1_i_2__219_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__22
       (.I0(derivative1__287[30]),
        .I1(derivative1_i_6__0_n_0),
        .I2(derivative1__14_n_6),
        .O(derivative1_i_2__22_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__220
       (.I0(derivative1__287[8]),
        .I1(derivative1_i_6__0_n_0),
        .I2(derivative1__212_n_6),
        .O(derivative1_i_2__220_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__221
       (.I0(derivative1__287[8]),
        .I1(derivative1__15_2),
        .I2(derivative1__213_n_6),
        .O(derivative1_i_2__221_n_0));
  LUT6 #(
    .INIT(64'h99955595666AAA6A)) 
    derivative1_i_2__222
       (.I0(derivative1__287[8]),
        .I1(derivative1__16_0),
        .I2(integral1__1_i_22_0[2]),
        .I3(CO),
        .I4(\timestamp_new_0[30] [3]),
        .I5(derivative1__213_n_4),
        .O(derivative1_i_2__222_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__223
       (.I0(derivative1__287[7]),
        .I1(derivative1_i_5__13_n_0),
        .I2(derivative1__215_n_5),
        .O(derivative1_i_2__223_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__224
       (.I0(derivative1__287[7]),
        .I1(derivative1_i_6__5_n_0),
        .I2(derivative1__216_n_6),
        .O(derivative1_i_2__224_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__225
       (.I0(derivative1__287[7]),
        .I1(derivative1_i_6__4_n_0),
        .I2(derivative1__217_n_6),
        .O(derivative1_i_2__225_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__226
       (.I0(derivative1__287[7]),
        .I1(derivative1_i_6__3_n_0),
        .I2(derivative1__218_n_6),
        .O(derivative1_i_2__226_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__227
       (.I0(derivative1__287[7]),
        .I1(derivative1_i_6__2_n_0),
        .I2(derivative1__219_n_6),
        .O(derivative1_i_2__227_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__228
       (.I0(derivative1__287[7]),
        .I1(derivative1_i_6__1_n_0),
        .I2(derivative1__220_n_6),
        .O(derivative1_i_2__228_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__229
       (.I0(derivative1__287[7]),
        .I1(derivative1_i_6__0_n_0),
        .I2(derivative1__221_n_6),
        .O(derivative1_i_2__229_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__23
       (.I0(derivative1__287[30]),
        .I1(derivative1__15_2),
        .I2(derivative1__15_n_6),
        .O(derivative1_i_2__23_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__230
       (.I0(derivative1__287[7]),
        .I1(derivative1__15_2),
        .I2(derivative1__222_n_6),
        .O(derivative1_i_2__230_n_0));
  LUT6 #(
    .INIT(64'h99955595666AAA6A)) 
    derivative1_i_2__231
       (.I0(derivative1__287[7]),
        .I1(derivative1__16_0),
        .I2(integral1__1_i_22_0[2]),
        .I3(CO),
        .I4(\timestamp_new_0[30] [3]),
        .I5(derivative1__222_n_4),
        .O(derivative1_i_2__231_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__232
       (.I0(derivative1__287[6]),
        .I1(derivative1_i_5__13_n_0),
        .I2(derivative1__224_n_5),
        .O(derivative1_i_2__232_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__233
       (.I0(derivative1__287[6]),
        .I1(derivative1_i_6__5_n_0),
        .I2(derivative1__225_n_6),
        .O(derivative1_i_2__233_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__234
       (.I0(derivative1__287[6]),
        .I1(derivative1_i_6__4_n_0),
        .I2(derivative1__226_n_6),
        .O(derivative1_i_2__234_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__235
       (.I0(derivative1__287[6]),
        .I1(derivative1_i_6__3_n_0),
        .I2(derivative1__227_n_6),
        .O(derivative1_i_2__235_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__236
       (.I0(derivative1__287[6]),
        .I1(derivative1_i_6__2_n_0),
        .I2(derivative1__228_n_6),
        .O(derivative1_i_2__236_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__237
       (.I0(derivative1__287[6]),
        .I1(derivative1_i_6__1_n_0),
        .I2(derivative1__229_n_6),
        .O(derivative1_i_2__237_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__238
       (.I0(derivative1__287[6]),
        .I1(derivative1_i_6__0_n_0),
        .I2(derivative1__230_n_6),
        .O(derivative1_i_2__238_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__239
       (.I0(derivative1__287[6]),
        .I1(derivative1__15_2),
        .I2(derivative1__231_n_6),
        .O(derivative1_i_2__239_n_0));
  LUT6 #(
    .INIT(64'h99955595666AAA6A)) 
    derivative1_i_2__24
       (.I0(derivative1__287[30]),
        .I1(derivative1__16_0),
        .I2(integral1__1_i_22_0[2]),
        .I3(CO),
        .I4(\timestamp_new_0[30] [3]),
        .I5(derivative1__15_n_4),
        .O(derivative1_i_2__24_n_0));
  LUT6 #(
    .INIT(64'h99955595666AAA6A)) 
    derivative1_i_2__240
       (.I0(derivative1__287[6]),
        .I1(derivative1__16_0),
        .I2(integral1__1_i_22_0[2]),
        .I3(CO),
        .I4(\timestamp_new_0[30] [3]),
        .I5(derivative1__231_n_4),
        .O(derivative1_i_2__240_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__241
       (.I0(derivative1__287[5]),
        .I1(derivative1_i_5__13_n_0),
        .I2(derivative1__233_n_5),
        .O(derivative1_i_2__241_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__242
       (.I0(derivative1__287[5]),
        .I1(derivative1_i_6__5_n_0),
        .I2(derivative1__234_n_6),
        .O(derivative1_i_2__242_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__243
       (.I0(derivative1__287[5]),
        .I1(derivative1_i_6__4_n_0),
        .I2(derivative1__235_n_6),
        .O(derivative1_i_2__243_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__244
       (.I0(derivative1__287[5]),
        .I1(derivative1_i_6__3_n_0),
        .I2(derivative1__236_n_6),
        .O(derivative1_i_2__244_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__245
       (.I0(derivative1__287[5]),
        .I1(derivative1_i_6__2_n_0),
        .I2(derivative1__237_n_6),
        .O(derivative1_i_2__245_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__246
       (.I0(derivative1__287[5]),
        .I1(derivative1_i_6__1_n_0),
        .I2(derivative1__238_n_6),
        .O(derivative1_i_2__246_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__247
       (.I0(derivative1__287[5]),
        .I1(derivative1_i_6__0_n_0),
        .I2(derivative1__239_n_6),
        .O(derivative1_i_2__247_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__248
       (.I0(derivative1__287[5]),
        .I1(derivative1__15_2),
        .I2(derivative1__240_n_6),
        .O(derivative1_i_2__248_n_0));
  LUT6 #(
    .INIT(64'h99955595666AAA6A)) 
    derivative1_i_2__249
       (.I0(derivative1__287[5]),
        .I1(derivative1__16_0),
        .I2(integral1__1_i_22_0[2]),
        .I3(CO),
        .I4(\timestamp_new_0[30] [3]),
        .I5(derivative1__240_n_4),
        .O(derivative1_i_2__249_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__25
       (.I0(derivative1__287[29]),
        .I1(derivative1_i_5__13_n_0),
        .I2(derivative1__17_n_5),
        .O(derivative1_i_2__25_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__250
       (.I0(derivative1__287[4]),
        .I1(derivative1_i_5__13_n_0),
        .I2(derivative1__242_n_5),
        .O(derivative1_i_2__250_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__251
       (.I0(derivative1__287[4]),
        .I1(derivative1_i_6__5_n_0),
        .I2(derivative1__243_n_6),
        .O(derivative1_i_2__251_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__252
       (.I0(derivative1__287[4]),
        .I1(derivative1_i_6__4_n_0),
        .I2(derivative1__244_n_6),
        .O(derivative1_i_2__252_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__253
       (.I0(derivative1__287[4]),
        .I1(derivative1_i_6__3_n_0),
        .I2(derivative1__245_n_6),
        .O(derivative1_i_2__253_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__254
       (.I0(derivative1__287[4]),
        .I1(derivative1_i_6__2_n_0),
        .I2(derivative1__246_n_6),
        .O(derivative1_i_2__254_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__255
       (.I0(derivative1__287[4]),
        .I1(derivative1_i_6__1_n_0),
        .I2(derivative1__247_n_6),
        .O(derivative1_i_2__255_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__256
       (.I0(derivative1__287[4]),
        .I1(derivative1_i_6__0_n_0),
        .I2(derivative1__248_n_6),
        .O(derivative1_i_2__256_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__257
       (.I0(derivative1__287[4]),
        .I1(derivative1__15_2),
        .I2(derivative1__249_n_6),
        .O(derivative1_i_2__257_n_0));
  LUT6 #(
    .INIT(64'h99955595666AAA6A)) 
    derivative1_i_2__258
       (.I0(derivative1__287[4]),
        .I1(derivative1__16_0),
        .I2(integral1__1_i_22_0[2]),
        .I3(CO),
        .I4(\timestamp_new_0[30] [3]),
        .I5(derivative1__249_n_4),
        .O(derivative1_i_2__258_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__259
       (.I0(derivative1__287[3]),
        .I1(derivative1_i_5__13_n_0),
        .I2(derivative1__251_n_5),
        .O(derivative1_i_2__259_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__26
       (.I0(derivative1__287[29]),
        .I1(derivative1_i_6__5_n_0),
        .I2(derivative1__18_n_6),
        .O(derivative1_i_2__26_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__260
       (.I0(derivative1__287[3]),
        .I1(derivative1_i_6__5_n_0),
        .I2(derivative1__252_n_6),
        .O(derivative1_i_2__260_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__261
       (.I0(derivative1__287[3]),
        .I1(derivative1_i_6__4_n_0),
        .I2(derivative1__253_n_6),
        .O(derivative1_i_2__261_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__262
       (.I0(derivative1__287[3]),
        .I1(derivative1_i_6__3_n_0),
        .I2(derivative1__254_n_6),
        .O(derivative1_i_2__262_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__263
       (.I0(derivative1__287[3]),
        .I1(derivative1_i_6__2_n_0),
        .I2(derivative1__255_n_6),
        .O(derivative1_i_2__263_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__264
       (.I0(derivative1__287[3]),
        .I1(derivative1_i_6__1_n_0),
        .I2(derivative1__256_n_6),
        .O(derivative1_i_2__264_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__265
       (.I0(derivative1__287[3]),
        .I1(derivative1_i_6__0_n_0),
        .I2(derivative1__257_n_6),
        .O(derivative1_i_2__265_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__266
       (.I0(derivative1__287[3]),
        .I1(derivative1__15_2),
        .I2(derivative1__258_n_6),
        .O(derivative1_i_2__266_n_0));
  LUT6 #(
    .INIT(64'h99955595666AAA6A)) 
    derivative1_i_2__267
       (.I0(derivative1__287[3]),
        .I1(derivative1__16_0),
        .I2(integral1__1_i_22_0[2]),
        .I3(CO),
        .I4(\timestamp_new_0[30] [3]),
        .I5(derivative1__258_n_4),
        .O(derivative1_i_2__267_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__268
       (.I0(derivative1__287[2]),
        .I1(derivative1_i_5__13_n_0),
        .I2(derivative1__260_n_5),
        .O(derivative1_i_2__268_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__269
       (.I0(derivative1__287[2]),
        .I1(derivative1_i_6__5_n_0),
        .I2(derivative1__261_n_6),
        .O(derivative1_i_2__269_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__27
       (.I0(derivative1__287[29]),
        .I1(derivative1_i_6__4_n_0),
        .I2(derivative1__19_n_6),
        .O(derivative1_i_2__27_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__270
       (.I0(derivative1__287[2]),
        .I1(derivative1_i_6__4_n_0),
        .I2(derivative1__262_n_6),
        .O(derivative1_i_2__270_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__271
       (.I0(derivative1__287[2]),
        .I1(derivative1_i_6__3_n_0),
        .I2(derivative1__263_n_6),
        .O(derivative1_i_2__271_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__272
       (.I0(derivative1__287[2]),
        .I1(derivative1_i_6__2_n_0),
        .I2(derivative1__264_n_6),
        .O(derivative1_i_2__272_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__273
       (.I0(derivative1__287[2]),
        .I1(derivative1_i_6__1_n_0),
        .I2(derivative1__265_n_6),
        .O(derivative1_i_2__273_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__274
       (.I0(derivative1__287[2]),
        .I1(derivative1_i_6__0_n_0),
        .I2(derivative1__266_n_6),
        .O(derivative1_i_2__274_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__275
       (.I0(derivative1__287[2]),
        .I1(derivative1__15_2),
        .I2(derivative1__267_n_6),
        .O(derivative1_i_2__275_n_0));
  LUT6 #(
    .INIT(64'h99955595666AAA6A)) 
    derivative1_i_2__276
       (.I0(derivative1__287[2]),
        .I1(derivative1__16_0),
        .I2(integral1__1_i_22_0[2]),
        .I3(CO),
        .I4(\timestamp_new_0[30] [3]),
        .I5(derivative1__267_n_4),
        .O(derivative1_i_2__276_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__277
       (.I0(derivative1__287[1]),
        .I1(derivative1_i_5__13_n_0),
        .I2(derivative1__269_n_5),
        .O(derivative1_i_2__277_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__278
       (.I0(derivative1__287[1]),
        .I1(derivative1_i_5__12_n_0),
        .I2(derivative1__270_n_5),
        .O(derivative1_i_2__278_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__279
       (.I0(derivative1__287[1]),
        .I1(derivative1_i_5__11_n_0),
        .I2(derivative1__271_n_5),
        .O(derivative1_i_2__279_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__28
       (.I0(derivative1__287[29]),
        .I1(derivative1_i_6__3_n_0),
        .I2(derivative1__20_n_6),
        .O(derivative1_i_2__28_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__280
       (.I0(derivative1__287[1]),
        .I1(derivative1_i_5__10_n_0),
        .I2(derivative1__272_n_5),
        .O(derivative1_i_2__280_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__281
       (.I0(derivative1__287[1]),
        .I1(derivative1_i_5__9_n_0),
        .I2(derivative1__273_n_5),
        .O(derivative1_i_2__281_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__282
       (.I0(derivative1__287[1]),
        .I1(derivative1_i_5__8_n_0),
        .I2(derivative1__274_n_5),
        .O(derivative1_i_2__282_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__283
       (.I0(derivative1__287[1]),
        .I1(derivative1_i_5__7_n_0),
        .I2(derivative1__275_n_5),
        .O(derivative1_i_2__283_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__284
       (.I0(derivative1__287[1]),
        .I1(derivative1__15_3),
        .I2(derivative1__276_n_5),
        .O(derivative1_i_2__284_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__29
       (.I0(derivative1__287[29]),
        .I1(derivative1_i_6__2_n_0),
        .I2(derivative1__21_n_6),
        .O(derivative1_i_2__29_n_0));
  LUT6 #(
    .INIT(64'h04BF04BF048C37BF)) 
    derivative1_i_2__3
       (.I0(\timestamp_new_0[30] [3]),
        .I1(CO),
        .I2(dt00_in[18]),
        .I3(derivative1_i_9__3_n_6),
        .I4(integral1__1_i_34_0[1]),
        .I5(integral1__1_i_22_0[2]),
        .O(derivative1_i_2__3_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__30
       (.I0(derivative1__287[29]),
        .I1(derivative1_i_6__1_n_0),
        .I2(derivative1__22_n_6),
        .O(derivative1_i_2__30_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__31
       (.I0(derivative1__287[29]),
        .I1(derivative1_i_6__0_n_0),
        .I2(derivative1__23_n_6),
        .O(derivative1_i_2__31_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__32
       (.I0(derivative1__287[29]),
        .I1(derivative1__15_2),
        .I2(derivative1__24_n_6),
        .O(derivative1_i_2__32_n_0));
  LUT6 #(
    .INIT(64'h99955595666AAA6A)) 
    derivative1_i_2__33
       (.I0(derivative1__287[29]),
        .I1(derivative1__16_0),
        .I2(integral1__1_i_22_0[2]),
        .I3(CO),
        .I4(\timestamp_new_0[30] [3]),
        .I5(derivative1__24_n_4),
        .O(derivative1_i_2__33_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__34
       (.I0(derivative1__287[28]),
        .I1(derivative1_i_5__13_n_0),
        .I2(derivative1__26_n_5),
        .O(derivative1_i_2__34_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__35
       (.I0(derivative1__287[28]),
        .I1(derivative1_i_6__5_n_0),
        .I2(derivative1__27_n_6),
        .O(derivative1_i_2__35_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__36
       (.I0(derivative1__287[28]),
        .I1(derivative1_i_6__4_n_0),
        .I2(derivative1__28_n_6),
        .O(derivative1_i_2__36_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__37
       (.I0(derivative1__287[28]),
        .I1(derivative1_i_6__3_n_0),
        .I2(derivative1__29_n_6),
        .O(derivative1_i_2__37_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__38
       (.I0(derivative1__287[28]),
        .I1(derivative1_i_6__2_n_0),
        .I2(derivative1__30_n_6),
        .O(derivative1_i_2__38_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__39
       (.I0(derivative1__287[28]),
        .I1(derivative1_i_6__1_n_0),
        .I2(derivative1__31_n_6),
        .O(derivative1_i_2__39_n_0));
  LUT6 #(
    .INIT(64'h04BF04BF048C37BF)) 
    derivative1_i_2__4
       (.I0(\timestamp_new_0[30] [3]),
        .I1(CO),
        .I2(dt00_in[22]),
        .I3(derivative1_i_9__4_n_6),
        .I4(integral1__1_i_30_0[1]),
        .I5(integral1__1_i_22_0[2]),
        .O(derivative1_i_2__4_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__40
       (.I0(derivative1__287[28]),
        .I1(derivative1_i_6__0_n_0),
        .I2(derivative1__32_n_6),
        .O(derivative1_i_2__40_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__41
       (.I0(derivative1__287[28]),
        .I1(derivative1__15_2),
        .I2(derivative1__33_n_6),
        .O(derivative1_i_2__41_n_0));
  LUT6 #(
    .INIT(64'h99955595666AAA6A)) 
    derivative1_i_2__42
       (.I0(derivative1__287[28]),
        .I1(derivative1__16_0),
        .I2(integral1__1_i_22_0[2]),
        .I3(CO),
        .I4(\timestamp_new_0[30] [3]),
        .I5(derivative1__33_n_4),
        .O(derivative1_i_2__42_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__43
       (.I0(derivative1__287[27]),
        .I1(derivative1_i_5__13_n_0),
        .I2(derivative1__35_n_5),
        .O(derivative1_i_2__43_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__44
       (.I0(derivative1__287[27]),
        .I1(derivative1_i_6__5_n_0),
        .I2(derivative1__36_n_6),
        .O(derivative1_i_2__44_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__45
       (.I0(derivative1__287[27]),
        .I1(derivative1_i_6__4_n_0),
        .I2(derivative1__37_n_6),
        .O(derivative1_i_2__45_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__46
       (.I0(derivative1__287[27]),
        .I1(derivative1_i_6__3_n_0),
        .I2(derivative1__38_n_6),
        .O(derivative1_i_2__46_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__47
       (.I0(derivative1__287[27]),
        .I1(derivative1_i_6__2_n_0),
        .I2(derivative1__39_n_6),
        .O(derivative1_i_2__47_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__48
       (.I0(derivative1__287[27]),
        .I1(derivative1_i_6__1_n_0),
        .I2(derivative1__40_n_6),
        .O(derivative1_i_2__48_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__49
       (.I0(derivative1__287[27]),
        .I1(derivative1_i_6__0_n_0),
        .I2(derivative1__41_n_6),
        .O(derivative1_i_2__49_n_0));
  LUT6 #(
    .INIT(64'h04BF04BF048C37BF)) 
    derivative1_i_2__5
       (.I0(\timestamp_new_0[30] [3]),
        .I1(CO),
        .I2(dt00_in[26]),
        .I3(derivative1_i_9__5_n_6),
        .I4(dt0[1]),
        .I5(integral1__1_i_22_0[2]),
        .O(derivative1_i_2__5_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__50
       (.I0(derivative1__287[27]),
        .I1(derivative1__15_2),
        .I2(derivative1__42_n_6),
        .O(derivative1_i_2__50_n_0));
  LUT6 #(
    .INIT(64'h99955595666AAA6A)) 
    derivative1_i_2__51
       (.I0(derivative1__287[27]),
        .I1(derivative1__16_0),
        .I2(integral1__1_i_22_0[2]),
        .I3(CO),
        .I4(\timestamp_new_0[30] [3]),
        .I5(derivative1__42_n_4),
        .O(derivative1_i_2__51_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__52
       (.I0(derivative1__287[26]),
        .I1(derivative1_i_5__13_n_0),
        .I2(derivative1__44_n_5),
        .O(derivative1_i_2__52_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__53
       (.I0(derivative1__287[26]),
        .I1(derivative1_i_6__5_n_0),
        .I2(derivative1__45_n_6),
        .O(derivative1_i_2__53_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__54
       (.I0(derivative1__287[26]),
        .I1(derivative1_i_6__4_n_0),
        .I2(derivative1__46_n_6),
        .O(derivative1_i_2__54_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__55
       (.I0(derivative1__287[26]),
        .I1(derivative1_i_6__3_n_0),
        .I2(derivative1__47_n_6),
        .O(derivative1_i_2__55_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__56
       (.I0(derivative1__287[26]),
        .I1(derivative1_i_6__2_n_0),
        .I2(derivative1__48_n_6),
        .O(derivative1_i_2__56_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__57
       (.I0(derivative1__287[26]),
        .I1(derivative1_i_6__1_n_0),
        .I2(derivative1__49_n_6),
        .O(derivative1_i_2__57_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__58
       (.I0(derivative1__287[26]),
        .I1(derivative1_i_6__0_n_0),
        .I2(derivative1__50_n_6),
        .O(derivative1_i_2__58_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__59
       (.I0(derivative1__287[26]),
        .I1(derivative1__15_2),
        .I2(derivative1__51_n_6),
        .O(derivative1_i_2__59_n_0));
  LUT6 #(
    .INIT(64'h99955595666AAA6A)) 
    derivative1_i_2__60
       (.I0(derivative1__287[26]),
        .I1(derivative1__16_0),
        .I2(integral1__1_i_22_0[2]),
        .I3(CO),
        .I4(\timestamp_new_0[30] [3]),
        .I5(derivative1__51_n_4),
        .O(derivative1_i_2__60_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__61
       (.I0(derivative1__287[25]),
        .I1(derivative1_i_5__13_n_0),
        .I2(derivative1__53_n_5),
        .O(derivative1_i_2__61_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__62
       (.I0(derivative1__287[25]),
        .I1(derivative1_i_6__5_n_0),
        .I2(derivative1__54_n_6),
        .O(derivative1_i_2__62_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__63
       (.I0(derivative1__287[25]),
        .I1(derivative1_i_6__4_n_0),
        .I2(derivative1__55_n_6),
        .O(derivative1_i_2__63_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__64
       (.I0(derivative1__287[25]),
        .I1(derivative1_i_6__3_n_0),
        .I2(derivative1__56_n_6),
        .O(derivative1_i_2__64_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__65
       (.I0(derivative1__287[25]),
        .I1(derivative1_i_6__2_n_0),
        .I2(derivative1__57_n_6),
        .O(derivative1_i_2__65_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__66
       (.I0(derivative1__287[25]),
        .I1(derivative1_i_6__1_n_0),
        .I2(derivative1__58_n_6),
        .O(derivative1_i_2__66_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__67
       (.I0(derivative1__287[25]),
        .I1(derivative1_i_6__0_n_0),
        .I2(derivative1__59_n_6),
        .O(derivative1_i_2__67_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__68
       (.I0(derivative1__287[25]),
        .I1(derivative1__15_2),
        .I2(derivative1__60_n_6),
        .O(derivative1_i_2__68_n_0));
  LUT6 #(
    .INIT(64'h99955595666AAA6A)) 
    derivative1_i_2__69
       (.I0(derivative1__287[25]),
        .I1(derivative1__16_0),
        .I2(integral1__1_i_22_0[2]),
        .I3(CO),
        .I4(\timestamp_new_0[30] [3]),
        .I5(derivative1__60_n_4),
        .O(derivative1_i_2__69_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__7
       (.I0(derivative1__287[31]),
        .I1(derivative1_i_5__13_n_0),
        .I2(derivative1_n_6),
        .O(derivative1_i_2__7_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__70
       (.I0(derivative1__287[24]),
        .I1(derivative1_i_5__13_n_0),
        .I2(derivative1__62_n_5),
        .O(derivative1_i_2__70_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__71
       (.I0(derivative1__287[24]),
        .I1(derivative1_i_6__5_n_0),
        .I2(derivative1__63_n_6),
        .O(derivative1_i_2__71_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__72
       (.I0(derivative1__287[24]),
        .I1(derivative1_i_6__4_n_0),
        .I2(derivative1__64_n_6),
        .O(derivative1_i_2__72_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__73
       (.I0(derivative1__287[24]),
        .I1(derivative1_i_6__3_n_0),
        .I2(derivative1__65_n_6),
        .O(derivative1_i_2__73_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__74
       (.I0(derivative1__287[24]),
        .I1(derivative1_i_6__2_n_0),
        .I2(derivative1__66_n_6),
        .O(derivative1_i_2__74_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__75
       (.I0(derivative1__287[24]),
        .I1(derivative1_i_6__1_n_0),
        .I2(derivative1__67_n_6),
        .O(derivative1_i_2__75_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__76
       (.I0(derivative1__287[24]),
        .I1(derivative1_i_6__0_n_0),
        .I2(derivative1__68_n_6),
        .O(derivative1_i_2__76_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__77
       (.I0(derivative1__287[24]),
        .I1(derivative1__15_2),
        .I2(derivative1__69_n_6),
        .O(derivative1_i_2__77_n_0));
  LUT6 #(
    .INIT(64'h99955595666AAA6A)) 
    derivative1_i_2__78
       (.I0(derivative1__287[24]),
        .I1(derivative1__16_0),
        .I2(integral1__1_i_22_0[2]),
        .I3(CO),
        .I4(\timestamp_new_0[30] [3]),
        .I5(derivative1__69_n_4),
        .O(derivative1_i_2__78_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__79
       (.I0(derivative1__287[23]),
        .I1(derivative1_i_5__13_n_0),
        .I2(derivative1__71_n_5),
        .O(derivative1_i_2__79_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__8
       (.I0(derivative1__287[31]),
        .I1(derivative1_i_6__5_n_0),
        .I2(derivative1__0_n_7),
        .O(derivative1_i_2__8_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__80
       (.I0(derivative1__287[23]),
        .I1(derivative1_i_6__5_n_0),
        .I2(derivative1__72_n_6),
        .O(derivative1_i_2__80_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__81
       (.I0(derivative1__287[23]),
        .I1(derivative1_i_6__4_n_0),
        .I2(derivative1__73_n_6),
        .O(derivative1_i_2__81_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__82
       (.I0(derivative1__287[23]),
        .I1(derivative1_i_6__3_n_0),
        .I2(derivative1__74_n_6),
        .O(derivative1_i_2__82_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__83
       (.I0(derivative1__287[23]),
        .I1(derivative1_i_6__2_n_0),
        .I2(derivative1__75_n_6),
        .O(derivative1_i_2__83_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__84
       (.I0(derivative1__287[23]),
        .I1(derivative1_i_6__1_n_0),
        .I2(derivative1__76_n_6),
        .O(derivative1_i_2__84_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__85
       (.I0(derivative1__287[23]),
        .I1(derivative1_i_6__0_n_0),
        .I2(derivative1__77_n_6),
        .O(derivative1_i_2__85_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__86
       (.I0(derivative1__287[23]),
        .I1(derivative1__15_2),
        .I2(derivative1__78_n_6),
        .O(derivative1_i_2__86_n_0));
  LUT6 #(
    .INIT(64'h99955595666AAA6A)) 
    derivative1_i_2__87
       (.I0(derivative1__287[23]),
        .I1(derivative1__16_0),
        .I2(integral1__1_i_22_0[2]),
        .I3(CO),
        .I4(\timestamp_new_0[30] [3]),
        .I5(derivative1__78_n_4),
        .O(derivative1_i_2__87_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__88
       (.I0(derivative1__287[22]),
        .I1(derivative1_i_5__13_n_0),
        .I2(derivative1__80_n_5),
        .O(derivative1_i_2__88_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__89
       (.I0(derivative1__287[22]),
        .I1(derivative1_i_6__5_n_0),
        .I2(derivative1__81_n_6),
        .O(derivative1_i_2__89_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__9
       (.I0(derivative1__287[31]),
        .I1(derivative1_i_6__4_n_0),
        .I2(derivative1__1_n_7),
        .O(derivative1_i_2__9_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__90
       (.I0(derivative1__287[22]),
        .I1(derivative1_i_6__4_n_0),
        .I2(derivative1__82_n_6),
        .O(derivative1_i_2__90_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__91
       (.I0(derivative1__287[22]),
        .I1(derivative1_i_6__3_n_0),
        .I2(derivative1__83_n_6),
        .O(derivative1_i_2__91_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__92
       (.I0(derivative1__287[22]),
        .I1(derivative1_i_6__2_n_0),
        .I2(derivative1__84_n_6),
        .O(derivative1_i_2__92_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__93
       (.I0(derivative1__287[22]),
        .I1(derivative1_i_6__1_n_0),
        .I2(derivative1__85_n_6),
        .O(derivative1_i_2__93_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__94
       (.I0(derivative1__287[22]),
        .I1(derivative1_i_6__0_n_0),
        .I2(derivative1__86_n_6),
        .O(derivative1_i_2__94_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__95
       (.I0(derivative1__287[22]),
        .I1(derivative1__15_2),
        .I2(derivative1__87_n_6),
        .O(derivative1_i_2__95_n_0));
  LUT6 #(
    .INIT(64'h99955595666AAA6A)) 
    derivative1_i_2__96
       (.I0(derivative1__287[22]),
        .I1(derivative1__16_0),
        .I2(integral1__1_i_22_0[2]),
        .I3(CO),
        .I4(\timestamp_new_0[30] [3]),
        .I5(derivative1__87_n_4),
        .O(derivative1_i_2__96_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__97
       (.I0(derivative1__287[21]),
        .I1(derivative1_i_5__13_n_0),
        .I2(derivative1__89_n_5),
        .O(derivative1_i_2__97_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__98
       (.I0(derivative1__287[21]),
        .I1(derivative1_i_6__5_n_0),
        .I2(derivative1__90_n_6),
        .O(derivative1_i_2__98_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_2__99
       (.I0(derivative1__287[21]),
        .I1(derivative1_i_6__4_n_0),
        .I2(derivative1__91_n_6),
        .O(derivative1_i_2__99_n_0));
  LUT6 #(
    .INIT(64'h04BF04BF048C37BF)) 
    derivative1_i_3
       (.I0(\timestamp_new_0[30] [3]),
        .I1(CO),
        .I2(dt00_in[1]),
        .I3(derivative1_i_9_n_7),
        .I4(integral1_i_38_0[0]),
        .I5(integral1__1_i_22_0[2]),
        .O(derivative1_i_3_n_0));
  LUT6 #(
    .INIT(64'h04BF04BF048C37BF)) 
    derivative1_i_3__0
       (.I0(\timestamp_new_0[30] [3]),
        .I1(CO),
        .I2(dt00_in[5]),
        .I3(derivative1_i_9__0_n_7),
        .I4(integral1_i_33_0[0]),
        .I5(integral1__1_i_22_0[2]),
        .O(derivative1_i_3__0_n_0));
  LUT6 #(
    .INIT(64'h04BF04BF048C37BF)) 
    derivative1_i_3__1
       (.I0(\timestamp_new_0[30] [3]),
        .I1(CO),
        .I2(dt00_in[9]),
        .I3(derivative1_i_9__1_n_7),
        .I4(integral1_i_29_0[0]),
        .I5(integral1__1_i_22_0[2]),
        .O(derivative1_i_3__1_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__10
       (.I0(derivative1__287[31]),
        .I1(derivative1_i_7__3_n_0),
        .I2(derivative1__1_n_4),
        .O(derivative1_i_3__10_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__100
       (.I0(derivative1__287[20]),
        .I1(derivative1_i_7__1_n_0),
        .I2(derivative1__103_n_7),
        .O(derivative1_i_3__100_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__101
       (.I0(derivative1__287[20]),
        .I1(derivative1_i_7__0_n_0),
        .I2(derivative1__104_n_7),
        .O(derivative1_i_3__101_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__102
       (.I0(derivative1__287[20]),
        .I1(derivative1__15_1),
        .I2(derivative1__105_n_7),
        .O(derivative1_i_3__102_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__103
       (.I0(derivative1__287[19]),
        .I1(derivative1_i_6__6_n_0),
        .I2(derivative1__107_n_6),
        .O(derivative1_i_3__103_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__104
       (.I0(derivative1__287[19]),
        .I1(derivative1_i_7__5_n_0),
        .I2(derivative1__108_n_7),
        .O(derivative1_i_3__104_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__105
       (.I0(derivative1__287[19]),
        .I1(derivative1_i_7__4_n_0),
        .I2(derivative1__109_n_7),
        .O(derivative1_i_3__105_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__106
       (.I0(derivative1__287[19]),
        .I1(derivative1_i_7__3_n_0),
        .I2(derivative1__110_n_7),
        .O(derivative1_i_3__106_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__107
       (.I0(derivative1__287[19]),
        .I1(derivative1_i_7__2_n_0),
        .I2(derivative1__111_n_7),
        .O(derivative1_i_3__107_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__108
       (.I0(derivative1__287[19]),
        .I1(derivative1_i_7__1_n_0),
        .I2(derivative1__112_n_7),
        .O(derivative1_i_3__108_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__109
       (.I0(derivative1__287[19]),
        .I1(derivative1_i_7__0_n_0),
        .I2(derivative1__113_n_7),
        .O(derivative1_i_3__109_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__11
       (.I0(derivative1__287[31]),
        .I1(derivative1_i_7__2_n_0),
        .I2(derivative1__2_n_4),
        .O(derivative1_i_3__11_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__110
       (.I0(derivative1__287[19]),
        .I1(derivative1__15_1),
        .I2(derivative1__114_n_7),
        .O(derivative1_i_3__110_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__111
       (.I0(derivative1__287[18]),
        .I1(derivative1_i_6__6_n_0),
        .I2(derivative1__116_n_6),
        .O(derivative1_i_3__111_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__112
       (.I0(derivative1__287[18]),
        .I1(derivative1_i_7__5_n_0),
        .I2(derivative1__117_n_7),
        .O(derivative1_i_3__112_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__113
       (.I0(derivative1__287[18]),
        .I1(derivative1_i_7__4_n_0),
        .I2(derivative1__118_n_7),
        .O(derivative1_i_3__113_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__114
       (.I0(derivative1__287[18]),
        .I1(derivative1_i_7__3_n_0),
        .I2(derivative1__119_n_7),
        .O(derivative1_i_3__114_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__115
       (.I0(derivative1__287[18]),
        .I1(derivative1_i_7__2_n_0),
        .I2(derivative1__120_n_7),
        .O(derivative1_i_3__115_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__116
       (.I0(derivative1__287[18]),
        .I1(derivative1_i_7__1_n_0),
        .I2(derivative1__121_n_7),
        .O(derivative1_i_3__116_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__117
       (.I0(derivative1__287[18]),
        .I1(derivative1_i_7__0_n_0),
        .I2(derivative1__122_n_7),
        .O(derivative1_i_3__117_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__118
       (.I0(derivative1__287[18]),
        .I1(derivative1__15_1),
        .I2(derivative1__123_n_7),
        .O(derivative1_i_3__118_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__119
       (.I0(derivative1__287[17]),
        .I1(derivative1_i_6__6_n_0),
        .I2(derivative1__125_n_6),
        .O(derivative1_i_3__119_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__12
       (.I0(derivative1__287[31]),
        .I1(derivative1_i_7__1_n_0),
        .I2(derivative1__3_n_4),
        .O(derivative1_i_3__12_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__120
       (.I0(derivative1__287[17]),
        .I1(derivative1_i_7__5_n_0),
        .I2(derivative1__126_n_7),
        .O(derivative1_i_3__120_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__121
       (.I0(derivative1__287[17]),
        .I1(derivative1_i_7__4_n_0),
        .I2(derivative1__127_n_7),
        .O(derivative1_i_3__121_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__122
       (.I0(derivative1__287[17]),
        .I1(derivative1_i_7__3_n_0),
        .I2(derivative1__128_n_7),
        .O(derivative1_i_3__122_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__123
       (.I0(derivative1__287[17]),
        .I1(derivative1_i_7__2_n_0),
        .I2(derivative1__129_n_7),
        .O(derivative1_i_3__123_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__124
       (.I0(derivative1__287[17]),
        .I1(derivative1_i_7__1_n_0),
        .I2(derivative1__130_n_7),
        .O(derivative1_i_3__124_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__125
       (.I0(derivative1__287[17]),
        .I1(derivative1_i_7__0_n_0),
        .I2(derivative1__131_n_7),
        .O(derivative1_i_3__125_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__126
       (.I0(derivative1__287[17]),
        .I1(derivative1__15_1),
        .I2(derivative1__132_n_7),
        .O(derivative1_i_3__126_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__127
       (.I0(derivative1__287[16]),
        .I1(derivative1_i_6__6_n_0),
        .I2(derivative1__134_n_6),
        .O(derivative1_i_3__127_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__128
       (.I0(derivative1__287[16]),
        .I1(derivative1_i_7__5_n_0),
        .I2(derivative1__135_n_7),
        .O(derivative1_i_3__128_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__129
       (.I0(derivative1__287[16]),
        .I1(derivative1_i_7__4_n_0),
        .I2(derivative1__136_n_7),
        .O(derivative1_i_3__129_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__13
       (.I0(derivative1__287[31]),
        .I1(derivative1_i_7__0_n_0),
        .I2(derivative1__4_n_4),
        .O(derivative1_i_3__13_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__130
       (.I0(derivative1__287[16]),
        .I1(derivative1_i_7__3_n_0),
        .I2(derivative1__137_n_7),
        .O(derivative1_i_3__130_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__131
       (.I0(derivative1__287[16]),
        .I1(derivative1_i_7__2_n_0),
        .I2(derivative1__138_n_7),
        .O(derivative1_i_3__131_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__132
       (.I0(derivative1__287[16]),
        .I1(derivative1_i_7__1_n_0),
        .I2(derivative1__139_n_7),
        .O(derivative1_i_3__132_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__133
       (.I0(derivative1__287[16]),
        .I1(derivative1_i_7__0_n_0),
        .I2(derivative1__140_n_7),
        .O(derivative1_i_3__133_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__134
       (.I0(derivative1__287[16]),
        .I1(derivative1__15_1),
        .I2(derivative1__141_n_7),
        .O(derivative1_i_3__134_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__135
       (.I0(derivative1__287[15]),
        .I1(derivative1_i_6__6_n_0),
        .I2(derivative1__143_n_6),
        .O(derivative1_i_3__135_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__136
       (.I0(derivative1__287[15]),
        .I1(derivative1_i_7__5_n_0),
        .I2(derivative1__144_n_7),
        .O(derivative1_i_3__136_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__137
       (.I0(derivative1__287[15]),
        .I1(derivative1_i_7__4_n_0),
        .I2(derivative1__145_n_7),
        .O(derivative1_i_3__137_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__138
       (.I0(derivative1__287[15]),
        .I1(derivative1_i_7__3_n_0),
        .I2(derivative1__146_n_7),
        .O(derivative1_i_3__138_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__139
       (.I0(derivative1__287[15]),
        .I1(derivative1_i_7__2_n_0),
        .I2(derivative1__147_n_7),
        .O(derivative1_i_3__139_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__14
       (.I0(derivative1__287[31]),
        .I1(derivative1__15_1),
        .I2(derivative1__5_n_4),
        .O(derivative1_i_3__14_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__140
       (.I0(derivative1__287[15]),
        .I1(derivative1_i_7__1_n_0),
        .I2(derivative1__148_n_7),
        .O(derivative1_i_3__140_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__141
       (.I0(derivative1__287[15]),
        .I1(derivative1_i_7__0_n_0),
        .I2(derivative1__149_n_7),
        .O(derivative1_i_3__141_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__142
       (.I0(derivative1__287[15]),
        .I1(derivative1__15_1),
        .I2(derivative1__150_n_7),
        .O(derivative1_i_3__142_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__143
       (.I0(derivative1__287[14]),
        .I1(derivative1_i_6__6_n_0),
        .I2(derivative1__152_n_6),
        .O(derivative1_i_3__143_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__144
       (.I0(derivative1__287[14]),
        .I1(derivative1_i_7__5_n_0),
        .I2(derivative1__153_n_7),
        .O(derivative1_i_3__144_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__145
       (.I0(derivative1__287[14]),
        .I1(derivative1_i_7__4_n_0),
        .I2(derivative1__154_n_7),
        .O(derivative1_i_3__145_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__146
       (.I0(derivative1__287[14]),
        .I1(derivative1_i_7__3_n_0),
        .I2(derivative1__155_n_7),
        .O(derivative1_i_3__146_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__147
       (.I0(derivative1__287[14]),
        .I1(derivative1_i_7__2_n_0),
        .I2(derivative1__156_n_7),
        .O(derivative1_i_3__147_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__148
       (.I0(derivative1__287[14]),
        .I1(derivative1_i_7__1_n_0),
        .I2(derivative1__157_n_7),
        .O(derivative1_i_3__148_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__149
       (.I0(derivative1__287[14]),
        .I1(derivative1_i_7__0_n_0),
        .I2(derivative1__158_n_7),
        .O(derivative1_i_3__149_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__15
       (.I0(derivative1__287[30]),
        .I1(derivative1_i_6__6_n_0),
        .I2(derivative1__8_n_6),
        .O(derivative1_i_3__15_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__150
       (.I0(derivative1__287[14]),
        .I1(derivative1__15_1),
        .I2(derivative1__159_n_7),
        .O(derivative1_i_3__150_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__151
       (.I0(derivative1__287[13]),
        .I1(derivative1_i_6__6_n_0),
        .I2(derivative1__161_n_6),
        .O(derivative1_i_3__151_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__152
       (.I0(derivative1__287[13]),
        .I1(derivative1_i_7__5_n_0),
        .I2(derivative1__162_n_7),
        .O(derivative1_i_3__152_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__153
       (.I0(derivative1__287[13]),
        .I1(derivative1_i_7__4_n_0),
        .I2(derivative1__163_n_7),
        .O(derivative1_i_3__153_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__154
       (.I0(derivative1__287[13]),
        .I1(derivative1_i_7__3_n_0),
        .I2(derivative1__164_n_7),
        .O(derivative1_i_3__154_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__155
       (.I0(derivative1__287[13]),
        .I1(derivative1_i_7__2_n_0),
        .I2(derivative1__165_n_7),
        .O(derivative1_i_3__155_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__156
       (.I0(derivative1__287[13]),
        .I1(derivative1_i_7__1_n_0),
        .I2(derivative1__166_n_7),
        .O(derivative1_i_3__156_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__157
       (.I0(derivative1__287[13]),
        .I1(derivative1_i_7__0_n_0),
        .I2(derivative1__167_n_7),
        .O(derivative1_i_3__157_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__158
       (.I0(derivative1__287[13]),
        .I1(derivative1__15_1),
        .I2(derivative1__168_n_7),
        .O(derivative1_i_3__158_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__159
       (.I0(derivative1__287[12]),
        .I1(derivative1_i_6__6_n_0),
        .I2(derivative1__170_n_6),
        .O(derivative1_i_3__159_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__16
       (.I0(derivative1__287[30]),
        .I1(derivative1_i_7__5_n_0),
        .I2(derivative1__9_n_7),
        .O(derivative1_i_3__16_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__160
       (.I0(derivative1__287[12]),
        .I1(derivative1_i_7__5_n_0),
        .I2(derivative1__171_n_7),
        .O(derivative1_i_3__160_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__161
       (.I0(derivative1__287[12]),
        .I1(derivative1_i_7__4_n_0),
        .I2(derivative1__172_n_7),
        .O(derivative1_i_3__161_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__162
       (.I0(derivative1__287[12]),
        .I1(derivative1_i_7__3_n_0),
        .I2(derivative1__173_n_7),
        .O(derivative1_i_3__162_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__163
       (.I0(derivative1__287[12]),
        .I1(derivative1_i_7__2_n_0),
        .I2(derivative1__174_n_7),
        .O(derivative1_i_3__163_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__164
       (.I0(derivative1__287[12]),
        .I1(derivative1_i_7__1_n_0),
        .I2(derivative1__175_n_7),
        .O(derivative1_i_3__164_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__165
       (.I0(derivative1__287[12]),
        .I1(derivative1_i_7__0_n_0),
        .I2(derivative1__176_n_7),
        .O(derivative1_i_3__165_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__166
       (.I0(derivative1__287[12]),
        .I1(derivative1__15_1),
        .I2(derivative1__177_n_7),
        .O(derivative1_i_3__166_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__167
       (.I0(derivative1__287[11]),
        .I1(derivative1_i_6__6_n_0),
        .I2(derivative1__179_n_6),
        .O(derivative1_i_3__167_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__168
       (.I0(derivative1__287[11]),
        .I1(derivative1_i_7__5_n_0),
        .I2(derivative1__180_n_7),
        .O(derivative1_i_3__168_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__169
       (.I0(derivative1__287[11]),
        .I1(derivative1_i_7__4_n_0),
        .I2(derivative1__181_n_7),
        .O(derivative1_i_3__169_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__17
       (.I0(derivative1__287[30]),
        .I1(derivative1_i_7__4_n_0),
        .I2(derivative1__10_n_7),
        .O(derivative1_i_3__17_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__170
       (.I0(derivative1__287[11]),
        .I1(derivative1_i_7__3_n_0),
        .I2(derivative1__182_n_7),
        .O(derivative1_i_3__170_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__171
       (.I0(derivative1__287[11]),
        .I1(derivative1_i_7__2_n_0),
        .I2(derivative1__183_n_7),
        .O(derivative1_i_3__171_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__172
       (.I0(derivative1__287[11]),
        .I1(derivative1_i_7__1_n_0),
        .I2(derivative1__184_n_7),
        .O(derivative1_i_3__172_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__173
       (.I0(derivative1__287[11]),
        .I1(derivative1_i_7__0_n_0),
        .I2(derivative1__185_n_7),
        .O(derivative1_i_3__173_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__174
       (.I0(derivative1__287[11]),
        .I1(derivative1__15_1),
        .I2(derivative1__186_n_7),
        .O(derivative1_i_3__174_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__175
       (.I0(derivative1__287[10]),
        .I1(derivative1_i_6__6_n_0),
        .I2(derivative1__188_n_6),
        .O(derivative1_i_3__175_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__176
       (.I0(derivative1__287[10]),
        .I1(derivative1_i_7__5_n_0),
        .I2(derivative1__189_n_7),
        .O(derivative1_i_3__176_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__177
       (.I0(derivative1__287[10]),
        .I1(derivative1_i_7__4_n_0),
        .I2(derivative1__190_n_7),
        .O(derivative1_i_3__177_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__178
       (.I0(derivative1__287[10]),
        .I1(derivative1_i_7__3_n_0),
        .I2(derivative1__191_n_7),
        .O(derivative1_i_3__178_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__179
       (.I0(derivative1__287[10]),
        .I1(derivative1_i_7__2_n_0),
        .I2(derivative1__192_n_7),
        .O(derivative1_i_3__179_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__18
       (.I0(derivative1__287[30]),
        .I1(derivative1_i_7__3_n_0),
        .I2(derivative1__11_n_7),
        .O(derivative1_i_3__18_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__180
       (.I0(derivative1__287[10]),
        .I1(derivative1_i_7__1_n_0),
        .I2(derivative1__193_n_7),
        .O(derivative1_i_3__180_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__181
       (.I0(derivative1__287[10]),
        .I1(derivative1_i_7__0_n_0),
        .I2(derivative1__194_n_7),
        .O(derivative1_i_3__181_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__182
       (.I0(derivative1__287[10]),
        .I1(derivative1__15_1),
        .I2(derivative1__195_n_7),
        .O(derivative1_i_3__182_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__183
       (.I0(derivative1__287[9]),
        .I1(derivative1_i_6__6_n_0),
        .I2(derivative1__197_n_6),
        .O(derivative1_i_3__183_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__184
       (.I0(derivative1__287[9]),
        .I1(derivative1_i_7__5_n_0),
        .I2(derivative1__198_n_7),
        .O(derivative1_i_3__184_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__185
       (.I0(derivative1__287[9]),
        .I1(derivative1_i_7__4_n_0),
        .I2(derivative1__199_n_7),
        .O(derivative1_i_3__185_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__186
       (.I0(derivative1__287[9]),
        .I1(derivative1_i_7__3_n_0),
        .I2(derivative1__200_n_7),
        .O(derivative1_i_3__186_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__187
       (.I0(derivative1__287[9]),
        .I1(derivative1_i_7__2_n_0),
        .I2(derivative1__201_n_7),
        .O(derivative1_i_3__187_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__188
       (.I0(derivative1__287[9]),
        .I1(derivative1_i_7__1_n_0),
        .I2(derivative1__202_n_7),
        .O(derivative1_i_3__188_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__189
       (.I0(derivative1__287[9]),
        .I1(derivative1_i_7__0_n_0),
        .I2(derivative1__203_n_7),
        .O(derivative1_i_3__189_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__19
       (.I0(derivative1__287[30]),
        .I1(derivative1_i_7__2_n_0),
        .I2(derivative1__12_n_7),
        .O(derivative1_i_3__19_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__190
       (.I0(derivative1__287[9]),
        .I1(derivative1__15_1),
        .I2(derivative1__204_n_7),
        .O(derivative1_i_3__190_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__191
       (.I0(derivative1__287[8]),
        .I1(derivative1_i_6__6_n_0),
        .I2(derivative1__206_n_6),
        .O(derivative1_i_3__191_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__192
       (.I0(derivative1__287[8]),
        .I1(derivative1_i_7__5_n_0),
        .I2(derivative1__207_n_7),
        .O(derivative1_i_3__192_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__193
       (.I0(derivative1__287[8]),
        .I1(derivative1_i_7__4_n_0),
        .I2(derivative1__208_n_7),
        .O(derivative1_i_3__193_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__194
       (.I0(derivative1__287[8]),
        .I1(derivative1_i_7__3_n_0),
        .I2(derivative1__209_n_7),
        .O(derivative1_i_3__194_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__195
       (.I0(derivative1__287[8]),
        .I1(derivative1_i_7__2_n_0),
        .I2(derivative1__210_n_7),
        .O(derivative1_i_3__195_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__196
       (.I0(derivative1__287[8]),
        .I1(derivative1_i_7__1_n_0),
        .I2(derivative1__211_n_7),
        .O(derivative1_i_3__196_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__197
       (.I0(derivative1__287[8]),
        .I1(derivative1_i_7__0_n_0),
        .I2(derivative1__212_n_7),
        .O(derivative1_i_3__197_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__198
       (.I0(derivative1__287[8]),
        .I1(derivative1__15_1),
        .I2(derivative1__213_n_7),
        .O(derivative1_i_3__198_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__199
       (.I0(derivative1__287[7]),
        .I1(derivative1_i_6__6_n_0),
        .I2(derivative1__215_n_6),
        .O(derivative1_i_3__199_n_0));
  LUT6 #(
    .INIT(64'h04BF04BF048C37BF)) 
    derivative1_i_3__2
       (.I0(\timestamp_new_0[30] [3]),
        .I1(CO),
        .I2(dt00_in[13]),
        .I3(derivative1_i_9__2_n_7),
        .I4(integral1_i_25_0[0]),
        .I5(integral1__1_i_22_0[2]),
        .O(derivative1_i_3__2_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__20
       (.I0(derivative1__287[30]),
        .I1(derivative1_i_7__1_n_0),
        .I2(derivative1__13_n_7),
        .O(derivative1_i_3__20_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__200
       (.I0(derivative1__287[7]),
        .I1(derivative1_i_7__5_n_0),
        .I2(derivative1__216_n_7),
        .O(derivative1_i_3__200_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__201
       (.I0(derivative1__287[7]),
        .I1(derivative1_i_7__4_n_0),
        .I2(derivative1__217_n_7),
        .O(derivative1_i_3__201_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__202
       (.I0(derivative1__287[7]),
        .I1(derivative1_i_7__3_n_0),
        .I2(derivative1__218_n_7),
        .O(derivative1_i_3__202_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__203
       (.I0(derivative1__287[7]),
        .I1(derivative1_i_7__2_n_0),
        .I2(derivative1__219_n_7),
        .O(derivative1_i_3__203_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__204
       (.I0(derivative1__287[7]),
        .I1(derivative1_i_7__1_n_0),
        .I2(derivative1__220_n_7),
        .O(derivative1_i_3__204_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__205
       (.I0(derivative1__287[7]),
        .I1(derivative1_i_7__0_n_0),
        .I2(derivative1__221_n_7),
        .O(derivative1_i_3__205_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__206
       (.I0(derivative1__287[7]),
        .I1(derivative1__15_1),
        .I2(derivative1__222_n_7),
        .O(derivative1_i_3__206_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__207
       (.I0(derivative1__287[6]),
        .I1(derivative1_i_6__6_n_0),
        .I2(derivative1__224_n_6),
        .O(derivative1_i_3__207_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__208
       (.I0(derivative1__287[6]),
        .I1(derivative1_i_7__5_n_0),
        .I2(derivative1__225_n_7),
        .O(derivative1_i_3__208_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__209
       (.I0(derivative1__287[6]),
        .I1(derivative1_i_7__4_n_0),
        .I2(derivative1__226_n_7),
        .O(derivative1_i_3__209_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__21
       (.I0(derivative1__287[30]),
        .I1(derivative1_i_7__0_n_0),
        .I2(derivative1__14_n_7),
        .O(derivative1_i_3__21_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__210
       (.I0(derivative1__287[6]),
        .I1(derivative1_i_7__3_n_0),
        .I2(derivative1__227_n_7),
        .O(derivative1_i_3__210_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__211
       (.I0(derivative1__287[6]),
        .I1(derivative1_i_7__2_n_0),
        .I2(derivative1__228_n_7),
        .O(derivative1_i_3__211_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__212
       (.I0(derivative1__287[6]),
        .I1(derivative1_i_7__1_n_0),
        .I2(derivative1__229_n_7),
        .O(derivative1_i_3__212_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__213
       (.I0(derivative1__287[6]),
        .I1(derivative1_i_7__0_n_0),
        .I2(derivative1__230_n_7),
        .O(derivative1_i_3__213_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__214
       (.I0(derivative1__287[6]),
        .I1(derivative1__15_1),
        .I2(derivative1__231_n_7),
        .O(derivative1_i_3__214_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__215
       (.I0(derivative1__287[5]),
        .I1(derivative1_i_6__6_n_0),
        .I2(derivative1__233_n_6),
        .O(derivative1_i_3__215_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__216
       (.I0(derivative1__287[5]),
        .I1(derivative1_i_7__5_n_0),
        .I2(derivative1__234_n_7),
        .O(derivative1_i_3__216_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__217
       (.I0(derivative1__287[5]),
        .I1(derivative1_i_7__4_n_0),
        .I2(derivative1__235_n_7),
        .O(derivative1_i_3__217_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__218
       (.I0(derivative1__287[5]),
        .I1(derivative1_i_7__3_n_0),
        .I2(derivative1__236_n_7),
        .O(derivative1_i_3__218_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__219
       (.I0(derivative1__287[5]),
        .I1(derivative1_i_7__2_n_0),
        .I2(derivative1__237_n_7),
        .O(derivative1_i_3__219_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__22
       (.I0(derivative1__287[30]),
        .I1(derivative1__15_1),
        .I2(derivative1__15_n_7),
        .O(derivative1_i_3__22_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__220
       (.I0(derivative1__287[5]),
        .I1(derivative1_i_7__1_n_0),
        .I2(derivative1__238_n_7),
        .O(derivative1_i_3__220_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__221
       (.I0(derivative1__287[5]),
        .I1(derivative1_i_7__0_n_0),
        .I2(derivative1__239_n_7),
        .O(derivative1_i_3__221_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__222
       (.I0(derivative1__287[5]),
        .I1(derivative1__15_1),
        .I2(derivative1__240_n_7),
        .O(derivative1_i_3__222_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__223
       (.I0(derivative1__287[4]),
        .I1(derivative1_i_6__6_n_0),
        .I2(derivative1__242_n_6),
        .O(derivative1_i_3__223_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__224
       (.I0(derivative1__287[4]),
        .I1(derivative1_i_7__5_n_0),
        .I2(derivative1__243_n_7),
        .O(derivative1_i_3__224_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__225
       (.I0(derivative1__287[4]),
        .I1(derivative1_i_7__4_n_0),
        .I2(derivative1__244_n_7),
        .O(derivative1_i_3__225_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__226
       (.I0(derivative1__287[4]),
        .I1(derivative1_i_7__3_n_0),
        .I2(derivative1__245_n_7),
        .O(derivative1_i_3__226_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__227
       (.I0(derivative1__287[4]),
        .I1(derivative1_i_7__2_n_0),
        .I2(derivative1__246_n_7),
        .O(derivative1_i_3__227_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__228
       (.I0(derivative1__287[4]),
        .I1(derivative1_i_7__1_n_0),
        .I2(derivative1__247_n_7),
        .O(derivative1_i_3__228_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__229
       (.I0(derivative1__287[4]),
        .I1(derivative1_i_7__0_n_0),
        .I2(derivative1__248_n_7),
        .O(derivative1_i_3__229_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__23
       (.I0(derivative1__287[29]),
        .I1(derivative1_i_6__6_n_0),
        .I2(derivative1__17_n_6),
        .O(derivative1_i_3__23_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__230
       (.I0(derivative1__287[4]),
        .I1(derivative1__15_1),
        .I2(derivative1__249_n_7),
        .O(derivative1_i_3__230_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__231
       (.I0(derivative1__287[3]),
        .I1(derivative1_i_6__6_n_0),
        .I2(derivative1__251_n_6),
        .O(derivative1_i_3__231_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__232
       (.I0(derivative1__287[3]),
        .I1(derivative1_i_7__5_n_0),
        .I2(derivative1__252_n_7),
        .O(derivative1_i_3__232_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__233
       (.I0(derivative1__287[3]),
        .I1(derivative1_i_7__4_n_0),
        .I2(derivative1__253_n_7),
        .O(derivative1_i_3__233_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__234
       (.I0(derivative1__287[3]),
        .I1(derivative1_i_7__3_n_0),
        .I2(derivative1__254_n_7),
        .O(derivative1_i_3__234_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__235
       (.I0(derivative1__287[3]),
        .I1(derivative1_i_7__2_n_0),
        .I2(derivative1__255_n_7),
        .O(derivative1_i_3__235_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__236
       (.I0(derivative1__287[3]),
        .I1(derivative1_i_7__1_n_0),
        .I2(derivative1__256_n_7),
        .O(derivative1_i_3__236_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__237
       (.I0(derivative1__287[3]),
        .I1(derivative1_i_7__0_n_0),
        .I2(derivative1__257_n_7),
        .O(derivative1_i_3__237_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__238
       (.I0(derivative1__287[3]),
        .I1(derivative1__15_1),
        .I2(derivative1__258_n_7),
        .O(derivative1_i_3__238_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__239
       (.I0(derivative1__287[2]),
        .I1(derivative1_i_6__6_n_0),
        .I2(derivative1__260_n_6),
        .O(derivative1_i_3__239_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__24
       (.I0(derivative1__287[29]),
        .I1(derivative1_i_7__5_n_0),
        .I2(derivative1__18_n_7),
        .O(derivative1_i_3__24_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__240
       (.I0(derivative1__287[2]),
        .I1(derivative1_i_7__5_n_0),
        .I2(derivative1__261_n_7),
        .O(derivative1_i_3__240_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__241
       (.I0(derivative1__287[2]),
        .I1(derivative1_i_7__4_n_0),
        .I2(derivative1__262_n_7),
        .O(derivative1_i_3__241_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__242
       (.I0(derivative1__287[2]),
        .I1(derivative1_i_7__3_n_0),
        .I2(derivative1__263_n_7),
        .O(derivative1_i_3__242_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__243
       (.I0(derivative1__287[2]),
        .I1(derivative1_i_7__2_n_0),
        .I2(derivative1__264_n_7),
        .O(derivative1_i_3__243_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__244
       (.I0(derivative1__287[2]),
        .I1(derivative1_i_7__1_n_0),
        .I2(derivative1__265_n_7),
        .O(derivative1_i_3__244_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__245
       (.I0(derivative1__287[2]),
        .I1(derivative1_i_7__0_n_0),
        .I2(derivative1__266_n_7),
        .O(derivative1_i_3__245_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__246
       (.I0(derivative1__287[2]),
        .I1(derivative1__15_1),
        .I2(derivative1__267_n_7),
        .O(derivative1_i_3__246_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__247
       (.I0(derivative1__287[1]),
        .I1(derivative1_i_6__6_n_0),
        .I2(derivative1__269_n_6),
        .O(derivative1_i_3__247_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__248
       (.I0(derivative1__287[1]),
        .I1(derivative1_i_6__5_n_0),
        .I2(derivative1__270_n_6),
        .O(derivative1_i_3__248_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__249
       (.I0(derivative1__287[1]),
        .I1(derivative1_i_6__4_n_0),
        .I2(derivative1__271_n_6),
        .O(derivative1_i_3__249_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__25
       (.I0(derivative1__287[29]),
        .I1(derivative1_i_7__4_n_0),
        .I2(derivative1__19_n_7),
        .O(derivative1_i_3__25_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__250
       (.I0(derivative1__287[1]),
        .I1(derivative1_i_6__3_n_0),
        .I2(derivative1__272_n_6),
        .O(derivative1_i_3__250_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__251
       (.I0(derivative1__287[1]),
        .I1(derivative1_i_6__2_n_0),
        .I2(derivative1__273_n_6),
        .O(derivative1_i_3__251_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__252
       (.I0(derivative1__287[1]),
        .I1(derivative1_i_6__1_n_0),
        .I2(derivative1__274_n_6),
        .O(derivative1_i_3__252_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__253
       (.I0(derivative1__287[1]),
        .I1(derivative1_i_6__0_n_0),
        .I2(derivative1__275_n_6),
        .O(derivative1_i_3__253_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__254
       (.I0(derivative1__287[1]),
        .I1(derivative1__15_2),
        .I2(derivative1__276_n_6),
        .O(derivative1_i_3__254_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__26
       (.I0(derivative1__287[29]),
        .I1(derivative1_i_7__3_n_0),
        .I2(derivative1__20_n_7),
        .O(derivative1_i_3__26_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__27
       (.I0(derivative1__287[29]),
        .I1(derivative1_i_7__2_n_0),
        .I2(derivative1__21_n_7),
        .O(derivative1_i_3__27_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__28
       (.I0(derivative1__287[29]),
        .I1(derivative1_i_7__1_n_0),
        .I2(derivative1__22_n_7),
        .O(derivative1_i_3__28_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__29
       (.I0(derivative1__287[29]),
        .I1(derivative1_i_7__0_n_0),
        .I2(derivative1__23_n_7),
        .O(derivative1_i_3__29_n_0));
  LUT6 #(
    .INIT(64'h04BF04BF048C37BF)) 
    derivative1_i_3__3
       (.I0(\timestamp_new_0[30] [3]),
        .I1(CO),
        .I2(dt00_in[17]),
        .I3(derivative1_i_9__3_n_7),
        .I4(integral1__1_i_34_0[0]),
        .I5(integral1__1_i_22_0[2]),
        .O(derivative1_i_3__3_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__30
       (.I0(derivative1__287[29]),
        .I1(derivative1__15_1),
        .I2(derivative1__24_n_7),
        .O(derivative1_i_3__30_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__31
       (.I0(derivative1__287[28]),
        .I1(derivative1_i_6__6_n_0),
        .I2(derivative1__26_n_6),
        .O(derivative1_i_3__31_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__32
       (.I0(derivative1__287[28]),
        .I1(derivative1_i_7__5_n_0),
        .I2(derivative1__27_n_7),
        .O(derivative1_i_3__32_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__33
       (.I0(derivative1__287[28]),
        .I1(derivative1_i_7__4_n_0),
        .I2(derivative1__28_n_7),
        .O(derivative1_i_3__33_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__34
       (.I0(derivative1__287[28]),
        .I1(derivative1_i_7__3_n_0),
        .I2(derivative1__29_n_7),
        .O(derivative1_i_3__34_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__35
       (.I0(derivative1__287[28]),
        .I1(derivative1_i_7__2_n_0),
        .I2(derivative1__30_n_7),
        .O(derivative1_i_3__35_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__36
       (.I0(derivative1__287[28]),
        .I1(derivative1_i_7__1_n_0),
        .I2(derivative1__31_n_7),
        .O(derivative1_i_3__36_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__37
       (.I0(derivative1__287[28]),
        .I1(derivative1_i_7__0_n_0),
        .I2(derivative1__32_n_7),
        .O(derivative1_i_3__37_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__38
       (.I0(derivative1__287[28]),
        .I1(derivative1__15_1),
        .I2(derivative1__33_n_7),
        .O(derivative1_i_3__38_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__39
       (.I0(derivative1__287[27]),
        .I1(derivative1_i_6__6_n_0),
        .I2(derivative1__35_n_6),
        .O(derivative1_i_3__39_n_0));
  LUT6 #(
    .INIT(64'h04BF04BF048C37BF)) 
    derivative1_i_3__4
       (.I0(\timestamp_new_0[30] [3]),
        .I1(CO),
        .I2(dt00_in[21]),
        .I3(derivative1_i_9__4_n_7),
        .I4(integral1__1_i_30_0[0]),
        .I5(integral1__1_i_22_0[2]),
        .O(derivative1_i_3__4_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__40
       (.I0(derivative1__287[27]),
        .I1(derivative1_i_7__5_n_0),
        .I2(derivative1__36_n_7),
        .O(derivative1_i_3__40_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__41
       (.I0(derivative1__287[27]),
        .I1(derivative1_i_7__4_n_0),
        .I2(derivative1__37_n_7),
        .O(derivative1_i_3__41_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__42
       (.I0(derivative1__287[27]),
        .I1(derivative1_i_7__3_n_0),
        .I2(derivative1__38_n_7),
        .O(derivative1_i_3__42_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__43
       (.I0(derivative1__287[27]),
        .I1(derivative1_i_7__2_n_0),
        .I2(derivative1__39_n_7),
        .O(derivative1_i_3__43_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__44
       (.I0(derivative1__287[27]),
        .I1(derivative1_i_7__1_n_0),
        .I2(derivative1__40_n_7),
        .O(derivative1_i_3__44_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__45
       (.I0(derivative1__287[27]),
        .I1(derivative1_i_7__0_n_0),
        .I2(derivative1__41_n_7),
        .O(derivative1_i_3__45_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__46
       (.I0(derivative1__287[27]),
        .I1(derivative1__15_1),
        .I2(derivative1__42_n_7),
        .O(derivative1_i_3__46_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__47
       (.I0(derivative1__287[26]),
        .I1(derivative1_i_6__6_n_0),
        .I2(derivative1__44_n_6),
        .O(derivative1_i_3__47_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__48
       (.I0(derivative1__287[26]),
        .I1(derivative1_i_7__5_n_0),
        .I2(derivative1__45_n_7),
        .O(derivative1_i_3__48_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__49
       (.I0(derivative1__287[26]),
        .I1(derivative1_i_7__4_n_0),
        .I2(derivative1__46_n_7),
        .O(derivative1_i_3__49_n_0));
  LUT6 #(
    .INIT(64'h04BF04BF048C37BF)) 
    derivative1_i_3__5
       (.I0(\timestamp_new_0[30] [3]),
        .I1(CO),
        .I2(dt00_in[25]),
        .I3(derivative1_i_9__5_n_7),
        .I4(dt0[0]),
        .I5(integral1__1_i_22_0[2]),
        .O(derivative1_i_3__5_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__50
       (.I0(derivative1__287[26]),
        .I1(derivative1_i_7__3_n_0),
        .I2(derivative1__47_n_7),
        .O(derivative1_i_3__50_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__51
       (.I0(derivative1__287[26]),
        .I1(derivative1_i_7__2_n_0),
        .I2(derivative1__48_n_7),
        .O(derivative1_i_3__51_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__52
       (.I0(derivative1__287[26]),
        .I1(derivative1_i_7__1_n_0),
        .I2(derivative1__49_n_7),
        .O(derivative1_i_3__52_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__53
       (.I0(derivative1__287[26]),
        .I1(derivative1_i_7__0_n_0),
        .I2(derivative1__50_n_7),
        .O(derivative1_i_3__53_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__54
       (.I0(derivative1__287[26]),
        .I1(derivative1__15_1),
        .I2(derivative1__51_n_7),
        .O(derivative1_i_3__54_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__55
       (.I0(derivative1__287[25]),
        .I1(derivative1_i_6__6_n_0),
        .I2(derivative1__53_n_6),
        .O(derivative1_i_3__55_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__56
       (.I0(derivative1__287[25]),
        .I1(derivative1_i_7__5_n_0),
        .I2(derivative1__54_n_7),
        .O(derivative1_i_3__56_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__57
       (.I0(derivative1__287[25]),
        .I1(derivative1_i_7__4_n_0),
        .I2(derivative1__55_n_7),
        .O(derivative1_i_3__57_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__58
       (.I0(derivative1__287[25]),
        .I1(derivative1_i_7__3_n_0),
        .I2(derivative1__56_n_7),
        .O(derivative1_i_3__58_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__59
       (.I0(derivative1__287[25]),
        .I1(derivative1_i_7__2_n_0),
        .I2(derivative1__57_n_7),
        .O(derivative1_i_3__59_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__60
       (.I0(derivative1__287[25]),
        .I1(derivative1_i_7__1_n_0),
        .I2(derivative1__58_n_7),
        .O(derivative1_i_3__60_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__61
       (.I0(derivative1__287[25]),
        .I1(derivative1_i_7__0_n_0),
        .I2(derivative1__59_n_7),
        .O(derivative1_i_3__61_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__62
       (.I0(derivative1__287[25]),
        .I1(derivative1__15_1),
        .I2(derivative1__60_n_7),
        .O(derivative1_i_3__62_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__63
       (.I0(derivative1__287[24]),
        .I1(derivative1_i_6__6_n_0),
        .I2(derivative1__62_n_6),
        .O(derivative1_i_3__63_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__64
       (.I0(derivative1__287[24]),
        .I1(derivative1_i_7__5_n_0),
        .I2(derivative1__63_n_7),
        .O(derivative1_i_3__64_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__65
       (.I0(derivative1__287[24]),
        .I1(derivative1_i_7__4_n_0),
        .I2(derivative1__64_n_7),
        .O(derivative1_i_3__65_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__66
       (.I0(derivative1__287[24]),
        .I1(derivative1_i_7__3_n_0),
        .I2(derivative1__65_n_7),
        .O(derivative1_i_3__66_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__67
       (.I0(derivative1__287[24]),
        .I1(derivative1_i_7__2_n_0),
        .I2(derivative1__66_n_7),
        .O(derivative1_i_3__67_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__68
       (.I0(derivative1__287[24]),
        .I1(derivative1_i_7__1_n_0),
        .I2(derivative1__67_n_7),
        .O(derivative1_i_3__68_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__69
       (.I0(derivative1__287[24]),
        .I1(derivative1_i_7__0_n_0),
        .I2(derivative1__68_n_7),
        .O(derivative1_i_3__69_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__7
       (.I0(derivative1__287[31]),
        .I1(derivative1_i_6__6_n_0),
        .I2(derivative1_n_7),
        .O(derivative1_i_3__7_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__70
       (.I0(derivative1__287[24]),
        .I1(derivative1__15_1),
        .I2(derivative1__69_n_7),
        .O(derivative1_i_3__70_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__71
       (.I0(derivative1__287[23]),
        .I1(derivative1_i_6__6_n_0),
        .I2(derivative1__71_n_6),
        .O(derivative1_i_3__71_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__72
       (.I0(derivative1__287[23]),
        .I1(derivative1_i_7__5_n_0),
        .I2(derivative1__72_n_7),
        .O(derivative1_i_3__72_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__73
       (.I0(derivative1__287[23]),
        .I1(derivative1_i_7__4_n_0),
        .I2(derivative1__73_n_7),
        .O(derivative1_i_3__73_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__74
       (.I0(derivative1__287[23]),
        .I1(derivative1_i_7__3_n_0),
        .I2(derivative1__74_n_7),
        .O(derivative1_i_3__74_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__75
       (.I0(derivative1__287[23]),
        .I1(derivative1_i_7__2_n_0),
        .I2(derivative1__75_n_7),
        .O(derivative1_i_3__75_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__76
       (.I0(derivative1__287[23]),
        .I1(derivative1_i_7__1_n_0),
        .I2(derivative1__76_n_7),
        .O(derivative1_i_3__76_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__77
       (.I0(derivative1__287[23]),
        .I1(derivative1_i_7__0_n_0),
        .I2(derivative1__77_n_7),
        .O(derivative1_i_3__77_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__78
       (.I0(derivative1__287[23]),
        .I1(derivative1__15_1),
        .I2(derivative1__78_n_7),
        .O(derivative1_i_3__78_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__79
       (.I0(derivative1__287[22]),
        .I1(derivative1_i_6__6_n_0),
        .I2(derivative1__80_n_6),
        .O(derivative1_i_3__79_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__8
       (.I0(derivative1__287[31]),
        .I1(derivative1_i_7__5_n_0),
        .I2(derivative1_n_4),
        .O(derivative1_i_3__8_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__80
       (.I0(derivative1__287[22]),
        .I1(derivative1_i_7__5_n_0),
        .I2(derivative1__81_n_7),
        .O(derivative1_i_3__80_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__81
       (.I0(derivative1__287[22]),
        .I1(derivative1_i_7__4_n_0),
        .I2(derivative1__82_n_7),
        .O(derivative1_i_3__81_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__82
       (.I0(derivative1__287[22]),
        .I1(derivative1_i_7__3_n_0),
        .I2(derivative1__83_n_7),
        .O(derivative1_i_3__82_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__83
       (.I0(derivative1__287[22]),
        .I1(derivative1_i_7__2_n_0),
        .I2(derivative1__84_n_7),
        .O(derivative1_i_3__83_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__84
       (.I0(derivative1__287[22]),
        .I1(derivative1_i_7__1_n_0),
        .I2(derivative1__85_n_7),
        .O(derivative1_i_3__84_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__85
       (.I0(derivative1__287[22]),
        .I1(derivative1_i_7__0_n_0),
        .I2(derivative1__86_n_7),
        .O(derivative1_i_3__85_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__86
       (.I0(derivative1__287[22]),
        .I1(derivative1__15_1),
        .I2(derivative1__87_n_7),
        .O(derivative1_i_3__86_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__87
       (.I0(derivative1__287[21]),
        .I1(derivative1_i_6__6_n_0),
        .I2(derivative1__89_n_6),
        .O(derivative1_i_3__87_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__88
       (.I0(derivative1__287[21]),
        .I1(derivative1_i_7__5_n_0),
        .I2(derivative1__90_n_7),
        .O(derivative1_i_3__88_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__89
       (.I0(derivative1__287[21]),
        .I1(derivative1_i_7__4_n_0),
        .I2(derivative1__91_n_7),
        .O(derivative1_i_3__89_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__9
       (.I0(derivative1__287[31]),
        .I1(derivative1_i_7__4_n_0),
        .I2(derivative1__0_n_4),
        .O(derivative1_i_3__9_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__90
       (.I0(derivative1__287[21]),
        .I1(derivative1_i_7__3_n_0),
        .I2(derivative1__92_n_7),
        .O(derivative1_i_3__90_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__91
       (.I0(derivative1__287[21]),
        .I1(derivative1_i_7__2_n_0),
        .I2(derivative1__93_n_7),
        .O(derivative1_i_3__91_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__92
       (.I0(derivative1__287[21]),
        .I1(derivative1_i_7__1_n_0),
        .I2(derivative1__94_n_7),
        .O(derivative1_i_3__92_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__93
       (.I0(derivative1__287[21]),
        .I1(derivative1_i_7__0_n_0),
        .I2(derivative1__95_n_7),
        .O(derivative1_i_3__93_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__94
       (.I0(derivative1__287[21]),
        .I1(derivative1__15_1),
        .I2(derivative1__96_n_7),
        .O(derivative1_i_3__94_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__95
       (.I0(derivative1__287[20]),
        .I1(derivative1_i_6__6_n_0),
        .I2(derivative1__98_n_6),
        .O(derivative1_i_3__95_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__96
       (.I0(derivative1__287[20]),
        .I1(derivative1_i_7__5_n_0),
        .I2(derivative1__99_n_7),
        .O(derivative1_i_3__96_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__97
       (.I0(derivative1__287[20]),
        .I1(derivative1_i_7__4_n_0),
        .I2(derivative1__100_n_7),
        .O(derivative1_i_3__97_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__98
       (.I0(derivative1__287[20]),
        .I1(derivative1_i_7__3_n_0),
        .I2(derivative1__101_n_7),
        .O(derivative1_i_3__98_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_3__99
       (.I0(derivative1__287[20]),
        .I1(derivative1_i_7__2_n_0),
        .I2(derivative1__102_n_7),
        .O(derivative1_i_3__99_n_0));
  LUT6 #(
    .INIT(64'h04BF04BF048C37BF)) 
    derivative1_i_4
       (.I0(\timestamp_new_0[30] [3]),
        .I1(CO),
        .I2(dt00_in[4]),
        .I3(derivative1_i_9_n_4),
        .I4(integral1_i_38_0[3]),
        .I5(integral1__1_i_22_0[2]),
        .O(derivative1_i_4_n_0));
  LUT6 #(
    .INIT(64'h04BF04BF048C37BF)) 
    derivative1_i_4__0
       (.I0(\timestamp_new_0[30] [3]),
        .I1(CO),
        .I2(dt00_in[8]),
        .I3(derivative1_i_9__0_n_4),
        .I4(integral1_i_33_0[3]),
        .I5(integral1__1_i_22_0[2]),
        .O(derivative1_i_4__0_n_0));
  LUT6 #(
    .INIT(64'h04BF04BF048C37BF)) 
    derivative1_i_4__1
       (.I0(\timestamp_new_0[30] [3]),
        .I1(CO),
        .I2(dt00_in[12]),
        .I3(derivative1_i_9__1_n_4),
        .I4(integral1_i_29_0[3]),
        .I5(integral1__1_i_22_0[2]),
        .O(derivative1_i_4__1_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__10
       (.I0(derivative1__287[31]),
        .I1(derivative1_i_8__3_n_0),
        .I2(derivative1__1_n_5),
        .O(derivative1_i_4__10_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__100
       (.I0(derivative1__287[18]),
        .I1(derivative1_i_8__4_n_0),
        .I2(derivative1__117_n_4),
        .O(derivative1_i_4__100_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__101
       (.I0(derivative1__287[18]),
        .I1(derivative1_i_8__3_n_0),
        .I2(derivative1__118_n_4),
        .O(derivative1_i_4__101_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__102
       (.I0(derivative1__287[18]),
        .I1(derivative1_i_8__2_n_0),
        .I2(derivative1__119_n_4),
        .O(derivative1_i_4__102_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__103
       (.I0(derivative1__287[18]),
        .I1(derivative1_i_8__1_n_0),
        .I2(derivative1__120_n_4),
        .O(derivative1_i_4__103_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__104
       (.I0(derivative1__287[18]),
        .I1(derivative1_i_8__0_n_0),
        .I2(derivative1__121_n_4),
        .O(derivative1_i_4__104_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__105
       (.I0(derivative1__287[18]),
        .I1(derivative1_i_8_n_0),
        .I2(derivative1__122_n_4),
        .O(derivative1_i_4__105_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__106
       (.I0(derivative1__287[17]),
        .I1(derivative1_i_8__5_n_0),
        .I2(derivative1__125_n_4),
        .O(derivative1_i_4__106_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__107
       (.I0(derivative1__287[17]),
        .I1(derivative1_i_8__4_n_0),
        .I2(derivative1__126_n_4),
        .O(derivative1_i_4__107_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__108
       (.I0(derivative1__287[17]),
        .I1(derivative1_i_8__3_n_0),
        .I2(derivative1__127_n_4),
        .O(derivative1_i_4__108_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__109
       (.I0(derivative1__287[17]),
        .I1(derivative1_i_8__2_n_0),
        .I2(derivative1__128_n_4),
        .O(derivative1_i_4__109_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__11
       (.I0(derivative1__287[31]),
        .I1(derivative1_i_8__2_n_0),
        .I2(derivative1__2_n_5),
        .O(derivative1_i_4__11_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__110
       (.I0(derivative1__287[17]),
        .I1(derivative1_i_8__1_n_0),
        .I2(derivative1__129_n_4),
        .O(derivative1_i_4__110_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__111
       (.I0(derivative1__287[17]),
        .I1(derivative1_i_8__0_n_0),
        .I2(derivative1__130_n_4),
        .O(derivative1_i_4__111_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__112
       (.I0(derivative1__287[17]),
        .I1(derivative1_i_8_n_0),
        .I2(derivative1__131_n_4),
        .O(derivative1_i_4__112_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__113
       (.I0(derivative1__287[16]),
        .I1(derivative1_i_8__5_n_0),
        .I2(derivative1__134_n_4),
        .O(derivative1_i_4__113_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__114
       (.I0(derivative1__287[16]),
        .I1(derivative1_i_8__4_n_0),
        .I2(derivative1__135_n_4),
        .O(derivative1_i_4__114_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__115
       (.I0(derivative1__287[16]),
        .I1(derivative1_i_8__3_n_0),
        .I2(derivative1__136_n_4),
        .O(derivative1_i_4__115_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__116
       (.I0(derivative1__287[16]),
        .I1(derivative1_i_8__2_n_0),
        .I2(derivative1__137_n_4),
        .O(derivative1_i_4__116_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__117
       (.I0(derivative1__287[16]),
        .I1(derivative1_i_8__1_n_0),
        .I2(derivative1__138_n_4),
        .O(derivative1_i_4__117_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__118
       (.I0(derivative1__287[16]),
        .I1(derivative1_i_8__0_n_0),
        .I2(derivative1__139_n_4),
        .O(derivative1_i_4__118_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__119
       (.I0(derivative1__287[16]),
        .I1(derivative1_i_8_n_0),
        .I2(derivative1__140_n_4),
        .O(derivative1_i_4__119_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__12
       (.I0(derivative1__287[31]),
        .I1(derivative1_i_8__1_n_0),
        .I2(derivative1__3_n_5),
        .O(derivative1_i_4__12_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__120
       (.I0(derivative1__287[15]),
        .I1(derivative1_i_8__5_n_0),
        .I2(derivative1__143_n_4),
        .O(derivative1_i_4__120_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__121
       (.I0(derivative1__287[15]),
        .I1(derivative1_i_8__4_n_0),
        .I2(derivative1__144_n_4),
        .O(derivative1_i_4__121_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__122
       (.I0(derivative1__287[15]),
        .I1(derivative1_i_8__3_n_0),
        .I2(derivative1__145_n_4),
        .O(derivative1_i_4__122_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__123
       (.I0(derivative1__287[15]),
        .I1(derivative1_i_8__2_n_0),
        .I2(derivative1__146_n_4),
        .O(derivative1_i_4__123_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__124
       (.I0(derivative1__287[15]),
        .I1(derivative1_i_8__1_n_0),
        .I2(derivative1__147_n_4),
        .O(derivative1_i_4__124_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__125
       (.I0(derivative1__287[15]),
        .I1(derivative1_i_8__0_n_0),
        .I2(derivative1__148_n_4),
        .O(derivative1_i_4__125_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__126
       (.I0(derivative1__287[15]),
        .I1(derivative1_i_8_n_0),
        .I2(derivative1__149_n_4),
        .O(derivative1_i_4__126_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__127
       (.I0(derivative1__287[14]),
        .I1(derivative1_i_8__5_n_0),
        .I2(derivative1__152_n_4),
        .O(derivative1_i_4__127_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__128
       (.I0(derivative1__287[14]),
        .I1(derivative1_i_8__4_n_0),
        .I2(derivative1__153_n_4),
        .O(derivative1_i_4__128_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__129
       (.I0(derivative1__287[14]),
        .I1(derivative1_i_8__3_n_0),
        .I2(derivative1__154_n_4),
        .O(derivative1_i_4__129_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__13
       (.I0(derivative1__287[31]),
        .I1(derivative1_i_8__0_n_0),
        .I2(derivative1__4_n_5),
        .O(derivative1_i_4__13_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__130
       (.I0(derivative1__287[14]),
        .I1(derivative1_i_8__2_n_0),
        .I2(derivative1__155_n_4),
        .O(derivative1_i_4__130_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__131
       (.I0(derivative1__287[14]),
        .I1(derivative1_i_8__1_n_0),
        .I2(derivative1__156_n_4),
        .O(derivative1_i_4__131_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__132
       (.I0(derivative1__287[14]),
        .I1(derivative1_i_8__0_n_0),
        .I2(derivative1__157_n_4),
        .O(derivative1_i_4__132_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__133
       (.I0(derivative1__287[14]),
        .I1(derivative1_i_8_n_0),
        .I2(derivative1__158_n_4),
        .O(derivative1_i_4__133_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__134
       (.I0(derivative1__287[13]),
        .I1(derivative1_i_8__5_n_0),
        .I2(derivative1__161_n_4),
        .O(derivative1_i_4__134_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__135
       (.I0(derivative1__287[13]),
        .I1(derivative1_i_8__4_n_0),
        .I2(derivative1__162_n_4),
        .O(derivative1_i_4__135_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__136
       (.I0(derivative1__287[13]),
        .I1(derivative1_i_8__3_n_0),
        .I2(derivative1__163_n_4),
        .O(derivative1_i_4__136_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__137
       (.I0(derivative1__287[13]),
        .I1(derivative1_i_8__2_n_0),
        .I2(derivative1__164_n_4),
        .O(derivative1_i_4__137_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__138
       (.I0(derivative1__287[13]),
        .I1(derivative1_i_8__1_n_0),
        .I2(derivative1__165_n_4),
        .O(derivative1_i_4__138_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__139
       (.I0(derivative1__287[13]),
        .I1(derivative1_i_8__0_n_0),
        .I2(derivative1__166_n_4),
        .O(derivative1_i_4__139_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__14
       (.I0(derivative1__287[31]),
        .I1(derivative1_i_8_n_0),
        .I2(derivative1__5_n_5),
        .O(derivative1_i_4__14_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__140
       (.I0(derivative1__287[13]),
        .I1(derivative1_i_8_n_0),
        .I2(derivative1__167_n_4),
        .O(derivative1_i_4__140_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__141
       (.I0(derivative1__287[12]),
        .I1(derivative1_i_8__5_n_0),
        .I2(derivative1__170_n_4),
        .O(derivative1_i_4__141_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__142
       (.I0(derivative1__287[12]),
        .I1(derivative1_i_8__4_n_0),
        .I2(derivative1__171_n_4),
        .O(derivative1_i_4__142_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__143
       (.I0(derivative1__287[12]),
        .I1(derivative1_i_8__3_n_0),
        .I2(derivative1__172_n_4),
        .O(derivative1_i_4__143_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__144
       (.I0(derivative1__287[12]),
        .I1(derivative1_i_8__2_n_0),
        .I2(derivative1__173_n_4),
        .O(derivative1_i_4__144_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__145
       (.I0(derivative1__287[12]),
        .I1(derivative1_i_8__1_n_0),
        .I2(derivative1__174_n_4),
        .O(derivative1_i_4__145_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__146
       (.I0(derivative1__287[12]),
        .I1(derivative1_i_8__0_n_0),
        .I2(derivative1__175_n_4),
        .O(derivative1_i_4__146_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__147
       (.I0(derivative1__287[12]),
        .I1(derivative1_i_8_n_0),
        .I2(derivative1__176_n_4),
        .O(derivative1_i_4__147_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__148
       (.I0(derivative1__287[11]),
        .I1(derivative1_i_8__5_n_0),
        .I2(derivative1__179_n_4),
        .O(derivative1_i_4__148_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__149
       (.I0(derivative1__287[11]),
        .I1(derivative1_i_8__4_n_0),
        .I2(derivative1__180_n_4),
        .O(derivative1_i_4__149_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__15
       (.I0(derivative1__287[30]),
        .I1(derivative1_i_8__5_n_0),
        .I2(derivative1__8_n_4),
        .O(derivative1_i_4__15_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__150
       (.I0(derivative1__287[11]),
        .I1(derivative1_i_8__3_n_0),
        .I2(derivative1__181_n_4),
        .O(derivative1_i_4__150_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__151
       (.I0(derivative1__287[11]),
        .I1(derivative1_i_8__2_n_0),
        .I2(derivative1__182_n_4),
        .O(derivative1_i_4__151_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__152
       (.I0(derivative1__287[11]),
        .I1(derivative1_i_8__1_n_0),
        .I2(derivative1__183_n_4),
        .O(derivative1_i_4__152_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__153
       (.I0(derivative1__287[11]),
        .I1(derivative1_i_8__0_n_0),
        .I2(derivative1__184_n_4),
        .O(derivative1_i_4__153_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__154
       (.I0(derivative1__287[11]),
        .I1(derivative1_i_8_n_0),
        .I2(derivative1__185_n_4),
        .O(derivative1_i_4__154_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__155
       (.I0(derivative1__287[10]),
        .I1(derivative1_i_8__5_n_0),
        .I2(derivative1__188_n_4),
        .O(derivative1_i_4__155_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__156
       (.I0(derivative1__287[10]),
        .I1(derivative1_i_8__4_n_0),
        .I2(derivative1__189_n_4),
        .O(derivative1_i_4__156_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__157
       (.I0(derivative1__287[10]),
        .I1(derivative1_i_8__3_n_0),
        .I2(derivative1__190_n_4),
        .O(derivative1_i_4__157_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__158
       (.I0(derivative1__287[10]),
        .I1(derivative1_i_8__2_n_0),
        .I2(derivative1__191_n_4),
        .O(derivative1_i_4__158_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__159
       (.I0(derivative1__287[10]),
        .I1(derivative1_i_8__1_n_0),
        .I2(derivative1__192_n_4),
        .O(derivative1_i_4__159_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__16
       (.I0(derivative1__287[30]),
        .I1(derivative1_i_8__4_n_0),
        .I2(derivative1__9_n_4),
        .O(derivative1_i_4__16_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__160
       (.I0(derivative1__287[10]),
        .I1(derivative1_i_8__0_n_0),
        .I2(derivative1__193_n_4),
        .O(derivative1_i_4__160_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__161
       (.I0(derivative1__287[10]),
        .I1(derivative1_i_8_n_0),
        .I2(derivative1__194_n_4),
        .O(derivative1_i_4__161_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__162
       (.I0(derivative1__287[9]),
        .I1(derivative1_i_8__5_n_0),
        .I2(derivative1__197_n_4),
        .O(derivative1_i_4__162_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__163
       (.I0(derivative1__287[9]),
        .I1(derivative1_i_8__4_n_0),
        .I2(derivative1__198_n_4),
        .O(derivative1_i_4__163_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__164
       (.I0(derivative1__287[9]),
        .I1(derivative1_i_8__3_n_0),
        .I2(derivative1__199_n_4),
        .O(derivative1_i_4__164_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__165
       (.I0(derivative1__287[9]),
        .I1(derivative1_i_8__2_n_0),
        .I2(derivative1__200_n_4),
        .O(derivative1_i_4__165_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__166
       (.I0(derivative1__287[9]),
        .I1(derivative1_i_8__1_n_0),
        .I2(derivative1__201_n_4),
        .O(derivative1_i_4__166_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__167
       (.I0(derivative1__287[9]),
        .I1(derivative1_i_8__0_n_0),
        .I2(derivative1__202_n_4),
        .O(derivative1_i_4__167_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__168
       (.I0(derivative1__287[9]),
        .I1(derivative1_i_8_n_0),
        .I2(derivative1__203_n_4),
        .O(derivative1_i_4__168_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__169
       (.I0(derivative1__287[8]),
        .I1(derivative1_i_8__5_n_0),
        .I2(derivative1__206_n_4),
        .O(derivative1_i_4__169_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__17
       (.I0(derivative1__287[30]),
        .I1(derivative1_i_8__3_n_0),
        .I2(derivative1__10_n_4),
        .O(derivative1_i_4__17_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__170
       (.I0(derivative1__287[8]),
        .I1(derivative1_i_8__4_n_0),
        .I2(derivative1__207_n_4),
        .O(derivative1_i_4__170_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__171
       (.I0(derivative1__287[8]),
        .I1(derivative1_i_8__3_n_0),
        .I2(derivative1__208_n_4),
        .O(derivative1_i_4__171_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__172
       (.I0(derivative1__287[8]),
        .I1(derivative1_i_8__2_n_0),
        .I2(derivative1__209_n_4),
        .O(derivative1_i_4__172_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__173
       (.I0(derivative1__287[8]),
        .I1(derivative1_i_8__1_n_0),
        .I2(derivative1__210_n_4),
        .O(derivative1_i_4__173_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__174
       (.I0(derivative1__287[8]),
        .I1(derivative1_i_8__0_n_0),
        .I2(derivative1__211_n_4),
        .O(derivative1_i_4__174_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__175
       (.I0(derivative1__287[8]),
        .I1(derivative1_i_8_n_0),
        .I2(derivative1__212_n_4),
        .O(derivative1_i_4__175_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__176
       (.I0(derivative1__287[7]),
        .I1(derivative1_i_8__5_n_0),
        .I2(derivative1__215_n_4),
        .O(derivative1_i_4__176_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__177
       (.I0(derivative1__287[7]),
        .I1(derivative1_i_8__4_n_0),
        .I2(derivative1__216_n_4),
        .O(derivative1_i_4__177_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__178
       (.I0(derivative1__287[7]),
        .I1(derivative1_i_8__3_n_0),
        .I2(derivative1__217_n_4),
        .O(derivative1_i_4__178_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__179
       (.I0(derivative1__287[7]),
        .I1(derivative1_i_8__2_n_0),
        .I2(derivative1__218_n_4),
        .O(derivative1_i_4__179_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__18
       (.I0(derivative1__287[30]),
        .I1(derivative1_i_8__2_n_0),
        .I2(derivative1__11_n_4),
        .O(derivative1_i_4__18_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__180
       (.I0(derivative1__287[7]),
        .I1(derivative1_i_8__1_n_0),
        .I2(derivative1__219_n_4),
        .O(derivative1_i_4__180_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__181
       (.I0(derivative1__287[7]),
        .I1(derivative1_i_8__0_n_0),
        .I2(derivative1__220_n_4),
        .O(derivative1_i_4__181_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__182
       (.I0(derivative1__287[7]),
        .I1(derivative1_i_8_n_0),
        .I2(derivative1__221_n_4),
        .O(derivative1_i_4__182_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__183
       (.I0(derivative1__287[6]),
        .I1(derivative1_i_8__5_n_0),
        .I2(derivative1__224_n_4),
        .O(derivative1_i_4__183_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__184
       (.I0(derivative1__287[6]),
        .I1(derivative1_i_8__4_n_0),
        .I2(derivative1__225_n_4),
        .O(derivative1_i_4__184_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__185
       (.I0(derivative1__287[6]),
        .I1(derivative1_i_8__3_n_0),
        .I2(derivative1__226_n_4),
        .O(derivative1_i_4__185_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__186
       (.I0(derivative1__287[6]),
        .I1(derivative1_i_8__2_n_0),
        .I2(derivative1__227_n_4),
        .O(derivative1_i_4__186_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__187
       (.I0(derivative1__287[6]),
        .I1(derivative1_i_8__1_n_0),
        .I2(derivative1__228_n_4),
        .O(derivative1_i_4__187_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__188
       (.I0(derivative1__287[6]),
        .I1(derivative1_i_8__0_n_0),
        .I2(derivative1__229_n_4),
        .O(derivative1_i_4__188_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__189
       (.I0(derivative1__287[6]),
        .I1(derivative1_i_8_n_0),
        .I2(derivative1__230_n_4),
        .O(derivative1_i_4__189_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__19
       (.I0(derivative1__287[30]),
        .I1(derivative1_i_8__1_n_0),
        .I2(derivative1__12_n_4),
        .O(derivative1_i_4__19_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__190
       (.I0(derivative1__287[5]),
        .I1(derivative1_i_8__5_n_0),
        .I2(derivative1__233_n_4),
        .O(derivative1_i_4__190_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__191
       (.I0(derivative1__287[5]),
        .I1(derivative1_i_8__4_n_0),
        .I2(derivative1__234_n_4),
        .O(derivative1_i_4__191_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__192
       (.I0(derivative1__287[5]),
        .I1(derivative1_i_8__3_n_0),
        .I2(derivative1__235_n_4),
        .O(derivative1_i_4__192_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__193
       (.I0(derivative1__287[5]),
        .I1(derivative1_i_8__2_n_0),
        .I2(derivative1__236_n_4),
        .O(derivative1_i_4__193_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__194
       (.I0(derivative1__287[5]),
        .I1(derivative1_i_8__1_n_0),
        .I2(derivative1__237_n_4),
        .O(derivative1_i_4__194_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__195
       (.I0(derivative1__287[5]),
        .I1(derivative1_i_8__0_n_0),
        .I2(derivative1__238_n_4),
        .O(derivative1_i_4__195_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__196
       (.I0(derivative1__287[5]),
        .I1(derivative1_i_8_n_0),
        .I2(derivative1__239_n_4),
        .O(derivative1_i_4__196_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__197
       (.I0(derivative1__287[4]),
        .I1(derivative1_i_8__5_n_0),
        .I2(derivative1__242_n_4),
        .O(derivative1_i_4__197_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__198
       (.I0(derivative1__287[4]),
        .I1(derivative1_i_8__4_n_0),
        .I2(derivative1__243_n_4),
        .O(derivative1_i_4__198_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__199
       (.I0(derivative1__287[4]),
        .I1(derivative1_i_8__3_n_0),
        .I2(derivative1__244_n_4),
        .O(derivative1_i_4__199_n_0));
  LUT6 #(
    .INIT(64'h04BF04BF048C37BF)) 
    derivative1_i_4__2
       (.I0(\timestamp_new_0[30] [3]),
        .I1(CO),
        .I2(dt00_in[16]),
        .I3(derivative1_i_9__2_n_4),
        .I4(integral1_i_25_0[3]),
        .I5(integral1__1_i_22_0[2]),
        .O(derivative1_i_4__2_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__20
       (.I0(derivative1__287[30]),
        .I1(derivative1_i_8__0_n_0),
        .I2(derivative1__13_n_4),
        .O(derivative1_i_4__20_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__200
       (.I0(derivative1__287[4]),
        .I1(derivative1_i_8__2_n_0),
        .I2(derivative1__245_n_4),
        .O(derivative1_i_4__200_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__201
       (.I0(derivative1__287[4]),
        .I1(derivative1_i_8__1_n_0),
        .I2(derivative1__246_n_4),
        .O(derivative1_i_4__201_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__202
       (.I0(derivative1__287[4]),
        .I1(derivative1_i_8__0_n_0),
        .I2(derivative1__247_n_4),
        .O(derivative1_i_4__202_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__203
       (.I0(derivative1__287[4]),
        .I1(derivative1_i_8_n_0),
        .I2(derivative1__248_n_4),
        .O(derivative1_i_4__203_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__204
       (.I0(derivative1__287[3]),
        .I1(derivative1_i_8__5_n_0),
        .I2(derivative1__251_n_4),
        .O(derivative1_i_4__204_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__205
       (.I0(derivative1__287[3]),
        .I1(derivative1_i_8__4_n_0),
        .I2(derivative1__252_n_4),
        .O(derivative1_i_4__205_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__206
       (.I0(derivative1__287[3]),
        .I1(derivative1_i_8__3_n_0),
        .I2(derivative1__253_n_4),
        .O(derivative1_i_4__206_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__207
       (.I0(derivative1__287[3]),
        .I1(derivative1_i_8__2_n_0),
        .I2(derivative1__254_n_4),
        .O(derivative1_i_4__207_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__208
       (.I0(derivative1__287[3]),
        .I1(derivative1_i_8__1_n_0),
        .I2(derivative1__255_n_4),
        .O(derivative1_i_4__208_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__209
       (.I0(derivative1__287[3]),
        .I1(derivative1_i_8__0_n_0),
        .I2(derivative1__256_n_4),
        .O(derivative1_i_4__209_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__21
       (.I0(derivative1__287[30]),
        .I1(derivative1_i_8_n_0),
        .I2(derivative1__14_n_4),
        .O(derivative1_i_4__21_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__210
       (.I0(derivative1__287[3]),
        .I1(derivative1_i_8_n_0),
        .I2(derivative1__257_n_4),
        .O(derivative1_i_4__210_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__211
       (.I0(derivative1__287[2]),
        .I1(derivative1_i_8__5_n_0),
        .I2(derivative1__260_n_4),
        .O(derivative1_i_4__211_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__212
       (.I0(derivative1__287[2]),
        .I1(derivative1_i_8__4_n_0),
        .I2(derivative1__261_n_4),
        .O(derivative1_i_4__212_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__213
       (.I0(derivative1__287[2]),
        .I1(derivative1_i_8__3_n_0),
        .I2(derivative1__262_n_4),
        .O(derivative1_i_4__213_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__214
       (.I0(derivative1__287[2]),
        .I1(derivative1_i_8__2_n_0),
        .I2(derivative1__263_n_4),
        .O(derivative1_i_4__214_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__215
       (.I0(derivative1__287[2]),
        .I1(derivative1_i_8__1_n_0),
        .I2(derivative1__264_n_4),
        .O(derivative1_i_4__215_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__216
       (.I0(derivative1__287[2]),
        .I1(derivative1_i_8__0_n_0),
        .I2(derivative1__265_n_4),
        .O(derivative1_i_4__216_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__217
       (.I0(derivative1__287[2]),
        .I1(derivative1_i_8_n_0),
        .I2(derivative1__266_n_4),
        .O(derivative1_i_4__217_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__218
       (.I0(derivative1__287[1]),
        .I1(dt00_in[0]),
        .I2(derivative4[0]),
        .O(derivative1_i_4__218_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__219
       (.I0(derivative1__287[1]),
        .I1(derivative1_i_7__5_n_0),
        .I2(derivative1__270_n_7),
        .O(derivative1_i_4__219_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__22
       (.I0(derivative1__287[29]),
        .I1(derivative1_i_8__5_n_0),
        .I2(derivative1__17_n_4),
        .O(derivative1_i_4__22_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__220
       (.I0(derivative1__287[1]),
        .I1(derivative1_i_7__4_n_0),
        .I2(derivative1__271_n_7),
        .O(derivative1_i_4__220_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__221
       (.I0(derivative1__287[1]),
        .I1(derivative1_i_7__3_n_0),
        .I2(derivative1__272_n_7),
        .O(derivative1_i_4__221_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__222
       (.I0(derivative1__287[1]),
        .I1(derivative1_i_7__2_n_0),
        .I2(derivative1__273_n_7),
        .O(derivative1_i_4__222_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__223
       (.I0(derivative1__287[1]),
        .I1(derivative1_i_7__1_n_0),
        .I2(derivative1__274_n_7),
        .O(derivative1_i_4__223_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__224
       (.I0(derivative1__287[1]),
        .I1(derivative1_i_7__0_n_0),
        .I2(derivative1__275_n_7),
        .O(derivative1_i_4__224_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__225
       (.I0(derivative1__287[1]),
        .I1(derivative1__15_1),
        .I2(derivative1__276_n_7),
        .O(derivative1_i_4__225_n_0));
  LUT5 #(
    .INIT(32'h99966696)) 
    derivative1_i_4__226
       (.I0(derivative1__287[30]),
        .I1(dt00_in[0]),
        .I2(derivative4[29]),
        .I3(derivative4[31]),
        .I4(derivative1_i_10_n_7),
        .O(derivative1_i_4__226_n_0));
  LUT5 #(
    .INIT(32'h99966696)) 
    derivative1_i_4__227
       (.I0(derivative1__287[29]),
        .I1(dt00_in[0]),
        .I2(derivative4[28]),
        .I3(derivative4[31]),
        .I4(derivative1_i_5__5_n_4),
        .O(derivative1_i_4__227_n_0));
  LUT5 #(
    .INIT(32'h99966696)) 
    derivative1_i_4__228
       (.I0(derivative1__287[28]),
        .I1(dt00_in[0]),
        .I2(derivative4[27]),
        .I3(derivative4[31]),
        .I4(derivative1_i_5__5_n_5),
        .O(derivative1_i_4__228_n_0));
  LUT5 #(
    .INIT(32'h99966696)) 
    derivative1_i_4__229
       (.I0(derivative1__287[27]),
        .I1(dt00_in[0]),
        .I2(derivative4[26]),
        .I3(derivative4[31]),
        .I4(derivative1_i_5__5_n_6),
        .O(derivative1_i_4__229_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__23
       (.I0(derivative1__287[29]),
        .I1(derivative1_i_8__4_n_0),
        .I2(derivative1__18_n_4),
        .O(derivative1_i_4__23_n_0));
  LUT5 #(
    .INIT(32'h99966696)) 
    derivative1_i_4__230
       (.I0(derivative1__287[26]),
        .I1(dt00_in[0]),
        .I2(derivative4[25]),
        .I3(derivative4[31]),
        .I4(derivative1_i_5__5_n_7),
        .O(derivative1_i_4__230_n_0));
  LUT5 #(
    .INIT(32'h99966696)) 
    derivative1_i_4__231
       (.I0(derivative1__287[25]),
        .I1(dt00_in[0]),
        .I2(derivative4[24]),
        .I3(derivative4[31]),
        .I4(derivative1_i_5__4_n_4),
        .O(derivative1_i_4__231_n_0));
  LUT5 #(
    .INIT(32'h99966696)) 
    derivative1_i_4__232
       (.I0(derivative1__287[24]),
        .I1(dt00_in[0]),
        .I2(derivative4[23]),
        .I3(derivative4[31]),
        .I4(derivative1_i_5__4_n_5),
        .O(derivative1_i_4__232_n_0));
  LUT5 #(
    .INIT(32'h99966696)) 
    derivative1_i_4__233
       (.I0(derivative1__287[23]),
        .I1(dt00_in[0]),
        .I2(derivative4[22]),
        .I3(derivative4[31]),
        .I4(derivative1_i_5__4_n_6),
        .O(derivative1_i_4__233_n_0));
  LUT5 #(
    .INIT(32'h99966696)) 
    derivative1_i_4__234
       (.I0(derivative1__287[22]),
        .I1(dt00_in[0]),
        .I2(derivative4[21]),
        .I3(derivative4[31]),
        .I4(derivative1_i_5__4_n_7),
        .O(derivative1_i_4__234_n_0));
  LUT5 #(
    .INIT(32'h99966696)) 
    derivative1_i_4__235
       (.I0(derivative1__287[21]),
        .I1(dt00_in[0]),
        .I2(derivative4[20]),
        .I3(derivative4[31]),
        .I4(derivative1_i_5__3_n_4),
        .O(derivative1_i_4__235_n_0));
  LUT5 #(
    .INIT(32'h99966696)) 
    derivative1_i_4__236
       (.I0(derivative1__287[20]),
        .I1(dt00_in[0]),
        .I2(derivative4[19]),
        .I3(derivative4[31]),
        .I4(derivative1_i_5__3_n_5),
        .O(derivative1_i_4__236_n_0));
  LUT5 #(
    .INIT(32'h99966696)) 
    derivative1_i_4__237
       (.I0(derivative1__287[19]),
        .I1(dt00_in[0]),
        .I2(derivative4[18]),
        .I3(derivative4[31]),
        .I4(derivative1_i_5__3_n_6),
        .O(derivative1_i_4__237_n_0));
  LUT5 #(
    .INIT(32'h99966696)) 
    derivative1_i_4__238
       (.I0(derivative1__287[18]),
        .I1(dt00_in[0]),
        .I2(derivative4[17]),
        .I3(derivative4[31]),
        .I4(derivative1_i_5__3_n_7),
        .O(derivative1_i_4__238_n_0));
  LUT5 #(
    .INIT(32'h99966696)) 
    derivative1_i_4__239
       (.I0(derivative1__287[17]),
        .I1(dt00_in[0]),
        .I2(derivative4[16]),
        .I3(derivative4[31]),
        .I4(derivative1_i_5__2_n_4),
        .O(derivative1_i_4__239_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__24
       (.I0(derivative1__287[29]),
        .I1(derivative1_i_8__3_n_0),
        .I2(derivative1__19_n_4),
        .O(derivative1_i_4__24_n_0));
  LUT5 #(
    .INIT(32'h99966696)) 
    derivative1_i_4__240
       (.I0(derivative1__287[16]),
        .I1(dt00_in[0]),
        .I2(derivative4[15]),
        .I3(derivative4[31]),
        .I4(derivative1_i_5__2_n_5),
        .O(derivative1_i_4__240_n_0));
  LUT5 #(
    .INIT(32'h99966696)) 
    derivative1_i_4__241
       (.I0(derivative1__287[15]),
        .I1(dt00_in[0]),
        .I2(derivative4[14]),
        .I3(derivative4[31]),
        .I4(derivative1_i_5__2_n_6),
        .O(derivative1_i_4__241_n_0));
  LUT5 #(
    .INIT(32'h99966696)) 
    derivative1_i_4__242
       (.I0(derivative1__287[14]),
        .I1(dt00_in[0]),
        .I2(derivative4[13]),
        .I3(derivative4[31]),
        .I4(derivative1_i_5__2_n_7),
        .O(derivative1_i_4__242_n_0));
  LUT5 #(
    .INIT(32'h99966696)) 
    derivative1_i_4__243
       (.I0(derivative1__287[13]),
        .I1(dt00_in[0]),
        .I2(derivative4[12]),
        .I3(derivative4[31]),
        .I4(derivative1_i_5__1_n_4),
        .O(derivative1_i_4__243_n_0));
  LUT5 #(
    .INIT(32'h99966696)) 
    derivative1_i_4__244
       (.I0(derivative1__287[12]),
        .I1(dt00_in[0]),
        .I2(derivative4[11]),
        .I3(derivative4[31]),
        .I4(derivative1_i_5__1_n_5),
        .O(derivative1_i_4__244_n_0));
  LUT5 #(
    .INIT(32'h99966696)) 
    derivative1_i_4__245
       (.I0(derivative1__287[11]),
        .I1(dt00_in[0]),
        .I2(derivative4[10]),
        .I3(derivative4[31]),
        .I4(derivative1_i_5__1_n_6),
        .O(derivative1_i_4__245_n_0));
  LUT5 #(
    .INIT(32'h99966696)) 
    derivative1_i_4__246
       (.I0(derivative1__287[10]),
        .I1(dt00_in[0]),
        .I2(derivative4[9]),
        .I3(derivative4[31]),
        .I4(derivative1_i_5__1_n_7),
        .O(derivative1_i_4__246_n_0));
  LUT5 #(
    .INIT(32'h99966696)) 
    derivative1_i_4__247
       (.I0(derivative1__287[9]),
        .I1(dt00_in[0]),
        .I2(derivative4[8]),
        .I3(derivative4[31]),
        .I4(derivative1_i_5__0_n_4),
        .O(derivative1_i_4__247_n_0));
  LUT5 #(
    .INIT(32'h99966696)) 
    derivative1_i_4__248
       (.I0(derivative1__287[8]),
        .I1(dt00_in[0]),
        .I2(derivative4[7]),
        .I3(derivative4[31]),
        .I4(derivative1_i_5__0_n_5),
        .O(derivative1_i_4__248_n_0));
  LUT5 #(
    .INIT(32'h99966696)) 
    derivative1_i_4__249
       (.I0(derivative1__287[7]),
        .I1(dt00_in[0]),
        .I2(derivative4[6]),
        .I3(derivative4[31]),
        .I4(derivative1_i_5__0_n_6),
        .O(derivative1_i_4__249_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__25
       (.I0(derivative1__287[29]),
        .I1(derivative1_i_8__2_n_0),
        .I2(derivative1__20_n_4),
        .O(derivative1_i_4__25_n_0));
  LUT5 #(
    .INIT(32'h99966696)) 
    derivative1_i_4__250
       (.I0(derivative1__287[6]),
        .I1(dt00_in[0]),
        .I2(derivative4[5]),
        .I3(derivative4[31]),
        .I4(derivative1_i_5__0_n_7),
        .O(derivative1_i_4__250_n_0));
  LUT5 #(
    .INIT(32'h99966696)) 
    derivative1_i_4__251
       (.I0(derivative1__287[5]),
        .I1(dt00_in[0]),
        .I2(derivative4[4]),
        .I3(derivative4[31]),
        .I4(derivative1_i_5_n_4),
        .O(derivative1_i_4__251_n_0));
  LUT5 #(
    .INIT(32'h99966696)) 
    derivative1_i_4__252
       (.I0(derivative1__287[4]),
        .I1(dt00_in[0]),
        .I2(derivative4[3]),
        .I3(derivative4[31]),
        .I4(derivative1_i_5_n_5),
        .O(derivative1_i_4__252_n_0));
  LUT5 #(
    .INIT(32'h99966696)) 
    derivative1_i_4__253
       (.I0(derivative1__287[3]),
        .I1(dt00_in[0]),
        .I2(derivative4[2]),
        .I3(derivative4[31]),
        .I4(derivative1_i_5_n_6),
        .O(derivative1_i_4__253_n_0));
  LUT5 #(
    .INIT(32'h99966696)) 
    derivative1_i_4__254
       (.I0(derivative1__287[2]),
        .I1(dt00_in[0]),
        .I2(derivative4[1]),
        .I3(derivative4[31]),
        .I4(derivative1_i_5_n_7),
        .O(derivative1_i_4__254_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__26
       (.I0(derivative1__287[29]),
        .I1(derivative1_i_8__1_n_0),
        .I2(derivative1__21_n_4),
        .O(derivative1_i_4__26_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__27
       (.I0(derivative1__287[29]),
        .I1(derivative1_i_8__0_n_0),
        .I2(derivative1__22_n_4),
        .O(derivative1_i_4__27_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__28
       (.I0(derivative1__287[29]),
        .I1(derivative1_i_8_n_0),
        .I2(derivative1__23_n_4),
        .O(derivative1_i_4__28_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__29
       (.I0(derivative1__287[28]),
        .I1(derivative1_i_8__5_n_0),
        .I2(derivative1__26_n_4),
        .O(derivative1_i_4__29_n_0));
  LUT6 #(
    .INIT(64'h04BF04BF048C37BF)) 
    derivative1_i_4__3
       (.I0(\timestamp_new_0[30] [3]),
        .I1(CO),
        .I2(dt00_in[20]),
        .I3(derivative1_i_9__3_n_4),
        .I4(integral1__1_i_34_0[3]),
        .I5(integral1__1_i_22_0[2]),
        .O(derivative1_i_4__3_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__30
       (.I0(derivative1__287[28]),
        .I1(derivative1_i_8__4_n_0),
        .I2(derivative1__27_n_4),
        .O(derivative1_i_4__30_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__31
       (.I0(derivative1__287[28]),
        .I1(derivative1_i_8__3_n_0),
        .I2(derivative1__28_n_4),
        .O(derivative1_i_4__31_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__32
       (.I0(derivative1__287[28]),
        .I1(derivative1_i_8__2_n_0),
        .I2(derivative1__29_n_4),
        .O(derivative1_i_4__32_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__33
       (.I0(derivative1__287[28]),
        .I1(derivative1_i_8__1_n_0),
        .I2(derivative1__30_n_4),
        .O(derivative1_i_4__33_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__34
       (.I0(derivative1__287[28]),
        .I1(derivative1_i_8__0_n_0),
        .I2(derivative1__31_n_4),
        .O(derivative1_i_4__34_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__35
       (.I0(derivative1__287[28]),
        .I1(derivative1_i_8_n_0),
        .I2(derivative1__32_n_4),
        .O(derivative1_i_4__35_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__36
       (.I0(derivative1__287[27]),
        .I1(derivative1_i_8__5_n_0),
        .I2(derivative1__35_n_4),
        .O(derivative1_i_4__36_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__37
       (.I0(derivative1__287[27]),
        .I1(derivative1_i_8__4_n_0),
        .I2(derivative1__36_n_4),
        .O(derivative1_i_4__37_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__38
       (.I0(derivative1__287[27]),
        .I1(derivative1_i_8__3_n_0),
        .I2(derivative1__37_n_4),
        .O(derivative1_i_4__38_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__39
       (.I0(derivative1__287[27]),
        .I1(derivative1_i_8__2_n_0),
        .I2(derivative1__38_n_4),
        .O(derivative1_i_4__39_n_0));
  LUT6 #(
    .INIT(64'h04BF04BF048C37BF)) 
    derivative1_i_4__4
       (.I0(\timestamp_new_0[30] [3]),
        .I1(CO),
        .I2(dt00_in[24]),
        .I3(derivative1_i_9__4_n_4),
        .I4(integral1__1_i_30_0[3]),
        .I5(integral1__1_i_22_0[2]),
        .O(derivative1_i_4__4_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__40
       (.I0(derivative1__287[27]),
        .I1(derivative1_i_8__1_n_0),
        .I2(derivative1__39_n_4),
        .O(derivative1_i_4__40_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__41
       (.I0(derivative1__287[27]),
        .I1(derivative1_i_8__0_n_0),
        .I2(derivative1__40_n_4),
        .O(derivative1_i_4__41_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__42
       (.I0(derivative1__287[27]),
        .I1(derivative1_i_8_n_0),
        .I2(derivative1__41_n_4),
        .O(derivative1_i_4__42_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__43
       (.I0(derivative1__287[26]),
        .I1(derivative1_i_8__5_n_0),
        .I2(derivative1__44_n_4),
        .O(derivative1_i_4__43_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__44
       (.I0(derivative1__287[26]),
        .I1(derivative1_i_8__4_n_0),
        .I2(derivative1__45_n_4),
        .O(derivative1_i_4__44_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__45
       (.I0(derivative1__287[26]),
        .I1(derivative1_i_8__3_n_0),
        .I2(derivative1__46_n_4),
        .O(derivative1_i_4__45_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__46
       (.I0(derivative1__287[26]),
        .I1(derivative1_i_8__2_n_0),
        .I2(derivative1__47_n_4),
        .O(derivative1_i_4__46_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__47
       (.I0(derivative1__287[26]),
        .I1(derivative1_i_8__1_n_0),
        .I2(derivative1__48_n_4),
        .O(derivative1_i_4__47_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__48
       (.I0(derivative1__287[26]),
        .I1(derivative1_i_8__0_n_0),
        .I2(derivative1__49_n_4),
        .O(derivative1_i_4__48_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__49
       (.I0(derivative1__287[26]),
        .I1(derivative1_i_8_n_0),
        .I2(derivative1__50_n_4),
        .O(derivative1_i_4__49_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__50
       (.I0(derivative1__287[25]),
        .I1(derivative1_i_8__5_n_0),
        .I2(derivative1__53_n_4),
        .O(derivative1_i_4__50_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__51
       (.I0(derivative1__287[25]),
        .I1(derivative1_i_8__4_n_0),
        .I2(derivative1__54_n_4),
        .O(derivative1_i_4__51_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__52
       (.I0(derivative1__287[25]),
        .I1(derivative1_i_8__3_n_0),
        .I2(derivative1__55_n_4),
        .O(derivative1_i_4__52_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__53
       (.I0(derivative1__287[25]),
        .I1(derivative1_i_8__2_n_0),
        .I2(derivative1__56_n_4),
        .O(derivative1_i_4__53_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__54
       (.I0(derivative1__287[25]),
        .I1(derivative1_i_8__1_n_0),
        .I2(derivative1__57_n_4),
        .O(derivative1_i_4__54_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__55
       (.I0(derivative1__287[25]),
        .I1(derivative1_i_8__0_n_0),
        .I2(derivative1__58_n_4),
        .O(derivative1_i_4__55_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__56
       (.I0(derivative1__287[25]),
        .I1(derivative1_i_8_n_0),
        .I2(derivative1__59_n_4),
        .O(derivative1_i_4__56_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__57
       (.I0(derivative1__287[24]),
        .I1(derivative1_i_8__5_n_0),
        .I2(derivative1__62_n_4),
        .O(derivative1_i_4__57_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__58
       (.I0(derivative1__287[24]),
        .I1(derivative1_i_8__4_n_0),
        .I2(derivative1__63_n_4),
        .O(derivative1_i_4__58_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__59
       (.I0(derivative1__287[24]),
        .I1(derivative1_i_8__3_n_0),
        .I2(derivative1__64_n_4),
        .O(derivative1_i_4__59_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    derivative1_i_4__6
       (.I0(derivative1_i_10_n_5),
        .I1(derivative4[31]),
        .O(derivative20_in[31]));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__60
       (.I0(derivative1__287[24]),
        .I1(derivative1_i_8__2_n_0),
        .I2(derivative1__65_n_4),
        .O(derivative1_i_4__60_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__61
       (.I0(derivative1__287[24]),
        .I1(derivative1_i_8__1_n_0),
        .I2(derivative1__66_n_4),
        .O(derivative1_i_4__61_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__62
       (.I0(derivative1__287[24]),
        .I1(derivative1_i_8__0_n_0),
        .I2(derivative1__67_n_4),
        .O(derivative1_i_4__62_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__63
       (.I0(derivative1__287[24]),
        .I1(derivative1_i_8_n_0),
        .I2(derivative1__68_n_4),
        .O(derivative1_i_4__63_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__64
       (.I0(derivative1__287[23]),
        .I1(derivative1_i_8__5_n_0),
        .I2(derivative1__71_n_4),
        .O(derivative1_i_4__64_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__65
       (.I0(derivative1__287[23]),
        .I1(derivative1_i_8__4_n_0),
        .I2(derivative1__72_n_4),
        .O(derivative1_i_4__65_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__66
       (.I0(derivative1__287[23]),
        .I1(derivative1_i_8__3_n_0),
        .I2(derivative1__73_n_4),
        .O(derivative1_i_4__66_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__67
       (.I0(derivative1__287[23]),
        .I1(derivative1_i_8__2_n_0),
        .I2(derivative1__74_n_4),
        .O(derivative1_i_4__67_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__68
       (.I0(derivative1__287[23]),
        .I1(derivative1_i_8__1_n_0),
        .I2(derivative1__75_n_4),
        .O(derivative1_i_4__68_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__69
       (.I0(derivative1__287[23]),
        .I1(derivative1_i_8__0_n_0),
        .I2(derivative1__76_n_4),
        .O(derivative1_i_4__69_n_0));
  LUT5 #(
    .INIT(32'h99966696)) 
    derivative1_i_4__7
       (.I0(derivative1__287[31]),
        .I1(dt00_in[0]),
        .I2(derivative4[30]),
        .I3(derivative4[31]),
        .I4(derivative1_i_10_n_6),
        .O(derivative1_i_4__7_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__70
       (.I0(derivative1__287[23]),
        .I1(derivative1_i_8_n_0),
        .I2(derivative1__77_n_4),
        .O(derivative1_i_4__70_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__71
       (.I0(derivative1__287[22]),
        .I1(derivative1_i_8__5_n_0),
        .I2(derivative1__80_n_4),
        .O(derivative1_i_4__71_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__72
       (.I0(derivative1__287[22]),
        .I1(derivative1_i_8__4_n_0),
        .I2(derivative1__81_n_4),
        .O(derivative1_i_4__72_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__73
       (.I0(derivative1__287[22]),
        .I1(derivative1_i_8__3_n_0),
        .I2(derivative1__82_n_4),
        .O(derivative1_i_4__73_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__74
       (.I0(derivative1__287[22]),
        .I1(derivative1_i_8__2_n_0),
        .I2(derivative1__83_n_4),
        .O(derivative1_i_4__74_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__75
       (.I0(derivative1__287[22]),
        .I1(derivative1_i_8__1_n_0),
        .I2(derivative1__84_n_4),
        .O(derivative1_i_4__75_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__76
       (.I0(derivative1__287[22]),
        .I1(derivative1_i_8__0_n_0),
        .I2(derivative1__85_n_4),
        .O(derivative1_i_4__76_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__77
       (.I0(derivative1__287[22]),
        .I1(derivative1_i_8_n_0),
        .I2(derivative1__86_n_4),
        .O(derivative1_i_4__77_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__78
       (.I0(derivative1__287[21]),
        .I1(derivative1_i_8__5_n_0),
        .I2(derivative1__89_n_4),
        .O(derivative1_i_4__78_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__79
       (.I0(derivative1__287[21]),
        .I1(derivative1_i_8__4_n_0),
        .I2(derivative1__90_n_4),
        .O(derivative1_i_4__79_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__8
       (.I0(derivative1__287[31]),
        .I1(derivative1_i_8__5_n_0),
        .I2(derivative1_n_5),
        .O(derivative1_i_4__8_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__80
       (.I0(derivative1__287[21]),
        .I1(derivative1_i_8__3_n_0),
        .I2(derivative1__91_n_4),
        .O(derivative1_i_4__80_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__81
       (.I0(derivative1__287[21]),
        .I1(derivative1_i_8__2_n_0),
        .I2(derivative1__92_n_4),
        .O(derivative1_i_4__81_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__82
       (.I0(derivative1__287[21]),
        .I1(derivative1_i_8__1_n_0),
        .I2(derivative1__93_n_4),
        .O(derivative1_i_4__82_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__83
       (.I0(derivative1__287[21]),
        .I1(derivative1_i_8__0_n_0),
        .I2(derivative1__94_n_4),
        .O(derivative1_i_4__83_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__84
       (.I0(derivative1__287[21]),
        .I1(derivative1_i_8_n_0),
        .I2(derivative1__95_n_4),
        .O(derivative1_i_4__84_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__85
       (.I0(derivative1__287[20]),
        .I1(derivative1_i_8__5_n_0),
        .I2(derivative1__98_n_4),
        .O(derivative1_i_4__85_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__86
       (.I0(derivative1__287[20]),
        .I1(derivative1_i_8__4_n_0),
        .I2(derivative1__99_n_4),
        .O(derivative1_i_4__86_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__87
       (.I0(derivative1__287[20]),
        .I1(derivative1_i_8__3_n_0),
        .I2(derivative1__100_n_4),
        .O(derivative1_i_4__87_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__88
       (.I0(derivative1__287[20]),
        .I1(derivative1_i_8__2_n_0),
        .I2(derivative1__101_n_4),
        .O(derivative1_i_4__88_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__89
       (.I0(derivative1__287[20]),
        .I1(derivative1_i_8__1_n_0),
        .I2(derivative1__102_n_4),
        .O(derivative1_i_4__89_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__9
       (.I0(derivative1__287[31]),
        .I1(derivative1_i_8__4_n_0),
        .I2(derivative1__0_n_5),
        .O(derivative1_i_4__9_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__90
       (.I0(derivative1__287[20]),
        .I1(derivative1_i_8__0_n_0),
        .I2(derivative1__103_n_4),
        .O(derivative1_i_4__90_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__91
       (.I0(derivative1__287[20]),
        .I1(derivative1_i_8_n_0),
        .I2(derivative1__104_n_4),
        .O(derivative1_i_4__91_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__92
       (.I0(derivative1__287[19]),
        .I1(derivative1_i_8__5_n_0),
        .I2(derivative1__107_n_4),
        .O(derivative1_i_4__92_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__93
       (.I0(derivative1__287[19]),
        .I1(derivative1_i_8__4_n_0),
        .I2(derivative1__108_n_4),
        .O(derivative1_i_4__93_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__94
       (.I0(derivative1__287[19]),
        .I1(derivative1_i_8__3_n_0),
        .I2(derivative1__109_n_4),
        .O(derivative1_i_4__94_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__95
       (.I0(derivative1__287[19]),
        .I1(derivative1_i_8__2_n_0),
        .I2(derivative1__110_n_4),
        .O(derivative1_i_4__95_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__96
       (.I0(derivative1__287[19]),
        .I1(derivative1_i_8__1_n_0),
        .I2(derivative1__111_n_4),
        .O(derivative1_i_4__96_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__97
       (.I0(derivative1__287[19]),
        .I1(derivative1_i_8__0_n_0),
        .I2(derivative1__112_n_4),
        .O(derivative1_i_4__97_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__98
       (.I0(derivative1__287[19]),
        .I1(derivative1_i_8_n_0),
        .I2(derivative1__113_n_4),
        .O(derivative1_i_4__98_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    derivative1_i_4__99
       (.I0(derivative1__287[18]),
        .I1(derivative1_i_8__5_n_0),
        .I2(derivative1__116_n_4),
        .O(derivative1_i_4__99_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 derivative1_i_5
       (.CI(1'b0),
        .CO({derivative1_i_5_n_0,derivative1_i_5_n_1,derivative1_i_5_n_2,derivative1_i_5_n_3}),
        .CYINIT(derivative1_i_6__13_n_0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({derivative1_i_5_n_4,derivative1_i_5_n_5,derivative1_i_5_n_6,derivative1_i_5_n_7}),
        .S({derivative1_i_7__12_n_0,derivative1_i_8__12_n_0,derivative1_i_9__13_n_0,derivative1_i_10__7_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 derivative1_i_5__0
       (.CI(derivative1_i_5_n_0),
        .CO({derivative1_i_5__0_n_0,derivative1_i_5__0_n_1,derivative1_i_5__0_n_2,derivative1_i_5__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({derivative1_i_5__0_n_4,derivative1_i_5__0_n_5,derivative1_i_5__0_n_6,derivative1_i_5__0_n_7}),
        .S({derivative1_i_6__12_n_0,derivative1_i_7__11_n_0,derivative1_i_8__11_n_0,derivative1_i_9__12_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 derivative1_i_5__1
       (.CI(derivative1_i_5__0_n_0),
        .CO({derivative1_i_5__1_n_0,derivative1_i_5__1_n_1,derivative1_i_5__1_n_2,derivative1_i_5__1_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({derivative1_i_5__1_n_4,derivative1_i_5__1_n_5,derivative1_i_5__1_n_6,derivative1_i_5__1_n_7}),
        .S({derivative1_i_6__11_n_0,derivative1_i_7__10_n_0,derivative1_i_8__10_n_0,derivative1_i_9__11_n_0}));
  LUT6 #(
    .INIT(64'hF0F0E4E4FF00E4E4)) 
    derivative1_i_5__10
       (.I0(integral1__1_i_22_0[2]),
        .I1(integral1_i_25_0[1]),
        .I2(derivative1_i_9__2_n_6),
        .I3(dt00_in[14]),
        .I4(CO),
        .I5(\timestamp_new_0[30] [3]),
        .O(derivative1_i_5__10_n_0));
  LUT6 #(
    .INIT(64'hF0F0E4E4FF00E4E4)) 
    derivative1_i_5__11
       (.I0(integral1__1_i_22_0[2]),
        .I1(integral1_i_29_0[1]),
        .I2(derivative1_i_9__1_n_6),
        .I3(dt00_in[10]),
        .I4(CO),
        .I5(\timestamp_new_0[30] [3]),
        .O(derivative1_i_5__11_n_0));
  LUT6 #(
    .INIT(64'hF0F0E4E4FF00E4E4)) 
    derivative1_i_5__12
       (.I0(integral1__1_i_22_0[2]),
        .I1(integral1_i_33_0[1]),
        .I2(derivative1_i_9__0_n_6),
        .I3(dt00_in[6]),
        .I4(CO),
        .I5(\timestamp_new_0[30] [3]),
        .O(derivative1_i_5__12_n_0));
  LUT6 #(
    .INIT(64'hF0F0E4E4FF00E4E4)) 
    derivative1_i_5__13
       (.I0(integral1__1_i_22_0[2]),
        .I1(integral1_i_38_0[1]),
        .I2(derivative1_i_9_n_6),
        .I3(dt00_in[2]),
        .I4(CO),
        .I5(\timestamp_new_0[30] [3]),
        .O(derivative1_i_5__13_n_0));
  LUT6 #(
    .INIT(64'h04BF04BF048C37BF)) 
    derivative1_i_5__14
       (.I0(\timestamp_new_0[30] [3]),
        .I1(CO),
        .I2(dt00_in[3]),
        .I3(derivative1_i_9_n_5),
        .I4(integral1_i_38_0[2]),
        .I5(integral1__1_i_22_0[2]),
        .O(derivative1_i_5__14_n_0));
  LUT6 #(
    .INIT(64'h04BF04BF048C37BF)) 
    derivative1_i_5__15
       (.I0(\timestamp_new_0[30] [3]),
        .I1(CO),
        .I2(dt00_in[7]),
        .I3(derivative1_i_9__0_n_5),
        .I4(integral1_i_33_0[2]),
        .I5(integral1__1_i_22_0[2]),
        .O(derivative1_i_5__15_n_0));
  LUT6 #(
    .INIT(64'h04BF04BF048C37BF)) 
    derivative1_i_5__16
       (.I0(\timestamp_new_0[30] [3]),
        .I1(CO),
        .I2(dt00_in[11]),
        .I3(derivative1_i_9__1_n_5),
        .I4(integral1_i_29_0[2]),
        .I5(integral1__1_i_22_0[2]),
        .O(derivative1_i_5__16_n_0));
  LUT6 #(
    .INIT(64'h04BF04BF048C37BF)) 
    derivative1_i_5__17
       (.I0(\timestamp_new_0[30] [3]),
        .I1(CO),
        .I2(dt00_in[15]),
        .I3(derivative1_i_9__2_n_5),
        .I4(integral1_i_25_0[2]),
        .I5(integral1__1_i_22_0[2]),
        .O(derivative1_i_5__17_n_0));
  LUT6 #(
    .INIT(64'h04BF04BF048C37BF)) 
    derivative1_i_5__18
       (.I0(\timestamp_new_0[30] [3]),
        .I1(CO),
        .I2(dt00_in[19]),
        .I3(derivative1_i_9__3_n_5),
        .I4(integral1__1_i_34_0[2]),
        .I5(integral1__1_i_22_0[2]),
        .O(derivative1_i_5__18_n_0));
  LUT6 #(
    .INIT(64'h04BF04BF048C37BF)) 
    derivative1_i_5__19
       (.I0(\timestamp_new_0[30] [3]),
        .I1(CO),
        .I2(dt00_in[23]),
        .I3(derivative1_i_9__4_n_5),
        .I4(integral1__1_i_30_0[2]),
        .I5(integral1__1_i_22_0[2]),
        .O(derivative1_i_5__19_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 derivative1_i_5__2
       (.CI(derivative1_i_5__1_n_0),
        .CO({derivative1_i_5__2_n_0,derivative1_i_5__2_n_1,derivative1_i_5__2_n_2,derivative1_i_5__2_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({derivative1_i_5__2_n_4,derivative1_i_5__2_n_5,derivative1_i_5__2_n_6,derivative1_i_5__2_n_7}),
        .S({derivative1_i_6__10_n_0,derivative1_i_7__9_n_0,derivative1_i_8__9_n_0,derivative1_i_9__10_n_0}));
  LUT6 #(
    .INIT(64'h04BF04BF048C37BF)) 
    derivative1_i_5__20
       (.I0(\timestamp_new_0[30] [3]),
        .I1(CO),
        .I2(dt00_in[27]),
        .I3(derivative1_i_9__5_n_5),
        .I4(dt0[2]),
        .I5(integral1__1_i_22_0[2]),
        .O(derivative1_i_5__20_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 derivative1_i_5__3
       (.CI(derivative1_i_5__2_n_0),
        .CO({derivative1_i_5__3_n_0,derivative1_i_5__3_n_1,derivative1_i_5__3_n_2,derivative1_i_5__3_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({derivative1_i_5__3_n_4,derivative1_i_5__3_n_5,derivative1_i_5__3_n_6,derivative1_i_5__3_n_7}),
        .S({derivative1_i_6__9_n_0,derivative1_i_7__8_n_0,derivative1_i_8__8_n_0,derivative1_i_9__9_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 derivative1_i_5__4
       (.CI(derivative1_i_5__3_n_0),
        .CO({derivative1_i_5__4_n_0,derivative1_i_5__4_n_1,derivative1_i_5__4_n_2,derivative1_i_5__4_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({derivative1_i_5__4_n_4,derivative1_i_5__4_n_5,derivative1_i_5__4_n_6,derivative1_i_5__4_n_7}),
        .S({derivative1_i_6__8_n_0,derivative1_i_7__7_n_0,derivative1_i_8__7_n_0,derivative1_i_9__8_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 derivative1_i_5__5
       (.CI(derivative1_i_5__4_n_0),
        .CO({derivative1_i_5__5_n_0,derivative1_i_5__5_n_1,derivative1_i_5__5_n_2,derivative1_i_5__5_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({derivative1_i_5__5_n_4,derivative1_i_5__5_n_5,derivative1_i_5__5_n_6,derivative1_i_5__5_n_7}),
        .S({derivative1_i_6__7_n_0,derivative1_i_7__6_n_0,derivative1_i_8__6_n_0,derivative1_i_9__7_n_0}));
  LUT6 #(
    .INIT(64'hF0F0E4E4FF00E4E4)) 
    derivative1_i_5__7
       (.I0(integral1__1_i_22_0[2]),
        .I1(dt0[1]),
        .I2(derivative1_i_9__5_n_6),
        .I3(dt00_in[26]),
        .I4(CO),
        .I5(\timestamp_new_0[30] [3]),
        .O(derivative1_i_5__7_n_0));
  LUT6 #(
    .INIT(64'hF0F0E4E4FF00E4E4)) 
    derivative1_i_5__8
       (.I0(integral1__1_i_22_0[2]),
        .I1(integral1__1_i_30_0[1]),
        .I2(derivative1_i_9__4_n_6),
        .I3(dt00_in[22]),
        .I4(CO),
        .I5(\timestamp_new_0[30] [3]),
        .O(derivative1_i_5__8_n_0));
  LUT6 #(
    .INIT(64'hF0F0E4E4FF00E4E4)) 
    derivative1_i_5__9
       (.I0(integral1__1_i_22_0[2]),
        .I1(integral1__1_i_34_0[1]),
        .I2(derivative1_i_9__3_n_6),
        .I3(dt00_in[18]),
        .I4(CO),
        .I5(\timestamp_new_0[30] [3]),
        .O(derivative1_i_5__9_n_0));
  LUT6 #(
    .INIT(64'hF0F0E4E4FF00E4E4)) 
    derivative1_i_6__0
       (.I0(integral1__1_i_22_0[2]),
        .I1(dt0[0]),
        .I2(derivative1_i_9__5_n_7),
        .I3(dt00_in[25]),
        .I4(CO),
        .I5(\timestamp_new_0[30] [3]),
        .O(derivative1_i_6__0_n_0));
  LUT6 #(
    .INIT(64'hF0F0E4E4FF00E4E4)) 
    derivative1_i_6__1
       (.I0(integral1__1_i_22_0[2]),
        .I1(integral1__1_i_30_0[0]),
        .I2(derivative1_i_9__4_n_7),
        .I3(dt00_in[21]),
        .I4(CO),
        .I5(\timestamp_new_0[30] [3]),
        .O(derivative1_i_6__1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    derivative1_i_6__10
       (.I0(derivative4[16]),
        .O(derivative1_i_6__10_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    derivative1_i_6__11
       (.I0(derivative4[12]),
        .O(derivative1_i_6__11_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    derivative1_i_6__12
       (.I0(derivative4[8]),
        .O(derivative1_i_6__12_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    derivative1_i_6__13
       (.I0(derivative4[0]),
        .O(derivative1_i_6__13_n_0));
  LUT6 #(
    .INIT(64'h04BF04BF048C37BF)) 
    derivative1_i_6__14
       (.I0(\timestamp_new_0[30] [3]),
        .I1(CO),
        .I2(dt00_in[2]),
        .I3(derivative1_i_9_n_6),
        .I4(integral1_i_38_0[1]),
        .I5(integral1__1_i_22_0[2]),
        .O(derivative1_i_6__14_n_0));
  LUT6 #(
    .INIT(64'h04BF04BF048C37BF)) 
    derivative1_i_6__15
       (.I0(\timestamp_new_0[30] [3]),
        .I1(CO),
        .I2(dt00_in[6]),
        .I3(derivative1_i_9__0_n_6),
        .I4(integral1_i_33_0[1]),
        .I5(integral1__1_i_22_0[2]),
        .O(derivative1_i_6__15_n_0));
  LUT6 #(
    .INIT(64'h04BF04BF048C37BF)) 
    derivative1_i_6__16
       (.I0(\timestamp_new_0[30] [3]),
        .I1(CO),
        .I2(dt00_in[10]),
        .I3(derivative1_i_9__1_n_6),
        .I4(integral1_i_29_0[1]),
        .I5(integral1__1_i_22_0[2]),
        .O(derivative1_i_6__16_n_0));
  LUT6 #(
    .INIT(64'h04BF04BF048C37BF)) 
    derivative1_i_6__17
       (.I0(\timestamp_new_0[30] [3]),
        .I1(CO),
        .I2(dt00_in[14]),
        .I3(derivative1_i_9__2_n_6),
        .I4(integral1_i_25_0[1]),
        .I5(integral1__1_i_22_0[2]),
        .O(derivative1_i_6__17_n_0));
  LUT6 #(
    .INIT(64'h04BF04BF048C37BF)) 
    derivative1_i_6__18
       (.I0(\timestamp_new_0[30] [3]),
        .I1(CO),
        .I2(dt00_in[18]),
        .I3(derivative1_i_9__3_n_6),
        .I4(integral1__1_i_34_0[1]),
        .I5(integral1__1_i_22_0[2]),
        .O(derivative1_i_6__18_n_0));
  LUT6 #(
    .INIT(64'h04BF04BF048C37BF)) 
    derivative1_i_6__19
       (.I0(\timestamp_new_0[30] [3]),
        .I1(CO),
        .I2(dt00_in[22]),
        .I3(derivative1_i_9__4_n_6),
        .I4(integral1__1_i_30_0[1]),
        .I5(integral1__1_i_22_0[2]),
        .O(derivative1_i_6__19_n_0));
  LUT6 #(
    .INIT(64'hF0F0E4E4FF00E4E4)) 
    derivative1_i_6__2
       (.I0(integral1__1_i_22_0[2]),
        .I1(integral1__1_i_34_0[0]),
        .I2(derivative1_i_9__3_n_7),
        .I3(dt00_in[17]),
        .I4(CO),
        .I5(\timestamp_new_0[30] [3]),
        .O(derivative1_i_6__2_n_0));
  LUT6 #(
    .INIT(64'h04BF04BF048C37BF)) 
    derivative1_i_6__20
       (.I0(\timestamp_new_0[30] [3]),
        .I1(CO),
        .I2(dt00_in[26]),
        .I3(derivative1_i_9__5_n_6),
        .I4(dt0[1]),
        .I5(integral1__1_i_22_0[2]),
        .O(derivative1_i_6__20_n_0));
  LUT6 #(
    .INIT(64'hF0F0E4E4FF00E4E4)) 
    derivative1_i_6__3
       (.I0(integral1__1_i_22_0[2]),
        .I1(integral1_i_25_0[0]),
        .I2(derivative1_i_9__2_n_7),
        .I3(dt00_in[13]),
        .I4(CO),
        .I5(\timestamp_new_0[30] [3]),
        .O(derivative1_i_6__3_n_0));
  LUT6 #(
    .INIT(64'hF0F0E4E4FF00E4E4)) 
    derivative1_i_6__4
       (.I0(integral1__1_i_22_0[2]),
        .I1(integral1_i_29_0[0]),
        .I2(derivative1_i_9__1_n_7),
        .I3(dt00_in[9]),
        .I4(CO),
        .I5(\timestamp_new_0[30] [3]),
        .O(derivative1_i_6__4_n_0));
  LUT6 #(
    .INIT(64'hF0F0E4E4FF00E4E4)) 
    derivative1_i_6__5
       (.I0(integral1__1_i_22_0[2]),
        .I1(integral1_i_33_0[0]),
        .I2(derivative1_i_9__0_n_7),
        .I3(dt00_in[5]),
        .I4(CO),
        .I5(\timestamp_new_0[30] [3]),
        .O(derivative1_i_6__5_n_0));
  LUT6 #(
    .INIT(64'hF0F0E4E4FF00E4E4)) 
    derivative1_i_6__6
       (.I0(integral1__1_i_22_0[2]),
        .I1(integral1_i_38_0[0]),
        .I2(derivative1_i_9_n_7),
        .I3(dt00_in[1]),
        .I4(CO),
        .I5(\timestamp_new_0[30] [3]),
        .O(derivative1_i_6__6_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    derivative1_i_6__7
       (.I0(derivative4[28]),
        .O(derivative1_i_6__7_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    derivative1_i_6__8
       (.I0(derivative4[24]),
        .O(derivative1_i_6__8_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    derivative1_i_6__9
       (.I0(derivative4[20]),
        .O(derivative1_i_6__9_n_0));
  LUT6 #(
    .INIT(64'hF0F0E4E4FF00E4E4)) 
    derivative1_i_7__0
       (.I0(integral1__1_i_22_0[2]),
        .I1(integral1__1_i_30_0[3]),
        .I2(derivative1_i_9__4_n_4),
        .I3(dt00_in[24]),
        .I4(CO),
        .I5(\timestamp_new_0[30] [3]),
        .O(derivative1_i_7__0_n_0));
  LUT6 #(
    .INIT(64'hF0F0E4E4FF00E4E4)) 
    derivative1_i_7__1
       (.I0(integral1__1_i_22_0[2]),
        .I1(integral1__1_i_34_0[3]),
        .I2(derivative1_i_9__3_n_4),
        .I3(dt00_in[20]),
        .I4(CO),
        .I5(\timestamp_new_0[30] [3]),
        .O(derivative1_i_7__1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    derivative1_i_7__10
       (.I0(derivative4[11]),
        .O(derivative1_i_7__10_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    derivative1_i_7__11
       (.I0(derivative4[7]),
        .O(derivative1_i_7__11_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    derivative1_i_7__12
       (.I0(derivative4[4]),
        .O(derivative1_i_7__12_n_0));
  LUT6 #(
    .INIT(64'h04BF04BF048C37BF)) 
    derivative1_i_7__13
       (.I0(\timestamp_new_0[30] [3]),
        .I1(CO),
        .I2(dt00_in[1]),
        .I3(derivative1_i_9_n_7),
        .I4(integral1_i_38_0[0]),
        .I5(integral1__1_i_22_0[2]),
        .O(derivative1_i_7__13_n_0));
  LUT6 #(
    .INIT(64'h04BF04BF048C37BF)) 
    derivative1_i_7__14
       (.I0(\timestamp_new_0[30] [3]),
        .I1(CO),
        .I2(dt00_in[5]),
        .I3(derivative1_i_9__0_n_7),
        .I4(integral1_i_33_0[0]),
        .I5(integral1__1_i_22_0[2]),
        .O(derivative1_i_7__14_n_0));
  LUT6 #(
    .INIT(64'h04BF04BF048C37BF)) 
    derivative1_i_7__15
       (.I0(\timestamp_new_0[30] [3]),
        .I1(CO),
        .I2(dt00_in[9]),
        .I3(derivative1_i_9__1_n_7),
        .I4(integral1_i_29_0[0]),
        .I5(integral1__1_i_22_0[2]),
        .O(derivative1_i_7__15_n_0));
  LUT6 #(
    .INIT(64'h04BF04BF048C37BF)) 
    derivative1_i_7__16
       (.I0(\timestamp_new_0[30] [3]),
        .I1(CO),
        .I2(dt00_in[13]),
        .I3(derivative1_i_9__2_n_7),
        .I4(integral1_i_25_0[0]),
        .I5(integral1__1_i_22_0[2]),
        .O(derivative1_i_7__16_n_0));
  LUT6 #(
    .INIT(64'h04BF04BF048C37BF)) 
    derivative1_i_7__17
       (.I0(\timestamp_new_0[30] [3]),
        .I1(CO),
        .I2(dt00_in[17]),
        .I3(derivative1_i_9__3_n_7),
        .I4(integral1__1_i_34_0[0]),
        .I5(integral1__1_i_22_0[2]),
        .O(derivative1_i_7__17_n_0));
  LUT6 #(
    .INIT(64'h04BF04BF048C37BF)) 
    derivative1_i_7__18
       (.I0(\timestamp_new_0[30] [3]),
        .I1(CO),
        .I2(dt00_in[21]),
        .I3(derivative1_i_9__4_n_7),
        .I4(integral1__1_i_30_0[0]),
        .I5(integral1__1_i_22_0[2]),
        .O(derivative1_i_7__18_n_0));
  LUT6 #(
    .INIT(64'h04BF04BF048C37BF)) 
    derivative1_i_7__19
       (.I0(\timestamp_new_0[30] [3]),
        .I1(CO),
        .I2(dt00_in[25]),
        .I3(derivative1_i_9__5_n_7),
        .I4(dt0[0]),
        .I5(integral1__1_i_22_0[2]),
        .O(derivative1_i_7__19_n_0));
  LUT6 #(
    .INIT(64'hF0F0E4E4FF00E4E4)) 
    derivative1_i_7__2
       (.I0(integral1__1_i_22_0[2]),
        .I1(integral1_i_25_0[3]),
        .I2(derivative1_i_9__2_n_4),
        .I3(dt00_in[16]),
        .I4(CO),
        .I5(\timestamp_new_0[30] [3]),
        .O(derivative1_i_7__2_n_0));
  LUT6 #(
    .INIT(64'hF0F0E4E4FF00E4E4)) 
    derivative1_i_7__3
       (.I0(integral1__1_i_22_0[2]),
        .I1(integral1_i_29_0[3]),
        .I2(derivative1_i_9__1_n_4),
        .I3(dt00_in[12]),
        .I4(CO),
        .I5(\timestamp_new_0[30] [3]),
        .O(derivative1_i_7__3_n_0));
  LUT6 #(
    .INIT(64'hF0F0E4E4FF00E4E4)) 
    derivative1_i_7__4
       (.I0(integral1__1_i_22_0[2]),
        .I1(integral1_i_33_0[3]),
        .I2(derivative1_i_9__0_n_4),
        .I3(dt00_in[8]),
        .I4(CO),
        .I5(\timestamp_new_0[30] [3]),
        .O(derivative1_i_7__4_n_0));
  LUT6 #(
    .INIT(64'hF0F0E4E4FF00E4E4)) 
    derivative1_i_7__5
       (.I0(integral1__1_i_22_0[2]),
        .I1(integral1_i_38_0[3]),
        .I2(derivative1_i_9_n_4),
        .I3(dt00_in[4]),
        .I4(CO),
        .I5(\timestamp_new_0[30] [3]),
        .O(derivative1_i_7__5_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    derivative1_i_7__6
       (.I0(derivative4[27]),
        .O(derivative1_i_7__6_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    derivative1_i_7__7
       (.I0(derivative4[23]),
        .O(derivative1_i_7__7_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    derivative1_i_7__8
       (.I0(derivative4[19]),
        .O(derivative1_i_7__8_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    derivative1_i_7__9
       (.I0(derivative4[15]),
        .O(derivative1_i_7__9_n_0));
  LUT6 #(
    .INIT(64'hF0F0E4E4FF00E4E4)) 
    derivative1_i_8
       (.I0(integral1__1_i_22_0[2]),
        .I1(dt0[2]),
        .I2(derivative1_i_9__5_n_5),
        .I3(dt00_in[27]),
        .I4(CO),
        .I5(\timestamp_new_0[30] [3]),
        .O(derivative1_i_8_n_0));
  LUT6 #(
    .INIT(64'hF0F0E4E4FF00E4E4)) 
    derivative1_i_8__0
       (.I0(integral1__1_i_22_0[2]),
        .I1(integral1__1_i_30_0[2]),
        .I2(derivative1_i_9__4_n_5),
        .I3(dt00_in[23]),
        .I4(CO),
        .I5(\timestamp_new_0[30] [3]),
        .O(derivative1_i_8__0_n_0));
  LUT6 #(
    .INIT(64'hF0F0E4E4FF00E4E4)) 
    derivative1_i_8__1
       (.I0(integral1__1_i_22_0[2]),
        .I1(integral1__1_i_34_0[2]),
        .I2(derivative1_i_9__3_n_5),
        .I3(dt00_in[19]),
        .I4(CO),
        .I5(\timestamp_new_0[30] [3]),
        .O(derivative1_i_8__1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    derivative1_i_8__10
       (.I0(derivative4[10]),
        .O(derivative1_i_8__10_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    derivative1_i_8__11
       (.I0(derivative4[6]),
        .O(derivative1_i_8__11_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    derivative1_i_8__12
       (.I0(derivative4[3]),
        .O(derivative1_i_8__12_n_0));
  LUT6 #(
    .INIT(64'h04BF04BF048C37BF)) 
    derivative1_i_8__13
       (.I0(\timestamp_new_0[30] [3]),
        .I1(CO),
        .I2(dt00_in[4]),
        .I3(derivative1_i_9_n_4),
        .I4(integral1_i_38_0[3]),
        .I5(integral1__1_i_22_0[2]),
        .O(derivative1_i_8__13_n_0));
  LUT6 #(
    .INIT(64'h04BF04BF048C37BF)) 
    derivative1_i_8__14
       (.I0(\timestamp_new_0[30] [3]),
        .I1(CO),
        .I2(dt00_in[8]),
        .I3(derivative1_i_9__0_n_4),
        .I4(integral1_i_33_0[3]),
        .I5(integral1__1_i_22_0[2]),
        .O(derivative1_i_8__14_n_0));
  LUT6 #(
    .INIT(64'h04BF04BF048C37BF)) 
    derivative1_i_8__15
       (.I0(\timestamp_new_0[30] [3]),
        .I1(CO),
        .I2(dt00_in[12]),
        .I3(derivative1_i_9__1_n_4),
        .I4(integral1_i_29_0[3]),
        .I5(integral1__1_i_22_0[2]),
        .O(derivative1_i_8__15_n_0));
  LUT6 #(
    .INIT(64'h04BF04BF048C37BF)) 
    derivative1_i_8__16
       (.I0(\timestamp_new_0[30] [3]),
        .I1(CO),
        .I2(dt00_in[16]),
        .I3(derivative1_i_9__2_n_4),
        .I4(integral1_i_25_0[3]),
        .I5(integral1__1_i_22_0[2]),
        .O(derivative1_i_8__16_n_0));
  LUT6 #(
    .INIT(64'h04BF04BF048C37BF)) 
    derivative1_i_8__17
       (.I0(\timestamp_new_0[30] [3]),
        .I1(CO),
        .I2(dt00_in[20]),
        .I3(derivative1_i_9__3_n_4),
        .I4(integral1__1_i_34_0[3]),
        .I5(integral1__1_i_22_0[2]),
        .O(derivative1_i_8__17_n_0));
  LUT6 #(
    .INIT(64'h04BF04BF048C37BF)) 
    derivative1_i_8__18
       (.I0(\timestamp_new_0[30] [3]),
        .I1(CO),
        .I2(dt00_in[24]),
        .I3(derivative1_i_9__4_n_4),
        .I4(integral1__1_i_30_0[3]),
        .I5(integral1__1_i_22_0[2]),
        .O(derivative1_i_8__18_n_0));
  LUT6 #(
    .INIT(64'hF0F0E4E4FF00E4E4)) 
    derivative1_i_8__2
       (.I0(integral1__1_i_22_0[2]),
        .I1(integral1_i_25_0[2]),
        .I2(derivative1_i_9__2_n_5),
        .I3(dt00_in[15]),
        .I4(CO),
        .I5(\timestamp_new_0[30] [3]),
        .O(derivative1_i_8__2_n_0));
  LUT3 #(
    .INIT(8'h95)) 
    derivative1_i_8__20
       (.I0(dt00_in[0]),
        .I1(derivative4[31]),
        .I2(derivative1_i_10_n_5),
        .O(derivative1_i_8__20_n_0));
  LUT6 #(
    .INIT(64'hF0F0E4E4FF00E4E4)) 
    derivative1_i_8__3
       (.I0(integral1__1_i_22_0[2]),
        .I1(integral1_i_29_0[2]),
        .I2(derivative1_i_9__1_n_5),
        .I3(dt00_in[11]),
        .I4(CO),
        .I5(\timestamp_new_0[30] [3]),
        .O(derivative1_i_8__3_n_0));
  LUT6 #(
    .INIT(64'hF0F0E4E4FF00E4E4)) 
    derivative1_i_8__4
       (.I0(integral1__1_i_22_0[2]),
        .I1(integral1_i_33_0[2]),
        .I2(derivative1_i_9__0_n_5),
        .I3(dt00_in[7]),
        .I4(CO),
        .I5(\timestamp_new_0[30] [3]),
        .O(derivative1_i_8__4_n_0));
  LUT6 #(
    .INIT(64'hF0F0E4E4FF00E4E4)) 
    derivative1_i_8__5
       (.I0(integral1__1_i_22_0[2]),
        .I1(integral1_i_38_0[2]),
        .I2(derivative1_i_9_n_5),
        .I3(dt00_in[3]),
        .I4(CO),
        .I5(\timestamp_new_0[30] [3]),
        .O(derivative1_i_8__5_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    derivative1_i_8__6
       (.I0(derivative4[26]),
        .O(derivative1_i_8__6_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    derivative1_i_8__7
       (.I0(derivative4[22]),
        .O(derivative1_i_8__7_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    derivative1_i_8__8
       (.I0(derivative4[18]),
        .O(derivative1_i_8__8_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    derivative1_i_8__9
       (.I0(derivative4[14]),
        .O(derivative1_i_8__9_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 derivative1_i_9
       (.CI(1'b0),
        .CO({derivative1_i_9_n_0,derivative1_i_9_n_1,derivative1_i_9_n_2,derivative1_i_9_n_3}),
        .CYINIT(derivative1_i_11__6_n_0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({derivative1_i_9_n_4,derivative1_i_9_n_5,derivative1_i_9_n_6,derivative1_i_9_n_7}),
        .S({derivative1_i_12__6_n_0,derivative1_i_13__5_n_0,derivative1_i_14_n_0,derivative1_i_15_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 derivative1_i_9__0
       (.CI(derivative1_i_9_n_0),
        .CO({derivative1_i_9__0_n_0,derivative1_i_9__0_n_1,derivative1_i_9__0_n_2,derivative1_i_9__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({derivative1_i_9__0_n_4,derivative1_i_9__0_n_5,derivative1_i_9__0_n_6,derivative1_i_9__0_n_7}),
        .S({derivative1_i_10__6_n_0,derivative1_i_11__5_n_0,derivative1_i_12__5_n_0,derivative1_i_13__4_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 derivative1_i_9__1
       (.CI(derivative1_i_9__0_n_0),
        .CO({derivative1_i_9__1_n_0,derivative1_i_9__1_n_1,derivative1_i_9__1_n_2,derivative1_i_9__1_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({derivative1_i_9__1_n_4,derivative1_i_9__1_n_5,derivative1_i_9__1_n_6,derivative1_i_9__1_n_7}),
        .S({derivative1_i_10__5_n_0,derivative1_i_11__4_n_0,derivative1_i_12__4_n_0,derivative1_i_13__3_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    derivative1_i_9__10
       (.I0(derivative4[13]),
        .O(derivative1_i_9__10_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    derivative1_i_9__11
       (.I0(derivative4[9]),
        .O(derivative1_i_9__11_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    derivative1_i_9__12
       (.I0(derivative4[5]),
        .O(derivative1_i_9__12_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    derivative1_i_9__13
       (.I0(derivative4[2]),
        .O(derivative1_i_9__13_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 derivative1_i_9__2
       (.CI(derivative1_i_9__1_n_0),
        .CO({derivative1_i_9__2_n_0,derivative1_i_9__2_n_1,derivative1_i_9__2_n_2,derivative1_i_9__2_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({derivative1_i_9__2_n_4,derivative1_i_9__2_n_5,derivative1_i_9__2_n_6,derivative1_i_9__2_n_7}),
        .S({derivative1_i_10__4_n_0,derivative1_i_11__3_n_0,derivative1_i_12__3_n_0,derivative1_i_13__2_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 derivative1_i_9__3
       (.CI(derivative1_i_9__2_n_0),
        .CO({derivative1_i_9__3_n_0,derivative1_i_9__3_n_1,derivative1_i_9__3_n_2,derivative1_i_9__3_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({derivative1_i_9__3_n_4,derivative1_i_9__3_n_5,derivative1_i_9__3_n_6,derivative1_i_9__3_n_7}),
        .S({derivative1_i_10__3_n_0,derivative1_i_11__2_n_0,derivative1_i_12__2_n_0,derivative1_i_13__1_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 derivative1_i_9__4
       (.CI(derivative1_i_9__3_n_0),
        .CO({derivative1_i_9__4_n_0,derivative1_i_9__4_n_1,derivative1_i_9__4_n_2,derivative1_i_9__4_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({derivative1_i_9__4_n_4,derivative1_i_9__4_n_5,derivative1_i_9__4_n_6,derivative1_i_9__4_n_7}),
        .S({derivative1_i_10__2_n_0,derivative1_i_11__1_n_0,derivative1_i_12__1_n_0,derivative1_i_13__0_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 derivative1_i_9__5
       (.CI(derivative1_i_9__4_n_0),
        .CO({derivative1_i_13_0,derivative1_i_9__5_n_1,derivative1_i_9__5_n_2,derivative1_i_9__5_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({derivative1_i_13_1,derivative1_i_9__5_n_5,derivative1_i_9__5_n_6,derivative1_i_9__5_n_7}),
        .S({derivative1_i_3__5_0,derivative1_i_11__0_n_0,derivative1_i_12__0_n_0,derivative1_i_13_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    derivative1_i_9__7
       (.I0(derivative4[25]),
        .O(derivative1_i_9__7_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    derivative1_i_9__8
       (.I0(derivative4[21]),
        .O(derivative1_i_9__8_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    derivative1_i_9__9
       (.I0(derivative4[17]),
        .O(derivative1_i_9__9_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 derivative4_carry
       (.CI(1'b0),
        .CO({derivative4_carry_n_0,derivative4_carry_n_1,derivative4_carry_n_2,derivative4_carry_n_3}),
        .CYINIT(1'b1),
        .DI(Q[3:0]),
        .O(derivative4[3:0]),
        .S({derivative4_carry_i_1_n_0,derivative4_carry_i_2_n_0,derivative4_carry_i_3_n_0,derivative4_carry_i_4_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 derivative4_carry__0
       (.CI(derivative4_carry_n_0),
        .CO({derivative4_carry__0_n_0,derivative4_carry__0_n_1,derivative4_carry__0_n_2,derivative4_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI(Q[7:4]),
        .O(derivative4[7:4]),
        .S({derivative4_carry__0_i_1_n_0,derivative4_carry__0_i_2_n_0,derivative4_carry__0_i_3_n_0,derivative4_carry__0_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    derivative4_carry__0_i_1
       (.I0(Q[7]),
        .I1(error[7]),
        .O(derivative4_carry__0_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    derivative4_carry__0_i_2
       (.I0(Q[6]),
        .I1(error[6]),
        .O(derivative4_carry__0_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    derivative4_carry__0_i_3
       (.I0(Q[5]),
        .I1(error[5]),
        .O(derivative4_carry__0_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    derivative4_carry__0_i_4
       (.I0(Q[4]),
        .I1(error[4]),
        .O(derivative4_carry__0_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 derivative4_carry__1
       (.CI(derivative4_carry__0_n_0),
        .CO({derivative4_carry__1_n_0,derivative4_carry__1_n_1,derivative4_carry__1_n_2,derivative4_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI(Q[11:8]),
        .O(derivative4[11:8]),
        .S({derivative4_carry__1_i_1_n_0,derivative4_carry__1_i_2_n_0,derivative4_carry__1_i_3_n_0,derivative4_carry__1_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    derivative4_carry__1_i_1
       (.I0(Q[11]),
        .I1(error[11]),
        .O(derivative4_carry__1_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    derivative4_carry__1_i_2
       (.I0(Q[10]),
        .I1(error[10]),
        .O(derivative4_carry__1_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    derivative4_carry__1_i_3
       (.I0(Q[9]),
        .I1(error[9]),
        .O(derivative4_carry__1_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    derivative4_carry__1_i_4
       (.I0(Q[8]),
        .I1(error[8]),
        .O(derivative4_carry__1_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 derivative4_carry__2
       (.CI(derivative4_carry__1_n_0),
        .CO({derivative4_carry__2_n_0,derivative4_carry__2_n_1,derivative4_carry__2_n_2,derivative4_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI(Q[15:12]),
        .O(derivative4[15:12]),
        .S({derivative4_carry__2_i_1_n_0,derivative4_carry__2_i_2_n_0,derivative4_carry__2_i_3_n_0,derivative4_carry__2_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    derivative4_carry__2_i_1
       (.I0(Q[15]),
        .I1(error[15]),
        .O(derivative4_carry__2_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    derivative4_carry__2_i_2
       (.I0(Q[14]),
        .I1(error[14]),
        .O(derivative4_carry__2_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    derivative4_carry__2_i_3
       (.I0(Q[13]),
        .I1(error[13]),
        .O(derivative4_carry__2_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    derivative4_carry__2_i_4
       (.I0(Q[12]),
        .I1(error[12]),
        .O(derivative4_carry__2_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 derivative4_carry__3
       (.CI(derivative4_carry__2_n_0),
        .CO({derivative4_carry__3_n_0,derivative4_carry__3_n_1,derivative4_carry__3_n_2,derivative4_carry__3_n_3}),
        .CYINIT(1'b0),
        .DI(Q[19:16]),
        .O(derivative4[19:16]),
        .S({derivative4_carry__3_i_1_n_0,derivative4_carry__3_i_2_n_0,derivative4_carry__3_i_3_n_0,derivative4_carry__3_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    derivative4_carry__3_i_1
       (.I0(Q[19]),
        .I1(error[19]),
        .O(derivative4_carry__3_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    derivative4_carry__3_i_2
       (.I0(Q[18]),
        .I1(error[18]),
        .O(derivative4_carry__3_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    derivative4_carry__3_i_3
       (.I0(Q[17]),
        .I1(error[17]),
        .O(derivative4_carry__3_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    derivative4_carry__3_i_4
       (.I0(Q[16]),
        .I1(error[16]),
        .O(derivative4_carry__3_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 derivative4_carry__4
       (.CI(derivative4_carry__3_n_0),
        .CO({derivative4_carry__4_n_0,derivative4_carry__4_n_1,derivative4_carry__4_n_2,derivative4_carry__4_n_3}),
        .CYINIT(1'b0),
        .DI(Q[23:20]),
        .O(derivative4[23:20]),
        .S({derivative4_carry__4_i_1_n_0,derivative4_carry__4_i_2_n_0,derivative4_carry__4_i_3_n_0,derivative4_carry__4_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    derivative4_carry__4_i_1
       (.I0(Q[23]),
        .I1(error[23]),
        .O(derivative4_carry__4_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    derivative4_carry__4_i_2
       (.I0(Q[22]),
        .I1(error[22]),
        .O(derivative4_carry__4_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    derivative4_carry__4_i_3
       (.I0(Q[21]),
        .I1(error[21]),
        .O(derivative4_carry__4_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    derivative4_carry__4_i_4
       (.I0(Q[20]),
        .I1(error[20]),
        .O(derivative4_carry__4_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 derivative4_carry__5
       (.CI(derivative4_carry__4_n_0),
        .CO({derivative4_carry__5_n_0,derivative4_carry__5_n_1,derivative4_carry__5_n_2,derivative4_carry__5_n_3}),
        .CYINIT(1'b0),
        .DI({I2[27:25],Q[24]}),
        .O(derivative4[27:24]),
        .S({derivative4_carry__5_i_1_n_0,derivative4_carry__5_i_2_n_0,derivative4_carry__5_i_3_n_0,derivative4_carry__5_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    derivative4_carry__5_i_1
       (.I0(I2[27]),
        .I1(error[27]),
        .O(derivative4_carry__5_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    derivative4_carry__5_i_2
       (.I0(I2[26]),
        .I1(error[26]),
        .O(derivative4_carry__5_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    derivative4_carry__5_i_3
       (.I0(I2[25]),
        .I1(error[25]),
        .O(derivative4_carry__5_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    derivative4_carry__5_i_4
       (.I0(Q[24]),
        .I1(error[24]),
        .O(derivative4_carry__5_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 derivative4_carry__6
       (.CI(derivative4_carry__5_n_0),
        .CO({NLW_derivative4_carry__6_CO_UNCONNECTED[3],derivative4_carry__6_n_1,derivative4_carry__6_n_2,derivative4_carry__6_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,I2[30:28]}),
        .O(derivative4[31:28]),
        .S({derivative4_carry__6_i_1_n_0,derivative4_carry__6_i_2_n_0,derivative4_carry__6_i_3_n_0,derivative4_carry__6_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    derivative4_carry__6_i_1
       (.I0(I2[31]),
        .I1(error[31]),
        .O(derivative4_carry__6_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    derivative4_carry__6_i_2
       (.I0(I2[30]),
        .I1(error[30]),
        .O(derivative4_carry__6_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    derivative4_carry__6_i_3
       (.I0(I2[29]),
        .I1(error[29]),
        .O(derivative4_carry__6_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    derivative4_carry__6_i_4
       (.I0(I2[28]),
        .I1(error[28]),
        .O(derivative4_carry__6_i_4_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    derivative4_carry_i_1
       (.I0(Q[3]),
        .I1(error[3]),
        .O(derivative4_carry_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    derivative4_carry_i_2
       (.I0(Q[2]),
        .I1(error[2]),
        .O(derivative4_carry_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    derivative4_carry_i_3
       (.I0(Q[1]),
        .I1(error[1]),
        .O(derivative4_carry_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    derivative4_carry_i_4
       (.I0(Q[0]),
        .I1(error[0]),
        .O(derivative4_carry_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 dt0_carry
       (.CI(1'b0),
        .CO({dt0_carry_n_0,dt0_carry_n_1,dt0_carry_n_2,dt0_carry_n_3}),
        .CYINIT(1'b1),
        .DI(timestamp_new_0[3:0]),
        .O(dt00_in[3:0]),
        .S(integral1__0_2));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 dt0_carry__0
       (.CI(dt0_carry_n_0),
        .CO({dt0_carry__0_n_0,dt0_carry__0_n_1,dt0_carry__0_n_2,dt0_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI(timestamp_new_0[7:4]),
        .O(dt00_in[7:4]),
        .S(integral1__0_3));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 dt0_carry__1
       (.CI(dt0_carry__0_n_0),
        .CO({dt0_carry__1_n_0,dt0_carry__1_n_1,dt0_carry__1_n_2,dt0_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI(timestamp_new_0[11:8]),
        .O(dt00_in[11:8]),
        .S(integral1__0_4));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 dt0_carry__2
       (.CI(dt0_carry__1_n_0),
        .CO({dt0_carry__2_n_0,dt0_carry__2_n_1,dt0_carry__2_n_2,dt0_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI(timestamp_new_0[15:12]),
        .O(dt00_in[15:12]),
        .S(integral1__0_5));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 dt0_carry__3
       (.CI(dt0_carry__2_n_0),
        .CO({dt0_carry__3_n_0,dt0_carry__3_n_1,dt0_carry__3_n_2,dt0_carry__3_n_3}),
        .CYINIT(1'b0),
        .DI(timestamp_new_0[19:16]),
        .O(dt00_in[19:16]),
        .S(integral1__1_3));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 dt0_carry__4
       (.CI(dt0_carry__3_n_0),
        .CO({dt0_carry__4_n_0,dt0_carry__4_n_1,dt0_carry__4_n_2,dt0_carry__4_n_3}),
        .CYINIT(1'b0),
        .DI(timestamp_new_0[23:20]),
        .O(dt00_in[23:20]),
        .S(integral1__1_4));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 dt0_carry__5
       (.CI(dt0_carry__4_n_0),
        .CO({dt0_carry__5_n_0,dt0_carry__5_n_1,dt0_carry__5_n_2,dt0_carry__5_n_3}),
        .CYINIT(1'b0),
        .DI(timestamp_new_0[27:24]),
        .O(dt00_in[27:24]),
        .S(integral1__1_5));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 dt0_carry__6
       (.CI(dt0_carry__5_n_0),
        .CO({NLW_dt0_carry__6_CO_UNCONNECTED[3],dt0_carry__6_n_1,dt0_carry__6_n_2,dt0_carry__6_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,timestamp_new_0[30:28]}),
        .O(\timestamp_new_0[30] ),
        .S(integral1__1_6));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 dt1_carry
       (.CI(1'b0),
        .CO({dt1_carry_n_0,dt1_carry_n_1,dt1_carry_n_2,dt1_carry_n_3}),
        .CYINIT(1'b0),
        .DI(dt1_carry__0_0),
        .O(NLW_dt1_carry_O_UNCONNECTED[3:0]),
        .S(dt1_carry__0_1));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 dt1_carry__0
       (.CI(dt1_carry_n_0),
        .CO({dt1_carry__0_n_0,dt1_carry__0_n_1,dt1_carry__0_n_2,dt1_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI(dt1_carry__1_0),
        .O(NLW_dt1_carry__0_O_UNCONNECTED[3:0]),
        .S(dt1_carry__1_1));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 dt1_carry__1
       (.CI(dt1_carry__0_n_0),
        .CO({dt1_carry__1_n_0,dt1_carry__1_n_1,dt1_carry__1_n_2,dt1_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI(dt1_carry__2_0),
        .O(NLW_dt1_carry__1_O_UNCONNECTED[3:0]),
        .S(dt1_carry__2_1));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 dt1_carry__2
       (.CI(dt1_carry__1_n_0),
        .CO({CO,dt1_carry__2_n_1,dt1_carry__2_n_2,dt1_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI(integral1__0_0),
        .O(NLW_dt1_carry__2_O_UNCONNECTED[3:0]),
        .S(integral1__0_1));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 error0_carry
       (.CI(1'b0),
        .CO({error0_carry_n_0,error0_carry_n_1,error0_carry_n_2,error0_carry_n_3}),
        .CYINIT(1'b1),
        .DI({\saved_target_angle_reg_n_0_[3] ,\saved_target_angle_reg_n_0_[2] ,\saved_target_angle_reg_n_0_[1] ,\saved_target_angle_reg_n_0_[0] }),
        .O(I2[3:0]),
        .S({error0_carry_i_1_n_0,error0_carry_i_2_n_0,error0_carry_i_3_n_0,error0_carry_i_4_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 error0_carry__0
       (.CI(error0_carry_n_0),
        .CO({error0_carry__0_n_0,error0_carry__0_n_1,error0_carry__0_n_2,error0_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({\saved_target_angle_reg_n_0_[7] ,\saved_target_angle_reg_n_0_[6] ,\saved_target_angle_reg_n_0_[5] ,\saved_target_angle_reg_n_0_[4] }),
        .O(I2[7:4]),
        .S({error0_carry__0_i_1_n_0,error0_carry__0_i_2_n_0,error0_carry__0_i_3_n_0,error0_carry__0_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    error0_carry__0_i_1
       (.I0(\saved_target_angle_reg_n_0_[7] ),
        .I1(angle_0[7]),
        .O(error0_carry__0_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    error0_carry__0_i_2
       (.I0(\saved_target_angle_reg_n_0_[6] ),
        .I1(angle_0[6]),
        .O(error0_carry__0_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    error0_carry__0_i_3
       (.I0(\saved_target_angle_reg_n_0_[5] ),
        .I1(angle_0[5]),
        .O(error0_carry__0_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    error0_carry__0_i_4
       (.I0(\saved_target_angle_reg_n_0_[4] ),
        .I1(angle_0[4]),
        .O(error0_carry__0_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 error0_carry__1
       (.CI(error0_carry__0_n_0),
        .CO({error0_carry__1_n_0,error0_carry__1_n_1,error0_carry__1_n_2,error0_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({\saved_target_angle_reg_n_0_[11] ,\saved_target_angle_reg_n_0_[10] ,\saved_target_angle_reg_n_0_[9] ,\saved_target_angle_reg_n_0_[8] }),
        .O(I2[11:8]),
        .S({error0_carry__1_i_1_n_0,error0_carry__1_i_2_n_0,error0_carry__1_i_3_n_0,error0_carry__1_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    error0_carry__1_i_1
       (.I0(\saved_target_angle_reg_n_0_[11] ),
        .I1(angle_0[11]),
        .O(error0_carry__1_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    error0_carry__1_i_2
       (.I0(\saved_target_angle_reg_n_0_[10] ),
        .I1(angle_0[10]),
        .O(error0_carry__1_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    error0_carry__1_i_3
       (.I0(\saved_target_angle_reg_n_0_[9] ),
        .I1(angle_0[9]),
        .O(error0_carry__1_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    error0_carry__1_i_4
       (.I0(\saved_target_angle_reg_n_0_[8] ),
        .I1(angle_0[8]),
        .O(error0_carry__1_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 error0_carry__2
       (.CI(error0_carry__1_n_0),
        .CO({error0_carry__2_n_0,error0_carry__2_n_1,error0_carry__2_n_2,error0_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({\saved_target_angle_reg_n_0_[15] ,\saved_target_angle_reg_n_0_[14] ,\saved_target_angle_reg_n_0_[13] ,\saved_target_angle_reg_n_0_[12] }),
        .O(I2[15:12]),
        .S({error0_carry__2_i_1_n_0,error0_carry__2_i_2_n_0,error0_carry__2_i_3_n_0,error0_carry__2_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    error0_carry__2_i_1
       (.I0(\saved_target_angle_reg_n_0_[15] ),
        .I1(angle_0[15]),
        .O(error0_carry__2_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    error0_carry__2_i_2
       (.I0(\saved_target_angle_reg_n_0_[14] ),
        .I1(angle_0[14]),
        .O(error0_carry__2_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    error0_carry__2_i_3
       (.I0(\saved_target_angle_reg_n_0_[13] ),
        .I1(angle_0[13]),
        .O(error0_carry__2_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    error0_carry__2_i_4
       (.I0(\saved_target_angle_reg_n_0_[12] ),
        .I1(angle_0[12]),
        .O(error0_carry__2_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 error0_carry__3
       (.CI(error0_carry__2_n_0),
        .CO({error0_carry__3_n_0,error0_carry__3_n_1,error0_carry__3_n_2,error0_carry__3_n_3}),
        .CYINIT(1'b0),
        .DI({\saved_target_angle_reg_n_0_[19] ,\saved_target_angle_reg_n_0_[18] ,\saved_target_angle_reg_n_0_[17] ,\saved_target_angle_reg_n_0_[16] }),
        .O(I2[19:16]),
        .S({error0_carry__3_i_1_n_0,error0_carry__3_i_2_n_0,error0_carry__3_i_3_n_0,error0_carry__3_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    error0_carry__3_i_1
       (.I0(\saved_target_angle_reg_n_0_[19] ),
        .I1(angle_0[19]),
        .O(error0_carry__3_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    error0_carry__3_i_2
       (.I0(\saved_target_angle_reg_n_0_[18] ),
        .I1(angle_0[18]),
        .O(error0_carry__3_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    error0_carry__3_i_3
       (.I0(\saved_target_angle_reg_n_0_[17] ),
        .I1(angle_0[17]),
        .O(error0_carry__3_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    error0_carry__3_i_4
       (.I0(\saved_target_angle_reg_n_0_[16] ),
        .I1(angle_0[16]),
        .O(error0_carry__3_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 error0_carry__4
       (.CI(error0_carry__3_n_0),
        .CO({error0_carry__4_n_0,error0_carry__4_n_1,error0_carry__4_n_2,error0_carry__4_n_3}),
        .CYINIT(1'b0),
        .DI({\saved_target_angle_reg_n_0_[23] ,\saved_target_angle_reg_n_0_[22] ,\saved_target_angle_reg_n_0_[21] ,\saved_target_angle_reg_n_0_[20] }),
        .O(I2[23:20]),
        .S({error0_carry__4_i_1_n_0,error0_carry__4_i_2_n_0,error0_carry__4_i_3_n_0,error0_carry__4_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    error0_carry__4_i_1
       (.I0(\saved_target_angle_reg_n_0_[23] ),
        .I1(angle_0[23]),
        .O(error0_carry__4_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    error0_carry__4_i_2
       (.I0(\saved_target_angle_reg_n_0_[22] ),
        .I1(angle_0[22]),
        .O(error0_carry__4_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    error0_carry__4_i_3
       (.I0(\saved_target_angle_reg_n_0_[21] ),
        .I1(angle_0[21]),
        .O(error0_carry__4_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    error0_carry__4_i_4
       (.I0(\saved_target_angle_reg_n_0_[20] ),
        .I1(angle_0[20]),
        .O(error0_carry__4_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 error0_carry__5
       (.CI(error0_carry__4_n_0),
        .CO({error0_carry__5_n_0,error0_carry__5_n_1,error0_carry__5_n_2,error0_carry__5_n_3}),
        .CYINIT(1'b0),
        .DI({\saved_target_angle_reg_n_0_[27] ,\saved_target_angle_reg_n_0_[26] ,\saved_target_angle_reg_n_0_[25] ,\saved_target_angle_reg_n_0_[24] }),
        .O({error0[27:25],I2[24]}),
        .S({error0_carry__5_i_1_n_0,error0_carry__5_i_2_n_0,error0_carry__5_i_3_n_0,error0_carry__5_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    error0_carry__5_i_1
       (.I0(\saved_target_angle_reg_n_0_[27] ),
        .I1(angle_0[27]),
        .O(error0_carry__5_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    error0_carry__5_i_2
       (.I0(\saved_target_angle_reg_n_0_[26] ),
        .I1(angle_0[26]),
        .O(error0_carry__5_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    error0_carry__5_i_3
       (.I0(\saved_target_angle_reg_n_0_[25] ),
        .I1(angle_0[25]),
        .O(error0_carry__5_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    error0_carry__5_i_4
       (.I0(\saved_target_angle_reg_n_0_[24] ),
        .I1(angle_0[24]),
        .O(error0_carry__5_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 error0_carry__6
       (.CI(error0_carry__5_n_0),
        .CO({NLW_error0_carry__6_CO_UNCONNECTED[3],error0_carry__6_n_1,error0_carry__6_n_2,error0_carry__6_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,\saved_target_angle_reg_n_0_[30] ,\saved_target_angle_reg_n_0_[29] ,\saved_target_angle_reg_n_0_[28] }),
        .O(error0[31:28]),
        .S({error0_carry__6_i_1_n_0,error0_carry__6_i_2_n_0,error0_carry__6_i_3_n_0,error0_carry__6_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    error0_carry__6_i_1
       (.I0(\saved_target_angle_reg_n_0_[31] ),
        .I1(angle_0[31]),
        .O(error0_carry__6_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    error0_carry__6_i_2
       (.I0(\saved_target_angle_reg_n_0_[30] ),
        .I1(angle_0[30]),
        .O(error0_carry__6_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    error0_carry__6_i_3
       (.I0(\saved_target_angle_reg_n_0_[29] ),
        .I1(angle_0[29]),
        .O(error0_carry__6_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    error0_carry__6_i_4
       (.I0(\saved_target_angle_reg_n_0_[28] ),
        .I1(angle_0[28]),
        .O(error0_carry__6_i_4_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    error0_carry_i_1
       (.I0(\saved_target_angle_reg_n_0_[3] ),
        .I1(angle_0[3]),
        .O(error0_carry_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    error0_carry_i_2
       (.I0(\saved_target_angle_reg_n_0_[2] ),
        .I1(angle_0[2]),
        .O(error0_carry_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    error0_carry_i_3
       (.I0(\saved_target_angle_reg_n_0_[1] ),
        .I1(angle_0[1]),
        .O(error0_carry_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    error0_carry_i_4
       (.I0(\saved_target_angle_reg_n_0_[0] ),
        .I1(angle_0[0]),
        .O(error0_carry_i_4_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[0] 
       (.C(sys_clk),
        .CE(ps_ready_reg_0),
        .D(I2[0]),
        .Q(Q[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[10] 
       (.C(sys_clk),
        .CE(ps_ready_reg_0),
        .D(I2[10]),
        .Q(Q[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[11] 
       (.C(sys_clk),
        .CE(ps_ready_reg_0),
        .D(I2[11]),
        .Q(Q[11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[12] 
       (.C(sys_clk),
        .CE(ps_ready_reg_0),
        .D(I2[12]),
        .Q(Q[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[13] 
       (.C(sys_clk),
        .CE(ps_ready_reg_0),
        .D(I2[13]),
        .Q(Q[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[14] 
       (.C(sys_clk),
        .CE(ps_ready_reg_0),
        .D(I2[14]),
        .Q(Q[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[15] 
       (.C(sys_clk),
        .CE(ps_ready_reg_0),
        .D(I2[15]),
        .Q(Q[15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[16] 
       (.C(sys_clk),
        .CE(ps_ready_reg_0),
        .D(I2[16]),
        .Q(Q[16]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[17] 
       (.C(sys_clk),
        .CE(ps_ready_reg_0),
        .D(I2[17]),
        .Q(Q[17]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[18] 
       (.C(sys_clk),
        .CE(ps_ready_reg_0),
        .D(I2[18]),
        .Q(Q[18]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[19] 
       (.C(sys_clk),
        .CE(ps_ready_reg_0),
        .D(I2[19]),
        .Q(Q[19]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[1] 
       (.C(sys_clk),
        .CE(ps_ready_reg_0),
        .D(I2[1]),
        .Q(Q[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[20] 
       (.C(sys_clk),
        .CE(ps_ready_reg_0),
        .D(I2[20]),
        .Q(Q[20]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[21] 
       (.C(sys_clk),
        .CE(ps_ready_reg_0),
        .D(I2[21]),
        .Q(Q[21]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[22] 
       (.C(sys_clk),
        .CE(ps_ready_reg_0),
        .D(I2[22]),
        .Q(Q[22]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[23] 
       (.C(sys_clk),
        .CE(ps_ready_reg_0),
        .D(I2[23]),
        .Q(Q[23]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[24] 
       (.C(sys_clk),
        .CE(ps_ready_reg_0),
        .D(I2[24]),
        .Q(Q[24]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[25] 
       (.C(sys_clk),
        .CE(ps_ready_reg_0),
        .D(error0[25]),
        .Q(I2[25]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[26] 
       (.C(sys_clk),
        .CE(ps_ready_reg_0),
        .D(error0[26]),
        .Q(I2[26]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[27] 
       (.C(sys_clk),
        .CE(ps_ready_reg_0),
        .D(error0[27]),
        .Q(I2[27]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[28] 
       (.C(sys_clk),
        .CE(ps_ready_reg_0),
        .D(error0[28]),
        .Q(I2[28]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[29] 
       (.C(sys_clk),
        .CE(ps_ready_reg_0),
        .D(error0[29]),
        .Q(I2[29]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[2] 
       (.C(sys_clk),
        .CE(ps_ready_reg_0),
        .D(I2[2]),
        .Q(Q[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[30] 
       (.C(sys_clk),
        .CE(ps_ready_reg_0),
        .D(error0[30]),
        .Q(I2[30]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[31] 
       (.C(sys_clk),
        .CE(ps_ready_reg_0),
        .D(error0[31]),
        .Q(I2[31]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[3] 
       (.C(sys_clk),
        .CE(ps_ready_reg_0),
        .D(I2[3]),
        .Q(Q[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[4] 
       (.C(sys_clk),
        .CE(ps_ready_reg_0),
        .D(I2[4]),
        .Q(Q[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[5] 
       (.C(sys_clk),
        .CE(ps_ready_reg_0),
        .D(I2[5]),
        .Q(Q[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[6] 
       (.C(sys_clk),
        .CE(ps_ready_reg_0),
        .D(I2[6]),
        .Q(Q[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[7] 
       (.C(sys_clk),
        .CE(ps_ready_reg_0),
        .D(I2[7]),
        .Q(Q[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[8] 
       (.C(sys_clk),
        .CE(ps_ready_reg_0),
        .D(I2[8]),
        .Q(Q[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[9] 
       (.C(sys_clk),
        .CE(ps_ready_reg_0),
        .D(I2[9]),
        .Q(Q[9]),
        .R(1'b0));
  LUT3 #(
    .INIT(8'hD0)) 
    i_term_interim_reg_i_1
       (.I0(clock_count_reg_n_0),
        .I1(new_target_angle_available_0),
        .I2(E),
        .O(SR));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 integral0_carry
       (.CI(1'b0),
        .CO({integral0_carry_n_0,integral0_carry_n_1,integral0_carry_n_2,integral0_carry_n_3}),
        .CYINIT(1'b0),
        .DI(prev_value_flip_flop_0_integral_out[3:0]),
        .O(D[3:0]),
        .S(S));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 integral0_carry__0
       (.CI(integral0_carry_n_0),
        .CO({integral0_carry__0_n_0,integral0_carry__0_n_1,integral0_carry__0_n_2,integral0_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI(prev_value_flip_flop_0_integral_out[7:4]),
        .O(D[7:4]),
        .S(\integral_reg[7]_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 integral0_carry__1
       (.CI(integral0_carry__0_n_0),
        .CO({integral0_carry__1_n_0,integral0_carry__1_n_1,integral0_carry__1_n_2,integral0_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI(prev_value_flip_flop_0_integral_out[11:8]),
        .O(D[11:8]),
        .S(\integral_reg[11]_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 integral0_carry__2
       (.CI(integral0_carry__1_n_0),
        .CO({integral0_carry__2_n_0,integral0_carry__2_n_1,integral0_carry__2_n_2,integral0_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI(prev_value_flip_flop_0_integral_out[15:12]),
        .O(D[15:12]),
        .S(\integral_reg[15]_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 integral0_carry__3
       (.CI(integral0_carry__2_n_0),
        .CO({integral0_carry__3_n_0,integral0_carry__3_n_1,integral0_carry__3_n_2,integral0_carry__3_n_3}),
        .CYINIT(1'b0),
        .DI(prev_value_flip_flop_0_integral_out[19:16]),
        .O(D[19:16]),
        .S(\integral_reg[19]_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 integral0_carry__4
       (.CI(integral0_carry__3_n_0),
        .CO({integral0_carry__4_n_0,integral0_carry__4_n_1,integral0_carry__4_n_2,integral0_carry__4_n_3}),
        .CYINIT(1'b0),
        .DI(prev_value_flip_flop_0_integral_out[23:20]),
        .O(D[23:20]),
        .S(\integral_reg[23]_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 integral0_carry__5
       (.CI(integral0_carry__4_n_0),
        .CO({integral0_carry__5_n_0,integral0_carry__5_n_1,integral0_carry__5_n_2,integral0_carry__5_n_3}),
        .CYINIT(1'b0),
        .DI(prev_value_flip_flop_0_integral_out[27:24]),
        .O(D[27:24]),
        .S(\integral_reg[27]_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 integral0_carry__6
       (.CI(integral0_carry__5_n_0),
        .CO({NLW_integral0_carry__6_CO_UNCONNECTED[3],integral0_carry__6_n_1,integral0_carry__6_n_2,integral0_carry__6_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,prev_value_flip_flop_0_integral_out[30:28]}),
        .O(D[31:28]),
        .S(\integral_reg[31]_1 ));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-10 {cell *THIS*} {string 15x18 4}}" *) 
  DSP48E1 #(
    .ACASCREG(0),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(0),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(1),
    .BREG(1),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(0),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(0),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    integral1
       (.A({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,sel0[16:0]}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(NLW_integral1_ACOUT_UNCONNECTED[29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({error0[31],error0[31],error0[31],error0,I2[24:17]}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(NLW_integral1_BCOUT_UNCONNECTED[17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_integral1_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(NLW_integral1_CARRYOUT_UNCONNECTED[3:0]),
        .CEA1(1'b0),
        .CEA2(1'b0),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(ps_ready_reg_0),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(1'b0),
        .CEP(1'b0),
        .CLK(sys_clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_integral1_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(NLW_integral1_OVERFLOW_UNCONNECTED),
        .P({integral1_n_58,integral1_n_59,integral1_n_60,integral1_n_61,integral1_n_62,integral1_n_63,integral1_n_64,integral1_n_65,integral1_n_66,integral1_n_67,integral1_n_68,integral1_n_69,integral1_n_70,integral1_n_71,integral1_n_72,integral1_n_73,integral1_n_74,integral1_n_75,integral1_n_76,integral1_n_77,integral1_n_78,integral1_n_79,integral1_n_80,integral1_n_81,integral1_n_82,integral1_n_83,integral1_n_84,integral1_n_85,integral1_n_86,integral1_n_87,integral1_n_88,integral1_n_89,integral1_n_90,integral1_n_91,integral1_n_92,integral1_n_93,integral1_n_94,integral1_n_95,integral1_n_96,integral1_n_97,integral1_n_98,integral1_n_99,integral1_n_100,integral1_n_101,integral1_n_102,integral1_n_103,integral1_n_104,integral1_n_105}),
        .PATTERNBDETECT(NLW_integral1_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_integral1_PATTERNDETECT_UNCONNECTED),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT({integral1_n_106,integral1_n_107,integral1_n_108,integral1_n_109,integral1_n_110,integral1_n_111,integral1_n_112,integral1_n_113,integral1_n_114,integral1_n_115,integral1_n_116,integral1_n_117,integral1_n_118,integral1_n_119,integral1_n_120,integral1_n_121,integral1_n_122,integral1_n_123,integral1_n_124,integral1_n_125,integral1_n_126,integral1_n_127,integral1_n_128,integral1_n_129,integral1_n_130,integral1_n_131,integral1_n_132,integral1_n_133,integral1_n_134,integral1_n_135,integral1_n_136,integral1_n_137,integral1_n_138,integral1_n_139,integral1_n_140,integral1_n_141,integral1_n_142,integral1_n_143,integral1_n_144,integral1_n_145,integral1_n_146,integral1_n_147,integral1_n_148,integral1_n_149,integral1_n_150,integral1_n_151,integral1_n_152,integral1_n_153}),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(1'b0),
        .RSTP(1'b0),
        .UNDERFLOW(NLW_integral1_UNDERFLOW_UNCONNECTED));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-10 {cell *THIS*} {string 18x18 4}}" *) 
  DSP48E1 #(
    .ACASCREG(1),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(1),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(0),
    .BREG(0),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(0),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(0),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    integral1__0
       (.A({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,I2[16:0]}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(NLW_integral1__0_ACOUT_UNCONNECTED[29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,sel0[16:0]}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(NLW_integral1__0_BCOUT_UNCONNECTED[17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_integral1__0_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(NLW_integral1__0_CARRYOUT_UNCONNECTED[3:0]),
        .CEA1(1'b0),
        .CEA2(ps_ready_reg_0),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b0),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(1'b0),
        .CEP(1'b0),
        .CLK(sys_clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_integral1__0_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(NLW_integral1__0_OVERFLOW_UNCONNECTED),
        .P({integral1__0_n_58,integral1__0_n_59,integral1__0_n_60,integral1__0_n_61,integral1__0_n_62,integral1__0_n_63,integral1__0_n_64,integral1__0_n_65,integral1__0_n_66,integral1__0_n_67,integral1__0_n_68,integral1__0_n_69,integral1__0_n_70,integral1__0_n_71,integral1__0_n_72,integral1__0_n_73,integral1__0_n_74,integral1__0_n_75,integral1__0_n_76,integral1__0_n_77,integral1__0_n_78,integral1__0_n_79,integral1__0_n_80,integral1__0_n_81,integral1__0_n_82,integral1__0_n_83,integral1__0_n_84,integral1__0_n_85,integral1__0_n_86,integral1__0_n_87,integral1__0_n_88,integral1__0_n_89,P}),
        .PATTERNBDETECT(NLW_integral1__0_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_integral1__0_PATTERNDETECT_UNCONNECTED),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT({integral1__0_n_106,integral1__0_n_107,integral1__0_n_108,integral1__0_n_109,integral1__0_n_110,integral1__0_n_111,integral1__0_n_112,integral1__0_n_113,integral1__0_n_114,integral1__0_n_115,integral1__0_n_116,integral1__0_n_117,integral1__0_n_118,integral1__0_n_119,integral1__0_n_120,integral1__0_n_121,integral1__0_n_122,integral1__0_n_123,integral1__0_n_124,integral1__0_n_125,integral1__0_n_126,integral1__0_n_127,integral1__0_n_128,integral1__0_n_129,integral1__0_n_130,integral1__0_n_131,integral1__0_n_132,integral1__0_n_133,integral1__0_n_134,integral1__0_n_135,integral1__0_n_136,integral1__0_n_137,integral1__0_n_138,integral1__0_n_139,integral1__0_n_140,integral1__0_n_141,integral1__0_n_142,integral1__0_n_143,integral1__0_n_144,integral1__0_n_145,integral1__0_n_146,integral1__0_n_147,integral1__0_n_148,integral1__0_n_149,integral1__0_n_150,integral1__0_n_151,integral1__0_n_152,integral1__0_n_153}),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(1'b0),
        .RSTP(1'b0),
        .UNDERFLOW(NLW_integral1__0_UNDERFLOW_UNCONNECTED));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-10 {cell *THIS*} {string 18x15 4}}" *) 
  DSP48E1 #(
    .ACASCREG(1),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(1),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(0),
    .BREG(0),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(0),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(0),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    integral1__1
       (.A({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,I2[16:0]}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(NLW_integral1__1_ACOUT_UNCONNECTED[29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({B[3],B[3],B[3],B,sel0[27:17]}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(NLW_integral1__1_BCOUT_UNCONNECTED[17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_integral1__1_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(NLW_integral1__1_CARRYOUT_UNCONNECTED[3:0]),
        .CEA1(1'b0),
        .CEA2(ps_ready_reg_0),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b0),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(1'b0),
        .CEP(1'b0),
        .CLK(sys_clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_integral1__1_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b1,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(NLW_integral1__1_OVERFLOW_UNCONNECTED),
        .P({integral1__1_n_58,integral1__1_n_59,integral1__1_n_60,integral1__1_n_61,integral1__1_n_62,integral1__1_n_63,integral1__1_n_64,integral1__1_n_65,integral1__1_n_66,integral1__1_n_67,integral1__1_n_68,integral1__1_n_69,integral1__1_n_70,integral1__1_n_71,integral1__1_n_72,integral1__1_n_73,integral1__1_n_74,integral1__1_n_75,integral1__1_n_76,integral1__1_n_77,integral1__1_n_78,integral1__1_n_79,integral1__1_n_80,integral1__1_n_81,integral1__1_n_82,integral1__1_n_83,integral1__1_n_84,integral1__1_n_85,integral1__1_n_86,integral1__1_n_87,integral1__1_n_88,integral1__1_n_89,integral1__1_n_90,integral1__1_n_91,integral1__1_n_92,integral1__1_n_93,integral1__1_n_94,integral1__1_n_95,integral1__1_n_96,integral1__1_n_97,integral1__1_n_98,integral1__1_n_99,integral1__1_n_100,integral1__1_n_101,integral1__1_n_102,integral1__1_n_103,integral1__1_n_104,integral1__1_n_105}),
        .PATTERNBDETECT(NLW_integral1__1_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_integral1__1_PATTERNDETECT_UNCONNECTED),
        .PCIN({integral1__0_n_106,integral1__0_n_107,integral1__0_n_108,integral1__0_n_109,integral1__0_n_110,integral1__0_n_111,integral1__0_n_112,integral1__0_n_113,integral1__0_n_114,integral1__0_n_115,integral1__0_n_116,integral1__0_n_117,integral1__0_n_118,integral1__0_n_119,integral1__0_n_120,integral1__0_n_121,integral1__0_n_122,integral1__0_n_123,integral1__0_n_124,integral1__0_n_125,integral1__0_n_126,integral1__0_n_127,integral1__0_n_128,integral1__0_n_129,integral1__0_n_130,integral1__0_n_131,integral1__0_n_132,integral1__0_n_133,integral1__0_n_134,integral1__0_n_135,integral1__0_n_136,integral1__0_n_137,integral1__0_n_138,integral1__0_n_139,integral1__0_n_140,integral1__0_n_141,integral1__0_n_142,integral1__0_n_143,integral1__0_n_144,integral1__0_n_145,integral1__0_n_146,integral1__0_n_147,integral1__0_n_148,integral1__0_n_149,integral1__0_n_150,integral1__0_n_151,integral1__0_n_152,integral1__0_n_153}),
        .PCOUT(NLW_integral1__1_PCOUT_UNCONNECTED[47:0]),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(1'b0),
        .RSTP(1'b0),
        .UNDERFLOW(NLW_integral1__1_UNDERFLOW_UNCONNECTED));
  LUT3 #(
    .INIT(8'hE2)) 
    integral1__1_i_10
       (.I0(integral1__1_i_30_0[1]),
        .I1(CO),
        .I2(dt00_in[22]),
        .O(sel0[22]));
  LUT3 #(
    .INIT(8'hE2)) 
    integral1__1_i_11
       (.I0(integral1__1_i_30_0[0]),
        .I1(CO),
        .I2(dt00_in[21]),
        .O(sel0[21]));
  LUT3 #(
    .INIT(8'hE2)) 
    integral1__1_i_12
       (.I0(integral1__1_i_34_0[3]),
        .I1(CO),
        .I2(dt00_in[20]),
        .O(sel0[20]));
  LUT3 #(
    .INIT(8'hE2)) 
    integral1__1_i_13
       (.I0(integral1__1_i_34_0[2]),
        .I1(CO),
        .I2(dt00_in[19]),
        .O(sel0[19]));
  LUT3 #(
    .INIT(8'hE2)) 
    integral1__1_i_14
       (.I0(integral1__1_i_34_0[1]),
        .I1(CO),
        .I2(dt00_in[18]),
        .O(sel0[18]));
  LUT3 #(
    .INIT(8'hE2)) 
    integral1__1_i_15
       (.I0(integral1__1_i_34_0[0]),
        .I1(CO),
        .I2(dt00_in[17]),
        .O(sel0[17]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 integral1__1_i_16
       (.CI(integral1__1_i_17_n_0),
        .CO({NLW_integral1__1_i_16_CO_UNCONNECTED[3:2],integral1__1_i_16_n_2,integral1__1_i_16_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({NLW_integral1__1_i_16_O_UNCONNECTED[3],integral1__1_i_22_0}),
        .S({1'b0,integral1__1_i_20_n_0,integral1__1_i_21_n_0,integral1__1_i_22_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 integral1__1_i_17
       (.CI(integral1__1_i_18_n_0),
        .CO({integral1__1_i_17_n_0,integral1__1_i_17_n_1,integral1__1_i_17_n_2,integral1__1_i_17_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(dt0),
        .S({integral1__1_i_23_n_0,integral1__1_i_24_n_0,integral1__1_i_25_n_0,integral1__1_i_26_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 integral1__1_i_18
       (.CI(integral1__1_i_19_n_0),
        .CO({integral1__1_i_18_n_0,integral1__1_i_18_n_1,integral1__1_i_18_n_2,integral1__1_i_18_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(integral1__1_i_30_0),
        .S({integral1__1_i_27_n_0,integral1__1_i_28_n_0,integral1__1_i_29_n_0,integral1__1_i_30_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 integral1__1_i_19
       (.CI(integral1_i_18_n_0),
        .CO({integral1__1_i_19_n_0,integral1__1_i_19_n_1,integral1__1_i_19_n_2,integral1__1_i_19_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(integral1__1_i_34_0),
        .S({integral1__1_i_31_n_0,integral1__1_i_32_n_0,integral1__1_i_33_n_0,integral1__1_i_34_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    integral1__1_i_20
       (.I0(\timestamp_new_0[30] [3]),
        .O(integral1__1_i_20_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    integral1__1_i_21
       (.I0(\timestamp_new_0[30] [2]),
        .O(integral1__1_i_21_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    integral1__1_i_22
       (.I0(\timestamp_new_0[30] [1]),
        .O(integral1__1_i_22_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    integral1__1_i_23
       (.I0(\timestamp_new_0[30] [0]),
        .O(integral1__1_i_23_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    integral1__1_i_24
       (.I0(dt00_in[27]),
        .O(integral1__1_i_24_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    integral1__1_i_25
       (.I0(dt00_in[26]),
        .O(integral1__1_i_25_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    integral1__1_i_26
       (.I0(dt00_in[25]),
        .O(integral1__1_i_26_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    integral1__1_i_27
       (.I0(dt00_in[24]),
        .O(integral1__1_i_27_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    integral1__1_i_28
       (.I0(dt00_in[23]),
        .O(integral1__1_i_28_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    integral1__1_i_29
       (.I0(dt00_in[22]),
        .O(integral1__1_i_29_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    integral1__1_i_30
       (.I0(dt00_in[21]),
        .O(integral1__1_i_30_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    integral1__1_i_31
       (.I0(dt00_in[20]),
        .O(integral1__1_i_31_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    integral1__1_i_32
       (.I0(dt00_in[19]),
        .O(integral1__1_i_32_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    integral1__1_i_33
       (.I0(dt00_in[18]),
        .O(integral1__1_i_33_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    integral1__1_i_34
       (.I0(dt00_in[17]),
        .O(integral1__1_i_34_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    integral1__1_i_5
       (.I0(dt0[2]),
        .I1(CO),
        .I2(dt00_in[27]),
        .O(sel0[27]));
  LUT3 #(
    .INIT(8'hE2)) 
    integral1__1_i_6
       (.I0(dt0[1]),
        .I1(CO),
        .I2(dt00_in[26]),
        .O(sel0[26]));
  LUT3 #(
    .INIT(8'hE2)) 
    integral1__1_i_7
       (.I0(dt0[0]),
        .I1(CO),
        .I2(dt00_in[25]),
        .O(sel0[25]));
  LUT3 #(
    .INIT(8'hE2)) 
    integral1__1_i_8
       (.I0(integral1__1_i_30_0[3]),
        .I1(CO),
        .I2(dt00_in[24]),
        .O(sel0[24]));
  LUT3 #(
    .INIT(8'hE2)) 
    integral1__1_i_9
       (.I0(integral1__1_i_30_0[2]),
        .I1(CO),
        .I2(dt00_in[23]),
        .O(sel0[23]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 integral1_carry
       (.CI(1'b0),
        .CO({integral1_carry_n_0,integral1_carry_n_1,integral1_carry_n_2,integral1_carry_n_3}),
        .CYINIT(1'b0),
        .DI({integral1__1_n_103,integral1__1_n_104,integral1__1_n_105,1'b0}),
        .O(O),
        .S({integral1_carry_i_1_n_0,integral1_carry_i_2_n_0,integral1_carry_i_3_n_0,integral1__0_n_89}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 integral1_carry__0
       (.CI(integral1_carry_n_0),
        .CO({integral1_carry__0_n_0,integral1_carry__0_n_1,integral1_carry__0_n_2,integral1_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({integral1__1_n_99,integral1__1_n_100,integral1__1_n_101,integral1__1_n_102}),
        .O(integral1__1_0),
        .S({integral1_carry__0_i_1_n_0,integral1_carry__0_i_2_n_0,integral1_carry__0_i_3_n_0,integral1_carry__0_i_4_n_0}));
  LUT2 #(
    .INIT(4'h6)) 
    integral1_carry__0_i_1
       (.I0(integral1__1_n_99),
        .I1(integral1_n_99),
        .O(integral1_carry__0_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    integral1_carry__0_i_2
       (.I0(integral1__1_n_100),
        .I1(integral1_n_100),
        .O(integral1_carry__0_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    integral1_carry__0_i_3
       (.I0(integral1__1_n_101),
        .I1(integral1_n_101),
        .O(integral1_carry__0_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    integral1_carry__0_i_4
       (.I0(integral1__1_n_102),
        .I1(integral1_n_102),
        .O(integral1_carry__0_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 integral1_carry__1
       (.CI(integral1_carry__0_n_0),
        .CO({integral1_carry__1_n_0,integral1_carry__1_n_1,integral1_carry__1_n_2,integral1_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({integral1__1_n_95,integral1__1_n_96,integral1__1_n_97,integral1__1_n_98}),
        .O(integral1__1_1),
        .S({integral1_carry__1_i_1_n_0,integral1_carry__1_i_2_n_0,integral1_carry__1_i_3_n_0,integral1_carry__1_i_4_n_0}));
  LUT2 #(
    .INIT(4'h6)) 
    integral1_carry__1_i_1
       (.I0(integral1__1_n_95),
        .I1(integral1_n_95),
        .O(integral1_carry__1_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    integral1_carry__1_i_2
       (.I0(integral1__1_n_96),
        .I1(integral1_n_96),
        .O(integral1_carry__1_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    integral1_carry__1_i_3
       (.I0(integral1__1_n_97),
        .I1(integral1_n_97),
        .O(integral1_carry__1_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    integral1_carry__1_i_4
       (.I0(integral1__1_n_98),
        .I1(integral1_n_98),
        .O(integral1_carry__1_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 integral1_carry__2
       (.CI(integral1_carry__1_n_0),
        .CO({NLW_integral1_carry__2_CO_UNCONNECTED[3],integral1_carry__2_n_1,integral1_carry__2_n_2,integral1_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,integral1__1_n_92,integral1__1_n_93,integral1__1_n_94}),
        .O(integral1__1_2),
        .S({integral1_carry__2_i_1_n_0,integral1_carry__2_i_2_n_0,integral1_carry__2_i_3_n_0,integral1_carry__2_i_4_n_0}));
  LUT2 #(
    .INIT(4'h6)) 
    integral1_carry__2_i_1
       (.I0(integral1__1_n_91),
        .I1(integral1_n_91),
        .O(integral1_carry__2_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    integral1_carry__2_i_2
       (.I0(integral1__1_n_92),
        .I1(integral1_n_92),
        .O(integral1_carry__2_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    integral1_carry__2_i_3
       (.I0(integral1__1_n_93),
        .I1(integral1_n_93),
        .O(integral1_carry__2_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    integral1_carry__2_i_4
       (.I0(integral1__1_n_94),
        .I1(integral1_n_94),
        .O(integral1_carry__2_i_4_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    integral1_carry_i_1
       (.I0(integral1__1_n_103),
        .I1(integral1_n_103),
        .O(integral1_carry_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    integral1_carry_i_2
       (.I0(integral1__1_n_104),
        .I1(integral1_n_104),
        .O(integral1_carry_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    integral1_carry_i_3
       (.I0(integral1__1_n_105),
        .I1(integral1_n_105),
        .O(integral1_carry_i_3_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    integral1_i_1
       (.I0(integral1_i_25_0[3]),
        .I1(CO),
        .I2(dt00_in[16]),
        .O(sel0[16]));
  LUT3 #(
    .INIT(8'hE2)) 
    integral1_i_10
       (.I0(integral1_i_33_0[2]),
        .I1(CO),
        .I2(dt00_in[7]),
        .O(sel0[7]));
  LUT3 #(
    .INIT(8'hE2)) 
    integral1_i_11
       (.I0(integral1_i_33_0[1]),
        .I1(CO),
        .I2(dt00_in[6]),
        .O(sel0[6]));
  LUT3 #(
    .INIT(8'hE2)) 
    integral1_i_12
       (.I0(integral1_i_33_0[0]),
        .I1(CO),
        .I2(dt00_in[5]),
        .O(sel0[5]));
  LUT3 #(
    .INIT(8'hE2)) 
    integral1_i_13
       (.I0(integral1_i_38_0[3]),
        .I1(CO),
        .I2(dt00_in[4]),
        .O(sel0[4]));
  LUT3 #(
    .INIT(8'hE2)) 
    integral1_i_14
       (.I0(integral1_i_38_0[2]),
        .I1(CO),
        .I2(dt00_in[3]),
        .O(sel0[3]));
  LUT3 #(
    .INIT(8'hE2)) 
    integral1_i_15
       (.I0(integral1_i_38_0[1]),
        .I1(CO),
        .I2(dt00_in[2]),
        .O(sel0[2]));
  LUT3 #(
    .INIT(8'hE2)) 
    integral1_i_16
       (.I0(integral1_i_38_0[0]),
        .I1(CO),
        .I2(dt00_in[1]),
        .O(sel0[1]));
  LUT1 #(
    .INIT(2'h2)) 
    integral1_i_17
       (.I0(dt00_in[0]),
        .O(sel0[0]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 integral1_i_18
       (.CI(integral1_i_19_n_0),
        .CO({integral1_i_18_n_0,integral1_i_18_n_1,integral1_i_18_n_2,integral1_i_18_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(integral1_i_25_0),
        .S({integral1_i_22_n_0,integral1_i_23_n_0,integral1_i_24_n_0,integral1_i_25_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 integral1_i_19
       (.CI(integral1_i_20_n_0),
        .CO({integral1_i_19_n_0,integral1_i_19_n_1,integral1_i_19_n_2,integral1_i_19_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(integral1_i_29_0),
        .S({integral1_i_26_n_0,integral1_i_27_n_0,integral1_i_28_n_0,integral1_i_29_n_0}));
  LUT3 #(
    .INIT(8'hE2)) 
    integral1_i_2
       (.I0(integral1_i_25_0[2]),
        .I1(CO),
        .I2(dt00_in[15]),
        .O(sel0[15]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 integral1_i_20
       (.CI(integral1_i_21_n_0),
        .CO({integral1_i_20_n_0,integral1_i_20_n_1,integral1_i_20_n_2,integral1_i_20_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(integral1_i_33_0),
        .S({integral1_i_30_n_0,integral1_i_31_n_0,integral1_i_32_n_0,integral1_i_33_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 integral1_i_21
       (.CI(1'b0),
        .CO({integral1_i_21_n_0,integral1_i_21_n_1,integral1_i_21_n_2,integral1_i_21_n_3}),
        .CYINIT(integral1_i_34_n_0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(integral1_i_38_0),
        .S({integral1_i_35_n_0,integral1_i_36_n_0,integral1_i_37_n_0,integral1_i_38_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    integral1_i_22
       (.I0(dt00_in[16]),
        .O(integral1_i_22_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    integral1_i_23
       (.I0(dt00_in[15]),
        .O(integral1_i_23_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    integral1_i_24
       (.I0(dt00_in[14]),
        .O(integral1_i_24_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    integral1_i_25
       (.I0(dt00_in[13]),
        .O(integral1_i_25_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    integral1_i_26
       (.I0(dt00_in[12]),
        .O(integral1_i_26_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    integral1_i_27
       (.I0(dt00_in[11]),
        .O(integral1_i_27_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    integral1_i_28
       (.I0(dt00_in[10]),
        .O(integral1_i_28_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    integral1_i_29
       (.I0(dt00_in[9]),
        .O(integral1_i_29_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    integral1_i_3
       (.I0(integral1_i_25_0[1]),
        .I1(CO),
        .I2(dt00_in[14]),
        .O(sel0[14]));
  LUT1 #(
    .INIT(2'h1)) 
    integral1_i_30
       (.I0(dt00_in[8]),
        .O(integral1_i_30_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    integral1_i_31
       (.I0(dt00_in[7]),
        .O(integral1_i_31_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    integral1_i_32
       (.I0(dt00_in[6]),
        .O(integral1_i_32_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    integral1_i_33
       (.I0(dt00_in[5]),
        .O(integral1_i_33_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    integral1_i_34
       (.I0(dt00_in[0]),
        .O(integral1_i_34_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    integral1_i_35
       (.I0(dt00_in[4]),
        .O(integral1_i_35_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    integral1_i_36
       (.I0(dt00_in[3]),
        .O(integral1_i_36_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    integral1_i_37
       (.I0(dt00_in[2]),
        .O(integral1_i_37_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    integral1_i_38
       (.I0(dt00_in[1]),
        .O(integral1_i_38_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    integral1_i_4
       (.I0(integral1_i_25_0[0]),
        .I1(CO),
        .I2(dt00_in[13]),
        .O(sel0[13]));
  LUT3 #(
    .INIT(8'hE2)) 
    integral1_i_5
       (.I0(integral1_i_29_0[3]),
        .I1(CO),
        .I2(dt00_in[12]),
        .O(sel0[12]));
  LUT3 #(
    .INIT(8'hE2)) 
    integral1_i_6
       (.I0(integral1_i_29_0[2]),
        .I1(CO),
        .I2(dt00_in[11]),
        .O(sel0[11]));
  LUT3 #(
    .INIT(8'hE2)) 
    integral1_i_7
       (.I0(integral1_i_29_0[1]),
        .I1(CO),
        .I2(dt00_in[10]),
        .O(sel0[10]));
  LUT3 #(
    .INIT(8'hE2)) 
    integral1_i_8
       (.I0(integral1_i_29_0[0]),
        .I1(CO),
        .I2(dt00_in[9]),
        .O(sel0[9]));
  LUT3 #(
    .INIT(8'hE2)) 
    integral1_i_9
       (.I0(integral1_i_33_0[3]),
        .I1(CO),
        .I2(dt00_in[8]),
        .O(sel0[8]));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[0] 
       (.C(sys_clk),
        .CE(E),
        .D(D[0]),
        .Q(\integral_reg[31]_0 [0]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[10] 
       (.C(sys_clk),
        .CE(E),
        .D(D[10]),
        .Q(\integral_reg[31]_0 [10]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[11] 
       (.C(sys_clk),
        .CE(E),
        .D(D[11]),
        .Q(\integral_reg[31]_0 [11]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[12] 
       (.C(sys_clk),
        .CE(E),
        .D(D[12]),
        .Q(\integral_reg[31]_0 [12]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[13] 
       (.C(sys_clk),
        .CE(E),
        .D(D[13]),
        .Q(\integral_reg[31]_0 [13]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[14] 
       (.C(sys_clk),
        .CE(E),
        .D(D[14]),
        .Q(\integral_reg[31]_0 [14]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[15] 
       (.C(sys_clk),
        .CE(E),
        .D(D[15]),
        .Q(\integral_reg[31]_0 [15]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[16] 
       (.C(sys_clk),
        .CE(E),
        .D(D[16]),
        .Q(\integral_reg[31]_0 [16]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[17] 
       (.C(sys_clk),
        .CE(E),
        .D(D[17]),
        .Q(\integral_reg[31]_0 [17]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[18] 
       (.C(sys_clk),
        .CE(E),
        .D(D[18]),
        .Q(\integral_reg[31]_0 [18]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[19] 
       (.C(sys_clk),
        .CE(E),
        .D(D[19]),
        .Q(\integral_reg[31]_0 [19]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[1] 
       (.C(sys_clk),
        .CE(E),
        .D(D[1]),
        .Q(\integral_reg[31]_0 [1]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[20] 
       (.C(sys_clk),
        .CE(E),
        .D(D[20]),
        .Q(\integral_reg[31]_0 [20]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[21] 
       (.C(sys_clk),
        .CE(E),
        .D(D[21]),
        .Q(\integral_reg[31]_0 [21]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[22] 
       (.C(sys_clk),
        .CE(E),
        .D(D[22]),
        .Q(\integral_reg[31]_0 [22]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[23] 
       (.C(sys_clk),
        .CE(E),
        .D(D[23]),
        .Q(\integral_reg[31]_0 [23]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[24] 
       (.C(sys_clk),
        .CE(E),
        .D(D[24]),
        .Q(\integral_reg[31]_0 [24]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[25] 
       (.C(sys_clk),
        .CE(E),
        .D(D[25]),
        .Q(\integral_reg[31]_0 [25]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[26] 
       (.C(sys_clk),
        .CE(E),
        .D(D[26]),
        .Q(\integral_reg[31]_0 [26]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[27] 
       (.C(sys_clk),
        .CE(E),
        .D(D[27]),
        .Q(\integral_reg[31]_0 [27]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[28] 
       (.C(sys_clk),
        .CE(E),
        .D(D[28]),
        .Q(\integral_reg[31]_0 [28]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[29] 
       (.C(sys_clk),
        .CE(E),
        .D(D[29]),
        .Q(\integral_reg[31]_0 [29]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[2] 
       (.C(sys_clk),
        .CE(E),
        .D(D[2]),
        .Q(\integral_reg[31]_0 [2]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[30] 
       (.C(sys_clk),
        .CE(E),
        .D(D[30]),
        .Q(\integral_reg[31]_0 [30]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[31] 
       (.C(sys_clk),
        .CE(E),
        .D(D[31]),
        .Q(\integral_reg[31]_0 [31]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[3] 
       (.C(sys_clk),
        .CE(E),
        .D(D[3]),
        .Q(\integral_reg[31]_0 [3]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[4] 
       (.C(sys_clk),
        .CE(E),
        .D(D[4]),
        .Q(\integral_reg[31]_0 [4]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[5] 
       (.C(sys_clk),
        .CE(E),
        .D(D[5]),
        .Q(\integral_reg[31]_0 [5]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[6] 
       (.C(sys_clk),
        .CE(E),
        .D(D[6]),
        .Q(\integral_reg[31]_0 [6]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[7] 
       (.C(sys_clk),
        .CE(E),
        .D(D[7]),
        .Q(\integral_reg[31]_0 [7]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[8] 
       (.C(sys_clk),
        .CE(E),
        .D(D[8]),
        .Q(\integral_reg[31]_0 [8]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[9] 
       (.C(sys_clk),
        .CE(E),
        .D(D[9]),
        .Q(\integral_reg[31]_0 [9]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    ps_ready_reg
       (.C(sys_clk),
        .CE(1'b1),
        .D(ps_ready_0),
        .Q(E),
        .R(1'b0));
  LUT3 #(
    .INIT(8'h80)) 
    \saved_target_angle[31]_i_1 
       (.I0(clock_count_reg_n_0),
        .I1(new_target_angle_available_0),
        .I2(E),
        .O(saved_target_angle));
  FDRE #(
    .INIT(1'b0)) 
    \saved_target_angle_reg[0] 
       (.C(sys_clk),
        .CE(saved_target_angle),
        .D(target_angle_0[0]),
        .Q(\saved_target_angle_reg_n_0_[0] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_target_angle_reg[10] 
       (.C(sys_clk),
        .CE(saved_target_angle),
        .D(target_angle_0[10]),
        .Q(\saved_target_angle_reg_n_0_[10] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_target_angle_reg[11] 
       (.C(sys_clk),
        .CE(saved_target_angle),
        .D(target_angle_0[11]),
        .Q(\saved_target_angle_reg_n_0_[11] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_target_angle_reg[12] 
       (.C(sys_clk),
        .CE(saved_target_angle),
        .D(target_angle_0[12]),
        .Q(\saved_target_angle_reg_n_0_[12] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_target_angle_reg[13] 
       (.C(sys_clk),
        .CE(saved_target_angle),
        .D(target_angle_0[13]),
        .Q(\saved_target_angle_reg_n_0_[13] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_target_angle_reg[14] 
       (.C(sys_clk),
        .CE(saved_target_angle),
        .D(target_angle_0[14]),
        .Q(\saved_target_angle_reg_n_0_[14] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_target_angle_reg[15] 
       (.C(sys_clk),
        .CE(saved_target_angle),
        .D(target_angle_0[15]),
        .Q(\saved_target_angle_reg_n_0_[15] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_target_angle_reg[16] 
       (.C(sys_clk),
        .CE(saved_target_angle),
        .D(target_angle_0[16]),
        .Q(\saved_target_angle_reg_n_0_[16] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_target_angle_reg[17] 
       (.C(sys_clk),
        .CE(saved_target_angle),
        .D(target_angle_0[17]),
        .Q(\saved_target_angle_reg_n_0_[17] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_target_angle_reg[18] 
       (.C(sys_clk),
        .CE(saved_target_angle),
        .D(target_angle_0[18]),
        .Q(\saved_target_angle_reg_n_0_[18] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_target_angle_reg[19] 
       (.C(sys_clk),
        .CE(saved_target_angle),
        .D(target_angle_0[19]),
        .Q(\saved_target_angle_reg_n_0_[19] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_target_angle_reg[1] 
       (.C(sys_clk),
        .CE(saved_target_angle),
        .D(target_angle_0[1]),
        .Q(\saved_target_angle_reg_n_0_[1] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_target_angle_reg[20] 
       (.C(sys_clk),
        .CE(saved_target_angle),
        .D(target_angle_0[20]),
        .Q(\saved_target_angle_reg_n_0_[20] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_target_angle_reg[21] 
       (.C(sys_clk),
        .CE(saved_target_angle),
        .D(target_angle_0[21]),
        .Q(\saved_target_angle_reg_n_0_[21] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_target_angle_reg[22] 
       (.C(sys_clk),
        .CE(saved_target_angle),
        .D(target_angle_0[22]),
        .Q(\saved_target_angle_reg_n_0_[22] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_target_angle_reg[23] 
       (.C(sys_clk),
        .CE(saved_target_angle),
        .D(target_angle_0[23]),
        .Q(\saved_target_angle_reg_n_0_[23] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_target_angle_reg[24] 
       (.C(sys_clk),
        .CE(saved_target_angle),
        .D(target_angle_0[24]),
        .Q(\saved_target_angle_reg_n_0_[24] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_target_angle_reg[25] 
       (.C(sys_clk),
        .CE(saved_target_angle),
        .D(target_angle_0[25]),
        .Q(\saved_target_angle_reg_n_0_[25] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_target_angle_reg[26] 
       (.C(sys_clk),
        .CE(saved_target_angle),
        .D(target_angle_0[26]),
        .Q(\saved_target_angle_reg_n_0_[26] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_target_angle_reg[27] 
       (.C(sys_clk),
        .CE(saved_target_angle),
        .D(target_angle_0[27]),
        .Q(\saved_target_angle_reg_n_0_[27] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_target_angle_reg[28] 
       (.C(sys_clk),
        .CE(saved_target_angle),
        .D(target_angle_0[28]),
        .Q(\saved_target_angle_reg_n_0_[28] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_target_angle_reg[29] 
       (.C(sys_clk),
        .CE(saved_target_angle),
        .D(target_angle_0[29]),
        .Q(\saved_target_angle_reg_n_0_[29] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_target_angle_reg[2] 
       (.C(sys_clk),
        .CE(saved_target_angle),
        .D(target_angle_0[2]),
        .Q(\saved_target_angle_reg_n_0_[2] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_target_angle_reg[30] 
       (.C(sys_clk),
        .CE(saved_target_angle),
        .D(target_angle_0[30]),
        .Q(\saved_target_angle_reg_n_0_[30] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_target_angle_reg[31] 
       (.C(sys_clk),
        .CE(saved_target_angle),
        .D(target_angle_0[31]),
        .Q(\saved_target_angle_reg_n_0_[31] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_target_angle_reg[3] 
       (.C(sys_clk),
        .CE(saved_target_angle),
        .D(target_angle_0[3]),
        .Q(\saved_target_angle_reg_n_0_[3] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_target_angle_reg[4] 
       (.C(sys_clk),
        .CE(saved_target_angle),
        .D(target_angle_0[4]),
        .Q(\saved_target_angle_reg_n_0_[4] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_target_angle_reg[5] 
       (.C(sys_clk),
        .CE(saved_target_angle),
        .D(target_angle_0[5]),
        .Q(\saved_target_angle_reg_n_0_[5] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_target_angle_reg[6] 
       (.C(sys_clk),
        .CE(saved_target_angle),
        .D(target_angle_0[6]),
        .Q(\saved_target_angle_reg_n_0_[6] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_target_angle_reg[7] 
       (.C(sys_clk),
        .CE(saved_target_angle),
        .D(target_angle_0[7]),
        .Q(\saved_target_angle_reg_n_0_[7] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_target_angle_reg[8] 
       (.C(sys_clk),
        .CE(saved_target_angle),
        .D(target_angle_0[8]),
        .Q(\saved_target_angle_reg_n_0_[8] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_target_angle_reg[9] 
       (.C(sys_clk),
        .CE(saved_target_angle),
        .D(target_angle_0[9]),
        .Q(\saved_target_angle_reg_n_0_[9] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_saved_reg[0] 
       (.C(sys_clk),
        .CE(E),
        .D(timestamp_new_0[0]),
        .Q(\timestamp_saved_reg[31]_0 [0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_saved_reg[10] 
       (.C(sys_clk),
        .CE(E),
        .D(timestamp_new_0[10]),
        .Q(\timestamp_saved_reg[31]_0 [10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_saved_reg[11] 
       (.C(sys_clk),
        .CE(E),
        .D(timestamp_new_0[11]),
        .Q(\timestamp_saved_reg[31]_0 [11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_saved_reg[12] 
       (.C(sys_clk),
        .CE(E),
        .D(timestamp_new_0[12]),
        .Q(\timestamp_saved_reg[31]_0 [12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_saved_reg[13] 
       (.C(sys_clk),
        .CE(E),
        .D(timestamp_new_0[13]),
        .Q(\timestamp_saved_reg[31]_0 [13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_saved_reg[14] 
       (.C(sys_clk),
        .CE(E),
        .D(timestamp_new_0[14]),
        .Q(\timestamp_saved_reg[31]_0 [14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_saved_reg[15] 
       (.C(sys_clk),
        .CE(E),
        .D(timestamp_new_0[15]),
        .Q(\timestamp_saved_reg[31]_0 [15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_saved_reg[16] 
       (.C(sys_clk),
        .CE(E),
        .D(timestamp_new_0[16]),
        .Q(\timestamp_saved_reg[31]_0 [16]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_saved_reg[17] 
       (.C(sys_clk),
        .CE(E),
        .D(timestamp_new_0[17]),
        .Q(\timestamp_saved_reg[31]_0 [17]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_saved_reg[18] 
       (.C(sys_clk),
        .CE(E),
        .D(timestamp_new_0[18]),
        .Q(\timestamp_saved_reg[31]_0 [18]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_saved_reg[19] 
       (.C(sys_clk),
        .CE(E),
        .D(timestamp_new_0[19]),
        .Q(\timestamp_saved_reg[31]_0 [19]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_saved_reg[1] 
       (.C(sys_clk),
        .CE(E),
        .D(timestamp_new_0[1]),
        .Q(\timestamp_saved_reg[31]_0 [1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_saved_reg[20] 
       (.C(sys_clk),
        .CE(E),
        .D(timestamp_new_0[20]),
        .Q(\timestamp_saved_reg[31]_0 [20]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_saved_reg[21] 
       (.C(sys_clk),
        .CE(E),
        .D(timestamp_new_0[21]),
        .Q(\timestamp_saved_reg[31]_0 [21]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_saved_reg[22] 
       (.C(sys_clk),
        .CE(E),
        .D(timestamp_new_0[22]),
        .Q(\timestamp_saved_reg[31]_0 [22]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_saved_reg[23] 
       (.C(sys_clk),
        .CE(E),
        .D(timestamp_new_0[23]),
        .Q(\timestamp_saved_reg[31]_0 [23]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_saved_reg[24] 
       (.C(sys_clk),
        .CE(E),
        .D(timestamp_new_0[24]),
        .Q(\timestamp_saved_reg[31]_0 [24]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_saved_reg[25] 
       (.C(sys_clk),
        .CE(E),
        .D(timestamp_new_0[25]),
        .Q(\timestamp_saved_reg[31]_0 [25]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_saved_reg[26] 
       (.C(sys_clk),
        .CE(E),
        .D(timestamp_new_0[26]),
        .Q(\timestamp_saved_reg[31]_0 [26]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_saved_reg[27] 
       (.C(sys_clk),
        .CE(E),
        .D(timestamp_new_0[27]),
        .Q(\timestamp_saved_reg[31]_0 [27]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_saved_reg[28] 
       (.C(sys_clk),
        .CE(E),
        .D(timestamp_new_0[28]),
        .Q(\timestamp_saved_reg[31]_0 [28]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_saved_reg[29] 
       (.C(sys_clk),
        .CE(E),
        .D(timestamp_new_0[29]),
        .Q(\timestamp_saved_reg[31]_0 [29]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_saved_reg[2] 
       (.C(sys_clk),
        .CE(E),
        .D(timestamp_new_0[2]),
        .Q(\timestamp_saved_reg[31]_0 [2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_saved_reg[30] 
       (.C(sys_clk),
        .CE(E),
        .D(timestamp_new_0[30]),
        .Q(\timestamp_saved_reg[31]_0 [30]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_saved_reg[31] 
       (.C(sys_clk),
        .CE(E),
        .D(timestamp_new_0[31]),
        .Q(\timestamp_saved_reg[31]_0 [31]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_saved_reg[3] 
       (.C(sys_clk),
        .CE(E),
        .D(timestamp_new_0[3]),
        .Q(\timestamp_saved_reg[31]_0 [3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_saved_reg[4] 
       (.C(sys_clk),
        .CE(E),
        .D(timestamp_new_0[4]),
        .Q(\timestamp_saved_reg[31]_0 [4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_saved_reg[5] 
       (.C(sys_clk),
        .CE(E),
        .D(timestamp_new_0[5]),
        .Q(\timestamp_saved_reg[31]_0 [5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_saved_reg[6] 
       (.C(sys_clk),
        .CE(E),
        .D(timestamp_new_0[6]),
        .Q(\timestamp_saved_reg[31]_0 [6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_saved_reg[7] 
       (.C(sys_clk),
        .CE(E),
        .D(timestamp_new_0[7]),
        .Q(\timestamp_saved_reg[31]_0 [7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_saved_reg[8] 
       (.C(sys_clk),
        .CE(E),
        .D(timestamp_new_0[8]),
        .Q(\timestamp_saved_reg[31]_0 [8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_saved_reg[9] 
       (.C(sys_clk),
        .CE(E),
        .D(timestamp_new_0[9]),
        .Q(\timestamp_saved_reg[31]_0 [9]),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "pid_expand_time" *) 
module design_1_pid_expand_time_wrap_0_0_pid_expand_time
   (d_term_0,
    i_term_0,
    p_term_0,
    output_velocity_0,
    new_velocity_available_0,
    angle_0,
    timestamp_new_0,
    ps_ready_0,
    sys_clk,
    target_angle_0,
    new_target_angle_available_0,
    kp_in_0,
    ki_in_0,
    kd_in_0);
  output [31:0]d_term_0;
  output [31:0]i_term_0;
  output [24:0]p_term_0;
  output [31:0]output_velocity_0;
  output new_velocity_available_0;
  input [31:0]angle_0;
  input [31:0]timestamp_new_0;
  input ps_ready_0;
  input sys_clk;
  input [31:0]target_angle_0;
  input new_target_angle_available_0;
  input [7:0]kp_in_0;
  input [7:0]ki_in_0;
  input [7:0]kd_in_0;

  wire [31:0]angle_0;
  wire [31:0]d_term_0;
  wire [31:0]i_term_0;
  wire [31:0]initial_math_0_error_out;
  wire [31:0]initial_math_0_integral_out;
  wire initial_math_0_n_159;
  wire initial_math_0_n_160;
  wire initial_math_0_n_161;
  wire initial_math_0_n_162;
  wire initial_math_0_n_163;
  wire initial_math_0_n_164;
  wire initial_math_0_n_165;
  wire initial_math_0_n_166;
  wire initial_math_0_n_167;
  wire initial_math_0_n_168;
  wire initial_math_0_n_169;
  wire initial_math_0_n_170;
  wire initial_math_0_n_171;
  wire initial_math_0_n_172;
  wire initial_math_0_n_173;
  wire initial_math_0_n_174;
  wire initial_math_0_n_175;
  wire initial_math_0_n_176;
  wire initial_math_0_n_177;
  wire initial_math_0_n_178;
  wire initial_math_0_n_179;
  wire initial_math_0_n_180;
  wire initial_math_0_n_181;
  wire initial_math_0_n_182;
  wire initial_math_0_n_183;
  wire initial_math_0_n_184;
  wire initial_math_0_n_185;
  wire initial_math_0_n_186;
  wire initial_math_0_n_187;
  wire initial_math_0_n_188;
  wire initial_math_0_n_189;
  wire initial_math_0_n_190;
  wire initial_math_0_n_191;
  wire initial_math_0_n_192;
  wire initial_math_0_n_193;
  wire initial_math_0_n_34;
  wire initial_math_0_n_35;
  wire initial_math_0_n_36;
  wire initial_math_0_n_37;
  wire initial_math_0_n_38;
  wire initial_math_0_n_39;
  wire initial_math_0_n_40;
  wire initial_math_0_n_41;
  wire initial_math_0_n_42;
  wire initial_math_0_n_43;
  wire initial_math_0_n_44;
  wire initial_math_0_n_45;
  wire initial_math_0_n_46;
  wire initial_math_0_n_47;
  wire initial_math_0_n_48;
  wire initial_math_0_n_49;
  wire initial_math_0_n_50;
  wire initial_math_0_n_51;
  wire initial_math_0_n_52;
  wire initial_math_0_n_53;
  wire initial_math_0_n_54;
  wire initial_math_0_n_55;
  wire initial_math_0_n_56;
  wire initial_math_0_n_57;
  wire initial_math_0_n_58;
  wire initial_math_0_n_59;
  wire initial_math_0_n_60;
  wire initial_math_0_n_61;
  wire initial_math_0_n_62;
  wire initial_math_0_n_63;
  wire initial_math_0_n_64;
  wire initial_math_0_n_65;
  wire initial_math_0_n_66;
  wire initial_math_0_n_67;
  wire initial_math_0_n_68;
  wire initial_math_0_n_69;
  wire initial_math_0_n_70;
  wire initial_math_0_n_71;
  wire initial_math_0_n_72;
  wire initial_math_0_n_73;
  wire initial_math_0_n_74;
  wire initial_math_0_n_75;
  wire initial_math_0_n_76;
  wire initial_math_0_n_77;
  wire initial_math_0_n_78;
  wire initial_math_0_n_79;
  wire initial_math_0_n_80;
  wire initial_math_0_n_81;
  wire initial_math_0_n_82;
  wire initial_math_0_n_83;
  wire initial_math_0_n_84;
  wire initial_math_0_n_85;
  wire initial_math_0_n_86;
  wire initial_math_0_n_87;
  wire initial_math_0_n_88;
  wire initial_math_0_n_89;
  wire initial_math_0_n_90;
  wire initial_math_0_n_91;
  wire initial_math_0_n_92;
  wire initial_math_0_n_93;
  wire initial_math_0_n_94;
  wire initial_math_0_n_95;
  wire initial_math_0_n_96;
  wire initial_math_0_n_97;
  wire initial_math_0_ps_ready_out;
  wire [31:0]initial_math_0_timestamp_out;
  wire [31:1]\inst/dt0 ;
  wire [31:28]\inst/dt00_in ;
  wire \inst/dt1 ;
  wire \inst/error ;
  wire [24:0]\inst/error0 ;
  wire \inst/integral ;
  wire [31:28]\inst/sel0 ;
  wire [7:0]kd_in_0;
  wire [7:0]ki_in_0;
  wire [7:0]kp_in_0;
  wire new_target_angle_available_0;
  wire new_velocity_available_0;
  wire [31:0]output_velocity_0;
  wire [24:0]p_term_0;
  wire [31:0]prev_value_flip_flop_0_error_out;
  wire [30:0]prev_value_flip_flop_0_integral_out;
  wire prev_value_flip_flop_0_n_0;
  wire prev_value_flip_flop_0_n_1;
  wire prev_value_flip_flop_0_n_10;
  wire prev_value_flip_flop_0_n_100;
  wire prev_value_flip_flop_0_n_101;
  wire prev_value_flip_flop_0_n_102;
  wire prev_value_flip_flop_0_n_103;
  wire prev_value_flip_flop_0_n_104;
  wire prev_value_flip_flop_0_n_105;
  wire prev_value_flip_flop_0_n_106;
  wire prev_value_flip_flop_0_n_107;
  wire prev_value_flip_flop_0_n_108;
  wire prev_value_flip_flop_0_n_109;
  wire prev_value_flip_flop_0_n_11;
  wire prev_value_flip_flop_0_n_110;
  wire prev_value_flip_flop_0_n_111;
  wire prev_value_flip_flop_0_n_112;
  wire prev_value_flip_flop_0_n_113;
  wire prev_value_flip_flop_0_n_114;
  wire prev_value_flip_flop_0_n_115;
  wire prev_value_flip_flop_0_n_116;
  wire prev_value_flip_flop_0_n_117;
  wire prev_value_flip_flop_0_n_118;
  wire prev_value_flip_flop_0_n_119;
  wire prev_value_flip_flop_0_n_12;
  wire prev_value_flip_flop_0_n_120;
  wire prev_value_flip_flop_0_n_121;
  wire prev_value_flip_flop_0_n_122;
  wire prev_value_flip_flop_0_n_123;
  wire prev_value_flip_flop_0_n_124;
  wire prev_value_flip_flop_0_n_125;
  wire prev_value_flip_flop_0_n_126;
  wire prev_value_flip_flop_0_n_127;
  wire prev_value_flip_flop_0_n_128;
  wire prev_value_flip_flop_0_n_129;
  wire prev_value_flip_flop_0_n_13;
  wire prev_value_flip_flop_0_n_130;
  wire prev_value_flip_flop_0_n_131;
  wire prev_value_flip_flop_0_n_136;
  wire prev_value_flip_flop_0_n_137;
  wire prev_value_flip_flop_0_n_138;
  wire prev_value_flip_flop_0_n_139;
  wire prev_value_flip_flop_0_n_14;
  wire prev_value_flip_flop_0_n_140;
  wire prev_value_flip_flop_0_n_141;
  wire prev_value_flip_flop_0_n_142;
  wire prev_value_flip_flop_0_n_143;
  wire prev_value_flip_flop_0_n_144;
  wire prev_value_flip_flop_0_n_15;
  wire prev_value_flip_flop_0_n_16;
  wire prev_value_flip_flop_0_n_17;
  wire prev_value_flip_flop_0_n_18;
  wire prev_value_flip_flop_0_n_19;
  wire prev_value_flip_flop_0_n_2;
  wire prev_value_flip_flop_0_n_20;
  wire prev_value_flip_flop_0_n_21;
  wire prev_value_flip_flop_0_n_22;
  wire prev_value_flip_flop_0_n_23;
  wire prev_value_flip_flop_0_n_24;
  wire prev_value_flip_flop_0_n_25;
  wire prev_value_flip_flop_0_n_26;
  wire prev_value_flip_flop_0_n_27;
  wire prev_value_flip_flop_0_n_28;
  wire prev_value_flip_flop_0_n_29;
  wire prev_value_flip_flop_0_n_3;
  wire prev_value_flip_flop_0_n_30;
  wire prev_value_flip_flop_0_n_31;
  wire prev_value_flip_flop_0_n_32;
  wire prev_value_flip_flop_0_n_33;
  wire prev_value_flip_flop_0_n_34;
  wire prev_value_flip_flop_0_n_35;
  wire prev_value_flip_flop_0_n_4;
  wire prev_value_flip_flop_0_n_5;
  wire prev_value_flip_flop_0_n_6;
  wire prev_value_flip_flop_0_n_67;
  wire prev_value_flip_flop_0_n_68;
  wire prev_value_flip_flop_0_n_69;
  wire prev_value_flip_flop_0_n_7;
  wire prev_value_flip_flop_0_n_70;
  wire prev_value_flip_flop_0_n_71;
  wire prev_value_flip_flop_0_n_72;
  wire prev_value_flip_flop_0_n_73;
  wire prev_value_flip_flop_0_n_74;
  wire prev_value_flip_flop_0_n_75;
  wire prev_value_flip_flop_0_n_76;
  wire prev_value_flip_flop_0_n_77;
  wire prev_value_flip_flop_0_n_78;
  wire prev_value_flip_flop_0_n_79;
  wire prev_value_flip_flop_0_n_8;
  wire prev_value_flip_flop_0_n_80;
  wire prev_value_flip_flop_0_n_81;
  wire prev_value_flip_flop_0_n_82;
  wire prev_value_flip_flop_0_n_83;
  wire prev_value_flip_flop_0_n_84;
  wire prev_value_flip_flop_0_n_85;
  wire prev_value_flip_flop_0_n_86;
  wire prev_value_flip_flop_0_n_87;
  wire prev_value_flip_flop_0_n_88;
  wire prev_value_flip_flop_0_n_89;
  wire prev_value_flip_flop_0_n_9;
  wire prev_value_flip_flop_0_n_90;
  wire prev_value_flip_flop_0_n_91;
  wire prev_value_flip_flop_0_n_92;
  wire prev_value_flip_flop_0_n_93;
  wire prev_value_flip_flop_0_n_94;
  wire prev_value_flip_flop_0_n_95;
  wire prev_value_flip_flop_0_n_96;
  wire prev_value_flip_flop_0_n_97;
  wire prev_value_flip_flop_0_n_98;
  wire prev_value_flip_flop_0_n_99;
  wire ps_ready;
  wire ps_ready_0;
  wire sys_clk;
  wire [31:0]target_angle_0;
  wire term_calculation_0_n_100;
  wire term_calculation_0_n_101;
  wire term_calculation_0_n_90;
  wire term_calculation_0_n_91;
  wire term_calculation_0_n_92;
  wire term_calculation_0_n_93;
  wire term_calculation_0_n_94;
  wire term_calculation_0_n_95;
  wire term_calculation_0_n_96;
  wire term_calculation_0_n_97;
  wire term_calculation_0_n_98;
  wire term_calculation_0_n_99;
  wire [31:0]timestamp_new_0;

  (* X_CORE_INFO = "initial_math,Vivado 2021.1" *) 
  design_1_pid_expand_time_wrap_0_0_pid_expand_time_initial_math_0_0 initial_math_0
       (.B(\inst/sel0 ),
        .CO(\inst/dt1 ),
        .D({initial_math_0_n_66,initial_math_0_n_67,initial_math_0_n_68,initial_math_0_n_69,initial_math_0_n_70,initial_math_0_n_71,initial_math_0_n_72,initial_math_0_n_73,initial_math_0_n_74,initial_math_0_n_75,initial_math_0_n_76,initial_math_0_n_77,initial_math_0_n_78,initial_math_0_n_79,initial_math_0_n_80,initial_math_0_n_81,initial_math_0_n_82,initial_math_0_n_83,initial_math_0_n_84,initial_math_0_n_85,initial_math_0_n_86,initial_math_0_n_87,initial_math_0_n_88,initial_math_0_n_89,initial_math_0_n_90,initial_math_0_n_91,initial_math_0_n_92,initial_math_0_n_93,initial_math_0_n_94,initial_math_0_n_95,initial_math_0_n_96,initial_math_0_n_97}),
        .DI({prev_value_flip_flop_0_n_96,prev_value_flip_flop_0_n_97,prev_value_flip_flop_0_n_98,prev_value_flip_flop_0_n_99}),
        .I2({initial_math_0_error_out[31:25],\inst/error0 }),
        .O({initial_math_0_n_50,initial_math_0_n_51,initial_math_0_n_52,initial_math_0_n_53}),
        .P({initial_math_0_n_34,initial_math_0_n_35,initial_math_0_n_36,initial_math_0_n_37,initial_math_0_n_38,initial_math_0_n_39,initial_math_0_n_40,initial_math_0_n_41,initial_math_0_n_42,initial_math_0_n_43,initial_math_0_n_44,initial_math_0_n_45,initial_math_0_n_46,initial_math_0_n_47,initial_math_0_n_48,initial_math_0_n_49}),
        .Q(initial_math_0_error_out[24:0]),
        .S({prev_value_flip_flop_0_n_32,prev_value_flip_flop_0_n_33,prev_value_flip_flop_0_n_34,prev_value_flip_flop_0_n_35}),
        .SR(\inst/integral ),
        .angle_0(angle_0),
        .d_term0(prev_value_flip_flop_0_n_140),
        .d_term0_0(term_calculation_0_n_99),
        .d_term0_1(term_calculation_0_n_101),
        .d_term0_2(term_calculation_0_n_100),
        .d_term0_3(term_calculation_0_n_97),
        .d_term0_4(term_calculation_0_n_98),
        .derivative({initial_math_0_n_161,initial_math_0_n_162,initial_math_0_n_163,initial_math_0_n_164,initial_math_0_n_165,initial_math_0_n_166,initial_math_0_n_167,initial_math_0_n_168,initial_math_0_n_169,initial_math_0_n_170,initial_math_0_n_171,initial_math_0_n_172,initial_math_0_n_173,initial_math_0_n_174,initial_math_0_n_175,initial_math_0_n_176,initial_math_0_n_177,initial_math_0_n_178,initial_math_0_n_179,initial_math_0_n_180,initial_math_0_n_181,initial_math_0_n_182,initial_math_0_n_183,initial_math_0_n_184,initial_math_0_n_185,initial_math_0_n_186,initial_math_0_n_187,initial_math_0_n_188,initial_math_0_n_189,initial_math_0_n_190,initial_math_0_n_191,initial_math_0_n_192}),
        .derivative1__15({prev_value_flip_flop_0_n_141,prev_value_flip_flop_0_n_142,prev_value_flip_flop_0_n_143,prev_value_flip_flop_0_n_144}),
        .derivative1__15_0(prev_value_flip_flop_0_n_138),
        .derivative1__15_1(prev_value_flip_flop_0_n_137),
        .derivative1__15_2(prev_value_flip_flop_0_n_136),
        .derivative1__16(prev_value_flip_flop_0_n_95),
        .derivative1_i_13(initial_math_0_n_159),
        .derivative1_i_13_0(initial_math_0_n_160),
        .derivative1_i_3__5(prev_value_flip_flop_0_n_139),
        .dt0(\inst/dt0 ),
        .dt1_carry__0({prev_value_flip_flop_0_n_100,prev_value_flip_flop_0_n_101,prev_value_flip_flop_0_n_102,prev_value_flip_flop_0_n_103}),
        .dt1_carry__0_0({prev_value_flip_flop_0_n_104,prev_value_flip_flop_0_n_105,prev_value_flip_flop_0_n_106,prev_value_flip_flop_0_n_107}),
        .dt1_carry__1({prev_value_flip_flop_0_n_108,prev_value_flip_flop_0_n_109,prev_value_flip_flop_0_n_110,prev_value_flip_flop_0_n_111}),
        .dt1_carry__1_0({prev_value_flip_flop_0_n_112,prev_value_flip_flop_0_n_113,prev_value_flip_flop_0_n_114,prev_value_flip_flop_0_n_115}),
        .dt1_carry__2({prev_value_flip_flop_0_n_116,prev_value_flip_flop_0_n_117,prev_value_flip_flop_0_n_118,prev_value_flip_flop_0_n_119}),
        .dt1_carry__2_0({prev_value_flip_flop_0_n_120,prev_value_flip_flop_0_n_121,prev_value_flip_flop_0_n_122,prev_value_flip_flop_0_n_123}),
        .error(prev_value_flip_flop_0_error_out),
        .error_0(\inst/error ),
        .initial_math_0_ps_ready_out(initial_math_0_ps_ready_out),
        .integral1__0({prev_value_flip_flop_0_n_124,prev_value_flip_flop_0_n_125,prev_value_flip_flop_0_n_126,prev_value_flip_flop_0_n_127}),
        .integral1__0_0({prev_value_flip_flop_0_n_128,prev_value_flip_flop_0_n_129,prev_value_flip_flop_0_n_130,prev_value_flip_flop_0_n_131}),
        .integral1__0_1({prev_value_flip_flop_0_n_0,prev_value_flip_flop_0_n_1,prev_value_flip_flop_0_n_2,prev_value_flip_flop_0_n_3}),
        .integral1__0_2({prev_value_flip_flop_0_n_4,prev_value_flip_flop_0_n_5,prev_value_flip_flop_0_n_6,prev_value_flip_flop_0_n_7}),
        .integral1__0_3({prev_value_flip_flop_0_n_8,prev_value_flip_flop_0_n_9,prev_value_flip_flop_0_n_10,prev_value_flip_flop_0_n_11}),
        .integral1__0_4({prev_value_flip_flop_0_n_12,prev_value_flip_flop_0_n_13,prev_value_flip_flop_0_n_14,prev_value_flip_flop_0_n_15}),
        .integral1__1({initial_math_0_n_54,initial_math_0_n_55,initial_math_0_n_56,initial_math_0_n_57}),
        .integral1__1_0({initial_math_0_n_58,initial_math_0_n_59,initial_math_0_n_60,initial_math_0_n_61}),
        .integral1__1_1({initial_math_0_n_62,initial_math_0_n_63,initial_math_0_n_64,initial_math_0_n_65}),
        .integral1__1_2({prev_value_flip_flop_0_n_16,prev_value_flip_flop_0_n_17,prev_value_flip_flop_0_n_18,prev_value_flip_flop_0_n_19}),
        .integral1__1_3({prev_value_flip_flop_0_n_20,prev_value_flip_flop_0_n_21,prev_value_flip_flop_0_n_22,prev_value_flip_flop_0_n_23}),
        .integral1__1_4({prev_value_flip_flop_0_n_24,prev_value_flip_flop_0_n_25,prev_value_flip_flop_0_n_26,prev_value_flip_flop_0_n_27}),
        .integral1__1_5({prev_value_flip_flop_0_n_28,prev_value_flip_flop_0_n_29,prev_value_flip_flop_0_n_30,prev_value_flip_flop_0_n_31}),
        .\integral_reg[11] ({prev_value_flip_flop_0_n_71,prev_value_flip_flop_0_n_72,prev_value_flip_flop_0_n_73,prev_value_flip_flop_0_n_74}),
        .\integral_reg[15] ({prev_value_flip_flop_0_n_75,prev_value_flip_flop_0_n_76,prev_value_flip_flop_0_n_77,prev_value_flip_flop_0_n_78}),
        .\integral_reg[19] ({prev_value_flip_flop_0_n_79,prev_value_flip_flop_0_n_80,prev_value_flip_flop_0_n_81,prev_value_flip_flop_0_n_82}),
        .\integral_reg[23] ({prev_value_flip_flop_0_n_83,prev_value_flip_flop_0_n_84,prev_value_flip_flop_0_n_85,prev_value_flip_flop_0_n_86}),
        .\integral_reg[27] ({prev_value_flip_flop_0_n_87,prev_value_flip_flop_0_n_88,prev_value_flip_flop_0_n_89,prev_value_flip_flop_0_n_90}),
        .\integral_reg[31] (initial_math_0_integral_out),
        .\integral_reg[31]_0 ({prev_value_flip_flop_0_n_91,prev_value_flip_flop_0_n_92,prev_value_flip_flop_0_n_93,prev_value_flip_flop_0_n_94}),
        .\integral_reg[7] ({prev_value_flip_flop_0_n_67,prev_value_flip_flop_0_n_68,prev_value_flip_flop_0_n_69,prev_value_flip_flop_0_n_70}),
        .new_target_angle_available_0(new_target_angle_available_0),
        .prev_value_flip_flop_0_integral_out(prev_value_flip_flop_0_integral_out),
        .ps_ready_0(ps_ready_0),
        .ps_ready_reg(initial_math_0_n_193),
        .sys_clk(sys_clk),
        .target_angle_0(target_angle_0),
        .timestamp_new_0(timestamp_new_0),
        .\timestamp_new_0[30] (\inst/dt00_in ),
        .\timestamp_saved_reg[31] (initial_math_0_timestamp_out));
  (* X_CORE_INFO = "prev_value_flip_flop,Vivado 2021.1" *) 
  design_1_pid_expand_time_wrap_0_0_pid_expand_time_prev_value_flip_flop_0_0 prev_value_flip_flop_0
       (.B(\inst/sel0 ),
        .CO(\inst/dt1 ),
        .D(initial_math_0_error_out),
        .DI({prev_value_flip_flop_0_n_96,prev_value_flip_flop_0_n_97,prev_value_flip_flop_0_n_98,prev_value_flip_flop_0_n_99}),
        .O({initial_math_0_n_50,initial_math_0_n_51,initial_math_0_n_52,initial_math_0_n_53}),
        .P({initial_math_0_n_34,initial_math_0_n_35,initial_math_0_n_36,initial_math_0_n_37,initial_math_0_n_38,initial_math_0_n_39,initial_math_0_n_40,initial_math_0_n_41,initial_math_0_n_42,initial_math_0_n_43,initial_math_0_n_44,initial_math_0_n_45,initial_math_0_n_46,initial_math_0_n_47,initial_math_0_n_48,initial_math_0_n_49}),
        .Q(prev_value_flip_flop_0_error_out),
        .S({prev_value_flip_flop_0_n_32,prev_value_flip_flop_0_n_33,prev_value_flip_flop_0_n_34,prev_value_flip_flop_0_n_35}),
        .derivative1__6(initial_math_0_n_160),
        .derivative1_i_12(prev_value_flip_flop_0_n_95),
        .derivative1_i_3__6(initial_math_0_n_159),
        .dt0(\inst/dt0 [31:28]),
        .integral1__1(\inst/dt00_in ),
        .\integral_reg[11] ({prev_value_flip_flop_0_n_71,prev_value_flip_flop_0_n_72,prev_value_flip_flop_0_n_73,prev_value_flip_flop_0_n_74}),
        .\integral_reg[15] ({prev_value_flip_flop_0_n_75,prev_value_flip_flop_0_n_76,prev_value_flip_flop_0_n_77,prev_value_flip_flop_0_n_78}),
        .\integral_reg[19] ({prev_value_flip_flop_0_n_79,prev_value_flip_flop_0_n_80,prev_value_flip_flop_0_n_81,prev_value_flip_flop_0_n_82}),
        .\integral_reg[23] ({prev_value_flip_flop_0_n_83,prev_value_flip_flop_0_n_84,prev_value_flip_flop_0_n_85,prev_value_flip_flop_0_n_86}),
        .\integral_reg[23]_0 ({initial_math_0_n_54,initial_math_0_n_55,initial_math_0_n_56,initial_math_0_n_57}),
        .\integral_reg[27] ({prev_value_flip_flop_0_n_87,prev_value_flip_flop_0_n_88,prev_value_flip_flop_0_n_89,prev_value_flip_flop_0_n_90}),
        .\integral_reg[27]_0 ({initial_math_0_n_58,initial_math_0_n_59,initial_math_0_n_60,initial_math_0_n_61}),
        .\integral_reg[30] (prev_value_flip_flop_0_integral_out),
        .\integral_reg[31] ({prev_value_flip_flop_0_n_91,prev_value_flip_flop_0_n_92,prev_value_flip_flop_0_n_93,prev_value_flip_flop_0_n_94}),
        .\integral_reg[31]_0 ({initial_math_0_n_62,initial_math_0_n_63,initial_math_0_n_64,initial_math_0_n_65}),
        .\integral_reg[31]_1 (initial_math_0_integral_out),
        .\integral_reg[7] ({prev_value_flip_flop_0_n_67,prev_value_flip_flop_0_n_68,prev_value_flip_flop_0_n_69,prev_value_flip_flop_0_n_70}),
        .new_target_angle_available_0(new_target_angle_available_0),
        .sys_clk(sys_clk),
        .timestamp_new_0(timestamp_new_0),
        .\timestamp_new_0[11] ({prev_value_flip_flop_0_n_8,prev_value_flip_flop_0_n_9,prev_value_flip_flop_0_n_10,prev_value_flip_flop_0_n_11}),
        .\timestamp_new_0[15] ({prev_value_flip_flop_0_n_12,prev_value_flip_flop_0_n_13,prev_value_flip_flop_0_n_14,prev_value_flip_flop_0_n_15}),
        .\timestamp_new_0[15]_0 ({prev_value_flip_flop_0_n_108,prev_value_flip_flop_0_n_109,prev_value_flip_flop_0_n_110,prev_value_flip_flop_0_n_111}),
        .\timestamp_new_0[15]_1 ({prev_value_flip_flop_0_n_112,prev_value_flip_flop_0_n_113,prev_value_flip_flop_0_n_114,prev_value_flip_flop_0_n_115}),
        .\timestamp_new_0[19] ({prev_value_flip_flop_0_n_16,prev_value_flip_flop_0_n_17,prev_value_flip_flop_0_n_18,prev_value_flip_flop_0_n_19}),
        .\timestamp_new_0[23] ({prev_value_flip_flop_0_n_20,prev_value_flip_flop_0_n_21,prev_value_flip_flop_0_n_22,prev_value_flip_flop_0_n_23}),
        .\timestamp_new_0[23]_0 ({prev_value_flip_flop_0_n_116,prev_value_flip_flop_0_n_117,prev_value_flip_flop_0_n_118,prev_value_flip_flop_0_n_119}),
        .\timestamp_new_0[23]_1 ({prev_value_flip_flop_0_n_120,prev_value_flip_flop_0_n_121,prev_value_flip_flop_0_n_122,prev_value_flip_flop_0_n_123}),
        .\timestamp_new_0[27] ({prev_value_flip_flop_0_n_24,prev_value_flip_flop_0_n_25,prev_value_flip_flop_0_n_26,prev_value_flip_flop_0_n_27}),
        .\timestamp_new_0[30]_0 (prev_value_flip_flop_0_n_137),
        .\timestamp_new_0[30]_1 (prev_value_flip_flop_0_n_138),
        .\timestamp_new_0[30]_2 (prev_value_flip_flop_0_n_139),
        .\timestamp_new_0[30]_3 (prev_value_flip_flop_0_n_140),
        .\timestamp_new_0[30]_4 ({prev_value_flip_flop_0_n_141,prev_value_flip_flop_0_n_142,prev_value_flip_flop_0_n_143,prev_value_flip_flop_0_n_144}),
        .\timestamp_new_0[31] ({prev_value_flip_flop_0_n_28,prev_value_flip_flop_0_n_29,prev_value_flip_flop_0_n_30,prev_value_flip_flop_0_n_31}),
        .\timestamp_new_0[31]_0 ({prev_value_flip_flop_0_n_124,prev_value_flip_flop_0_n_125,prev_value_flip_flop_0_n_126,prev_value_flip_flop_0_n_127}),
        .\timestamp_new_0[31]_1 ({prev_value_flip_flop_0_n_128,prev_value_flip_flop_0_n_129,prev_value_flip_flop_0_n_130,prev_value_flip_flop_0_n_131}),
        .\timestamp_new_0[3] ({prev_value_flip_flop_0_n_0,prev_value_flip_flop_0_n_1,prev_value_flip_flop_0_n_2,prev_value_flip_flop_0_n_3}),
        .\timestamp_new_0[7] ({prev_value_flip_flop_0_n_4,prev_value_flip_flop_0_n_5,prev_value_flip_flop_0_n_6,prev_value_flip_flop_0_n_7}),
        .\timestamp_new_0[7]_0 ({prev_value_flip_flop_0_n_100,prev_value_flip_flop_0_n_101,prev_value_flip_flop_0_n_102,prev_value_flip_flop_0_n_103}),
        .\timestamp_new_0[7]_1 ({prev_value_flip_flop_0_n_104,prev_value_flip_flop_0_n_105,prev_value_flip_flop_0_n_106,prev_value_flip_flop_0_n_107}),
        .timestamp_new_0_30_sp_1(prev_value_flip_flop_0_n_136),
        .\timestamp_reg[31] (initial_math_0_timestamp_out));
  (* X_CORE_INFO = "term_calculation,Vivado 2021.1" *) 
  design_1_pid_expand_time_wrap_0_0_pid_expand_time_term_calculation_0_0 term_calculation_0
       (.D({initial_math_0_n_66,initial_math_0_n_67,initial_math_0_n_68,initial_math_0_n_69,initial_math_0_n_70,initial_math_0_n_71,initial_math_0_n_72,initial_math_0_n_73,initial_math_0_n_74,initial_math_0_n_75,initial_math_0_n_76,initial_math_0_n_77,initial_math_0_n_78,initial_math_0_n_79,initial_math_0_n_80,initial_math_0_n_81,initial_math_0_n_82,initial_math_0_n_83,initial_math_0_n_84,initial_math_0_n_85,initial_math_0_n_86,initial_math_0_n_87,initial_math_0_n_88,initial_math_0_n_89,initial_math_0_n_90,initial_math_0_n_91,initial_math_0_n_92,initial_math_0_n_93,initial_math_0_n_94,initial_math_0_n_95,initial_math_0_n_96,initial_math_0_n_97}),
        .DI(term_calculation_0_n_96),
        .I2(\inst/error0 ),
        .S({term_calculation_0_n_90,term_calculation_0_n_91,term_calculation_0_n_92}),
        .SR(\inst/integral ),
        .d_term0(initial_math_0_n_193),
        .d_term_0(d_term_0),
        .derivative({initial_math_0_n_161,initial_math_0_n_162,initial_math_0_n_163,initial_math_0_n_164,initial_math_0_n_165,initial_math_0_n_166,initial_math_0_n_167,initial_math_0_n_168,initial_math_0_n_169,initial_math_0_n_170,initial_math_0_n_171,initial_math_0_n_172,initial_math_0_n_173,initial_math_0_n_174,initial_math_0_n_175,initial_math_0_n_176,initial_math_0_n_177,initial_math_0_n_178,initial_math_0_n_179,initial_math_0_n_180,initial_math_0_n_181,initial_math_0_n_182,initial_math_0_n_183,initial_math_0_n_184,initial_math_0_n_185,initial_math_0_n_186,initial_math_0_n_187,initial_math_0_n_188,initial_math_0_n_189,initial_math_0_n_190,initial_math_0_n_191,initial_math_0_n_192}),
        .dt0(\inst/dt0 [30:1]),
        .error(\inst/error ),
        .i_term_0(i_term_0),
        .\i_term_interim_reg[6] ({term_calculation_0_n_93,term_calculation_0_n_94,term_calculation_0_n_95}),
        .initial_math_0_ps_ready_out(initial_math_0_ps_ready_out),
        .integral1__1_i_16(term_calculation_0_n_101),
        .integral1__1_i_18(term_calculation_0_n_99),
        .integral1__1_i_19(term_calculation_0_n_100),
        .integral1_i_19(term_calculation_0_n_97),
        .integral1_i_20(term_calculation_0_n_98),
        .kd_in_0(kd_in_0),
        .ki_in_0(ki_in_0),
        .kp_in_0(kp_in_0),
        .p_term_0(p_term_0),
        .ps_ready(ps_ready),
        .sys_clk(sys_clk));
  (* X_CORE_INFO = "velocity_calculation,Vivado 2021.1" *) 
  design_1_pid_expand_time_wrap_0_0_pid_expand_time_velocity_calculation_0_0 velocity_calculation_0
       (.DI(term_calculation_0_n_96),
        .E(ps_ready),
        .S({term_calculation_0_n_90,term_calculation_0_n_91,term_calculation_0_n_92}),
        .d_term_0({d_term_0[31:7],d_term_0[5:0]}),
        .i_term_0({i_term_0[31:7],i_term_0[5:0]}),
        .new_velocity_available_0(new_velocity_available_0),
        .output_velocity_0(output_velocity_0),
        .p_term_0(p_term_0),
        .sys_clk(sys_clk),
        .\velocity_reg[7] ({term_calculation_0_n_93,term_calculation_0_n_94,term_calculation_0_n_95}));
endmodule

(* ORIG_REF_NAME = "pid_expand_time_initial_math_0_0" *) 
module design_1_pid_expand_time_wrap_0_0_pid_expand_time_initial_math_0_0
   (initial_math_0_ps_ready_out,
    error_0,
    I2,
    P,
    O,
    integral1__1,
    integral1__1_0,
    integral1__1_1,
    D,
    CO,
    \timestamp_new_0[30] ,
    Q,
    dt0,
    derivative1_i_13,
    derivative1_i_13_0,
    derivative,
    ps_ready_reg,
    SR,
    \integral_reg[31] ,
    \timestamp_saved_reg[31] ,
    ps_ready_0,
    sys_clk,
    B,
    prev_value_flip_flop_0_integral_out,
    S,
    \integral_reg[7] ,
    \integral_reg[11] ,
    \integral_reg[15] ,
    \integral_reg[19] ,
    \integral_reg[23] ,
    \integral_reg[27] ,
    \integral_reg[31]_0 ,
    DI,
    derivative1__15,
    dt1_carry__0,
    dt1_carry__0_0,
    dt1_carry__1,
    dt1_carry__1_0,
    dt1_carry__2,
    dt1_carry__2_0,
    integral1__0,
    integral1__0_0,
    timestamp_new_0,
    integral1__0_1,
    integral1__0_2,
    integral1__0_3,
    integral1__0_4,
    integral1__1_2,
    integral1__1_3,
    integral1__1_4,
    integral1__1_5,
    new_target_angle_available_0,
    angle_0,
    error,
    derivative1_i_3__5,
    d_term0,
    d_term0_0,
    d_term0_1,
    d_term0_2,
    d_term0_3,
    d_term0_4,
    derivative1__15_0,
    derivative1__15_1,
    derivative1__15_2,
    derivative1__16,
    target_angle_0);
  output initial_math_0_ps_ready_out;
  output error_0;
  output [31:0]I2;
  output [15:0]P;
  output [3:0]O;
  output [3:0]integral1__1;
  output [3:0]integral1__1_0;
  output [3:0]integral1__1_1;
  output [31:0]D;
  output [0:0]CO;
  output [3:0]\timestamp_new_0[30] ;
  output [24:0]Q;
  output [30:0]dt0;
  output [0:0]derivative1_i_13;
  output [0:0]derivative1_i_13_0;
  output [31:0]derivative;
  output ps_ready_reg;
  output [0:0]SR;
  output [31:0]\integral_reg[31] ;
  output [31:0]\timestamp_saved_reg[31] ;
  input ps_ready_0;
  input sys_clk;
  input [3:0]B;
  input [30:0]prev_value_flip_flop_0_integral_out;
  input [3:0]S;
  input [3:0]\integral_reg[7] ;
  input [3:0]\integral_reg[11] ;
  input [3:0]\integral_reg[15] ;
  input [3:0]\integral_reg[19] ;
  input [3:0]\integral_reg[23] ;
  input [3:0]\integral_reg[27] ;
  input [3:0]\integral_reg[31]_0 ;
  input [3:0]DI;
  input [3:0]derivative1__15;
  input [3:0]dt1_carry__0;
  input [3:0]dt1_carry__0_0;
  input [3:0]dt1_carry__1;
  input [3:0]dt1_carry__1_0;
  input [3:0]dt1_carry__2;
  input [3:0]dt1_carry__2_0;
  input [3:0]integral1__0;
  input [3:0]integral1__0_0;
  input [31:0]timestamp_new_0;
  input [3:0]integral1__0_1;
  input [3:0]integral1__0_2;
  input [3:0]integral1__0_3;
  input [3:0]integral1__0_4;
  input [3:0]integral1__1_2;
  input [3:0]integral1__1_3;
  input [3:0]integral1__1_4;
  input [3:0]integral1__1_5;
  input new_target_angle_available_0;
  input [31:0]angle_0;
  input [31:0]error;
  input [0:0]derivative1_i_3__5;
  input d_term0;
  input d_term0_0;
  input d_term0_1;
  input d_term0_2;
  input d_term0_3;
  input d_term0_4;
  input derivative1__15_0;
  input derivative1__15_1;
  input derivative1__15_2;
  input [0:0]derivative1__16;
  input [31:0]target_angle_0;

  wire [3:0]B;
  wire [0:0]CO;
  wire [31:0]D;
  wire [3:0]DI;
  wire [31:0]I2;
  wire [3:0]O;
  wire [15:0]P;
  wire [24:0]Q;
  wire [3:0]S;
  wire [0:0]SR;
  wire [31:0]angle_0;
  wire d_term0;
  wire d_term0_0;
  wire d_term0_1;
  wire d_term0_2;
  wire d_term0_3;
  wire d_term0_4;
  wire [31:0]derivative;
  wire [3:0]derivative1__15;
  wire derivative1__15_0;
  wire derivative1__15_1;
  wire derivative1__15_2;
  wire [0:0]derivative1__16;
  wire [0:0]derivative1_i_13;
  wire [0:0]derivative1_i_13_0;
  wire [0:0]derivative1_i_3__5;
  wire [30:0]dt0;
  wire [3:0]dt1_carry__0;
  wire [3:0]dt1_carry__0_0;
  wire [3:0]dt1_carry__1;
  wire [3:0]dt1_carry__1_0;
  wire [3:0]dt1_carry__2;
  wire [3:0]dt1_carry__2_0;
  wire [31:0]error;
  wire error_0;
  wire initial_math_0_ps_ready_out;
  wire [3:0]integral1__0;
  wire [3:0]integral1__0_0;
  wire [3:0]integral1__0_1;
  wire [3:0]integral1__0_2;
  wire [3:0]integral1__0_3;
  wire [3:0]integral1__0_4;
  wire [3:0]integral1__1;
  wire [3:0]integral1__1_0;
  wire [3:0]integral1__1_1;
  wire [3:0]integral1__1_2;
  wire [3:0]integral1__1_3;
  wire [3:0]integral1__1_4;
  wire [3:0]integral1__1_5;
  wire [3:0]\integral_reg[11] ;
  wire [3:0]\integral_reg[15] ;
  wire [3:0]\integral_reg[19] ;
  wire [3:0]\integral_reg[23] ;
  wire [3:0]\integral_reg[27] ;
  wire [31:0]\integral_reg[31] ;
  wire [3:0]\integral_reg[31]_0 ;
  wire [3:0]\integral_reg[7] ;
  wire new_target_angle_available_0;
  wire [30:0]prev_value_flip_flop_0_integral_out;
  wire ps_ready_0;
  wire ps_ready_reg;
  wire sys_clk;
  wire [31:0]target_angle_0;
  wire [31:0]timestamp_new_0;
  wire [3:0]\timestamp_new_0[30] ;
  wire [31:0]\timestamp_saved_reg[31] ;

  design_1_pid_expand_time_wrap_0_0_initial_math inst
       (.B(B),
        .CO(CO),
        .D(D),
        .DI(DI),
        .E(initial_math_0_ps_ready_out),
        .I2(I2),
        .O(O),
        .P(P),
        .Q(Q),
        .S(S),
        .SR(SR),
        .angle_0(angle_0),
        .d_term0(d_term0),
        .d_term0_0(d_term0_0),
        .d_term0_1(d_term0_1),
        .d_term0_2(d_term0_2),
        .d_term0_3(d_term0_3),
        .d_term0_4(d_term0_4),
        .derivative(derivative),
        .derivative1__15_0(derivative1__15),
        .derivative1__15_1(derivative1__15_0),
        .derivative1__15_2(derivative1__15_1),
        .derivative1__15_3(derivative1__15_2),
        .derivative1__16_0(derivative1__16),
        .derivative1_i_13_0(derivative1_i_13),
        .derivative1_i_13_1(derivative1_i_13_0),
        .derivative1_i_3__5_0(derivative1_i_3__5),
        .dt0(dt0[27:24]),
        .dt1_carry__0_0(dt1_carry__0),
        .dt1_carry__0_1(dt1_carry__0_0),
        .dt1_carry__1_0(dt1_carry__1),
        .dt1_carry__1_1(dt1_carry__1_0),
        .dt1_carry__2_0(dt1_carry__2),
        .dt1_carry__2_1(dt1_carry__2_0),
        .error(error),
        .integral1__0_0(integral1__0),
        .integral1__0_1(integral1__0_0),
        .integral1__0_2(integral1__0_1),
        .integral1__0_3(integral1__0_2),
        .integral1__0_4(integral1__0_3),
        .integral1__0_5(integral1__0_4),
        .integral1__1_0(integral1__1),
        .integral1__1_1(integral1__1_0),
        .integral1__1_2(integral1__1_1),
        .integral1__1_3(integral1__1_2),
        .integral1__1_4(integral1__1_3),
        .integral1__1_5(integral1__1_4),
        .integral1__1_6(integral1__1_5),
        .integral1__1_i_22_0(dt0[30:28]),
        .integral1__1_i_30_0(dt0[23:20]),
        .integral1__1_i_34_0(dt0[19:16]),
        .integral1_i_25_0(dt0[15:12]),
        .integral1_i_29_0(dt0[11:8]),
        .integral1_i_33_0(dt0[7:4]),
        .integral1_i_38_0(dt0[3:0]),
        .\integral_reg[11]_0 (\integral_reg[11] ),
        .\integral_reg[15]_0 (\integral_reg[15] ),
        .\integral_reg[19]_0 (\integral_reg[19] ),
        .\integral_reg[23]_0 (\integral_reg[23] ),
        .\integral_reg[27]_0 (\integral_reg[27] ),
        .\integral_reg[31]_0 (\integral_reg[31] ),
        .\integral_reg[31]_1 (\integral_reg[31]_0 ),
        .\integral_reg[7]_0 (\integral_reg[7] ),
        .new_target_angle_available_0(new_target_angle_available_0),
        .prev_value_flip_flop_0_integral_out(prev_value_flip_flop_0_integral_out),
        .ps_ready_0(ps_ready_0),
        .ps_ready_reg_0(error_0),
        .ps_ready_reg_1(ps_ready_reg),
        .sys_clk(sys_clk),
        .target_angle_0(target_angle_0),
        .timestamp_new_0(timestamp_new_0),
        .\timestamp_new_0[30] (\timestamp_new_0[30] ),
        .\timestamp_saved_reg[31]_0 (\timestamp_saved_reg[31] ));
endmodule

(* ORIG_REF_NAME = "pid_expand_time_prev_value_flip_flop_0_0" *) 
module design_1_pid_expand_time_wrap_0_0_pid_expand_time_prev_value_flip_flop_0_0
   (\timestamp_new_0[3] ,
    \timestamp_new_0[7] ,
    \timestamp_new_0[11] ,
    \timestamp_new_0[15] ,
    \timestamp_new_0[19] ,
    \timestamp_new_0[23] ,
    \timestamp_new_0[27] ,
    \timestamp_new_0[31] ,
    S,
    \integral_reg[30] ,
    \integral_reg[7] ,
    \integral_reg[11] ,
    \integral_reg[15] ,
    \integral_reg[19] ,
    \integral_reg[23] ,
    \integral_reg[27] ,
    \integral_reg[31] ,
    derivative1_i_12,
    DI,
    \timestamp_new_0[7]_0 ,
    \timestamp_new_0[7]_1 ,
    \timestamp_new_0[15]_0 ,
    \timestamp_new_0[15]_1 ,
    \timestamp_new_0[23]_0 ,
    \timestamp_new_0[23]_1 ,
    \timestamp_new_0[31]_0 ,
    \timestamp_new_0[31]_1 ,
    B,
    timestamp_new_0_30_sp_1,
    \timestamp_new_0[30]_0 ,
    \timestamp_new_0[30]_1 ,
    \timestamp_new_0[30]_2 ,
    \timestamp_new_0[30]_3 ,
    \timestamp_new_0[30]_4 ,
    Q,
    timestamp_new_0,
    P,
    O,
    \integral_reg[23]_0 ,
    \integral_reg[27]_0 ,
    \integral_reg[31]_0 ,
    derivative1_i_3__6,
    integral1__1,
    CO,
    derivative1__6,
    dt0,
    D,
    sys_clk,
    \integral_reg[31]_1 ,
    new_target_angle_available_0,
    \timestamp_reg[31] );
  output [3:0]\timestamp_new_0[3] ;
  output [3:0]\timestamp_new_0[7] ;
  output [3:0]\timestamp_new_0[11] ;
  output [3:0]\timestamp_new_0[15] ;
  output [3:0]\timestamp_new_0[19] ;
  output [3:0]\timestamp_new_0[23] ;
  output [3:0]\timestamp_new_0[27] ;
  output [3:0]\timestamp_new_0[31] ;
  output [3:0]S;
  output [30:0]\integral_reg[30] ;
  output [3:0]\integral_reg[7] ;
  output [3:0]\integral_reg[11] ;
  output [3:0]\integral_reg[15] ;
  output [3:0]\integral_reg[19] ;
  output [3:0]\integral_reg[23] ;
  output [3:0]\integral_reg[27] ;
  output [3:0]\integral_reg[31] ;
  output [0:0]derivative1_i_12;
  output [3:0]DI;
  output [3:0]\timestamp_new_0[7]_0 ;
  output [3:0]\timestamp_new_0[7]_1 ;
  output [3:0]\timestamp_new_0[15]_0 ;
  output [3:0]\timestamp_new_0[15]_1 ;
  output [3:0]\timestamp_new_0[23]_0 ;
  output [3:0]\timestamp_new_0[23]_1 ;
  output [3:0]\timestamp_new_0[31]_0 ;
  output [3:0]\timestamp_new_0[31]_1 ;
  output [3:0]B;
  output timestamp_new_0_30_sp_1;
  output \timestamp_new_0[30]_0 ;
  output \timestamp_new_0[30]_1 ;
  output [0:0]\timestamp_new_0[30]_2 ;
  output \timestamp_new_0[30]_3 ;
  output [3:0]\timestamp_new_0[30]_4 ;
  output [31:0]Q;
  input [31:0]timestamp_new_0;
  input [15:0]P;
  input [3:0]O;
  input [3:0]\integral_reg[23]_0 ;
  input [3:0]\integral_reg[27]_0 ;
  input [3:0]\integral_reg[31]_0 ;
  input [0:0]derivative1_i_3__6;
  input [3:0]integral1__1;
  input [0:0]CO;
  input [0:0]derivative1__6;
  input [3:0]dt0;
  input [31:0]D;
  input sys_clk;
  input [31:0]\integral_reg[31]_1 ;
  input new_target_angle_available_0;
  input [31:0]\timestamp_reg[31] ;

  wire [3:0]B;
  wire [0:0]CO;
  wire [31:0]D;
  wire [3:0]DI;
  wire [3:0]O;
  wire [15:0]P;
  wire [31:0]Q;
  wire [3:0]S;
  wire [0:0]derivative1__6;
  wire [0:0]derivative1_i_12;
  wire [0:0]derivative1_i_3__6;
  wire [3:0]dt0;
  wire [3:0]integral1__1;
  wire [3:0]\integral_reg[11] ;
  wire [3:0]\integral_reg[15] ;
  wire [3:0]\integral_reg[19] ;
  wire [3:0]\integral_reg[23] ;
  wire [3:0]\integral_reg[23]_0 ;
  wire [3:0]\integral_reg[27] ;
  wire [3:0]\integral_reg[27]_0 ;
  wire [30:0]\integral_reg[30] ;
  wire [3:0]\integral_reg[31] ;
  wire [3:0]\integral_reg[31]_0 ;
  wire [31:0]\integral_reg[31]_1 ;
  wire [3:0]\integral_reg[7] ;
  wire new_target_angle_available_0;
  wire sys_clk;
  wire [31:0]timestamp_new_0;
  wire [3:0]\timestamp_new_0[11] ;
  wire [3:0]\timestamp_new_0[15] ;
  wire [3:0]\timestamp_new_0[15]_0 ;
  wire [3:0]\timestamp_new_0[15]_1 ;
  wire [3:0]\timestamp_new_0[19] ;
  wire [3:0]\timestamp_new_0[23] ;
  wire [3:0]\timestamp_new_0[23]_0 ;
  wire [3:0]\timestamp_new_0[23]_1 ;
  wire [3:0]\timestamp_new_0[27] ;
  wire \timestamp_new_0[30]_0 ;
  wire \timestamp_new_0[30]_1 ;
  wire [0:0]\timestamp_new_0[30]_2 ;
  wire \timestamp_new_0[30]_3 ;
  wire [3:0]\timestamp_new_0[30]_4 ;
  wire [3:0]\timestamp_new_0[31] ;
  wire [3:0]\timestamp_new_0[31]_0 ;
  wire [3:0]\timestamp_new_0[31]_1 ;
  wire [3:0]\timestamp_new_0[3] ;
  wire [3:0]\timestamp_new_0[7] ;
  wire [3:0]\timestamp_new_0[7]_0 ;
  wire [3:0]\timestamp_new_0[7]_1 ;
  wire timestamp_new_0_30_sn_1;
  wire [31:0]\timestamp_reg[31] ;

  assign timestamp_new_0_30_sp_1 = timestamp_new_0_30_sn_1;
  design_1_pid_expand_time_wrap_0_0_prev_value_flip_flop inst
       (.B(B),
        .CO(CO),
        .D(D),
        .DI(DI),
        .O(O),
        .P(P),
        .Q(Q),
        .S(S),
        .derivative1__6(derivative1__6),
        .derivative1_i_12_0(derivative1_i_12),
        .derivative1_i_3__6_0(derivative1_i_3__6),
        .dt0(dt0),
        .integral1__1(integral1__1),
        .\integral_reg[11]_0 (\integral_reg[11] ),
        .\integral_reg[15]_0 (\integral_reg[15] ),
        .\integral_reg[19]_0 (\integral_reg[19] ),
        .\integral_reg[23]_0 (\integral_reg[23] ),
        .\integral_reg[23]_1 (\integral_reg[23]_0 ),
        .\integral_reg[27]_0 (\integral_reg[27] ),
        .\integral_reg[27]_1 (\integral_reg[27]_0 ),
        .\integral_reg[30]_0 (\integral_reg[30] ),
        .\integral_reg[31]_0 (\integral_reg[31] ),
        .\integral_reg[31]_1 (\integral_reg[31]_0 ),
        .\integral_reg[31]_2 (\integral_reg[31]_1 ),
        .\integral_reg[7]_0 (\integral_reg[7] ),
        .new_target_angle_available_0(new_target_angle_available_0),
        .sys_clk(sys_clk),
        .timestamp_new_0(timestamp_new_0),
        .\timestamp_new_0[11] (\timestamp_new_0[11] ),
        .\timestamp_new_0[15] (\timestamp_new_0[15] ),
        .\timestamp_new_0[15]_0 (\timestamp_new_0[15]_0 ),
        .\timestamp_new_0[15]_1 (\timestamp_new_0[15]_1 ),
        .\timestamp_new_0[19] (\timestamp_new_0[19] ),
        .\timestamp_new_0[23] (\timestamp_new_0[23] ),
        .\timestamp_new_0[23]_0 (\timestamp_new_0[23]_0 ),
        .\timestamp_new_0[23]_1 (\timestamp_new_0[23]_1 ),
        .\timestamp_new_0[27] (\timestamp_new_0[27] ),
        .\timestamp_new_0[30]_0 (\timestamp_new_0[30]_0 ),
        .\timestamp_new_0[30]_1 (\timestamp_new_0[30]_1 ),
        .\timestamp_new_0[30]_2 (\timestamp_new_0[30]_2 ),
        .\timestamp_new_0[30]_3 (\timestamp_new_0[30]_3 ),
        .\timestamp_new_0[30]_4 (\timestamp_new_0[30]_4 ),
        .\timestamp_new_0[31] (\timestamp_new_0[31] ),
        .\timestamp_new_0[31]_0 (\timestamp_new_0[31]_0 ),
        .\timestamp_new_0[31]_1 (\timestamp_new_0[31]_1 ),
        .\timestamp_new_0[3] (\timestamp_new_0[3] ),
        .\timestamp_new_0[7] (\timestamp_new_0[7] ),
        .\timestamp_new_0[7]_0 (\timestamp_new_0[7]_0 ),
        .\timestamp_new_0[7]_1 (\timestamp_new_0[7]_1 ),
        .timestamp_new_0_30_sp_1(timestamp_new_0_30_sn_1),
        .\timestamp_reg[31]_0 (\timestamp_reg[31] ));
endmodule

(* ORIG_REF_NAME = "pid_expand_time_term_calculation_0_0" *) 
module design_1_pid_expand_time_wrap_0_0_pid_expand_time_term_calculation_0_0
   (ps_ready,
    p_term_0,
    i_term_0,
    d_term_0,
    S,
    \i_term_interim_reg[6] ,
    DI,
    integral1_i_19,
    integral1_i_20,
    integral1__1_i_18,
    integral1__1_i_19,
    integral1__1_i_16,
    initial_math_0_ps_ready_out,
    sys_clk,
    error,
    kp_in_0,
    I2,
    SR,
    ki_in_0,
    D,
    d_term0,
    kd_in_0,
    derivative,
    dt0);
  output ps_ready;
  output [24:0]p_term_0;
  output [31:0]i_term_0;
  output [31:0]d_term_0;
  output [2:0]S;
  output [2:0]\i_term_interim_reg[6] ;
  output [0:0]DI;
  output integral1_i_19;
  output integral1_i_20;
  output integral1__1_i_18;
  output integral1__1_i_19;
  output integral1__1_i_16;
  input initial_math_0_ps_ready_out;
  input sys_clk;
  input error;
  input [7:0]kp_in_0;
  input [24:0]I2;
  input [0:0]SR;
  input [7:0]ki_in_0;
  input [31:0]D;
  input d_term0;
  input [7:0]kd_in_0;
  input [31:0]derivative;
  input [29:0]dt0;

  wire [31:0]D;
  wire [0:0]DI;
  wire [24:0]I2;
  wire [2:0]S;
  wire [0:0]SR;
  wire d_term0;
  wire [31:0]d_term_0;
  wire [31:0]derivative;
  wire [29:0]dt0;
  wire error;
  wire [31:0]i_term_0;
  wire [2:0]\i_term_interim_reg[6] ;
  wire initial_math_0_ps_ready_out;
  wire integral1__1_i_16;
  wire integral1__1_i_18;
  wire integral1__1_i_19;
  wire integral1_i_19;
  wire integral1_i_20;
  wire [7:0]kd_in_0;
  wire [7:0]ki_in_0;
  wire [7:0]kp_in_0;
  wire [24:0]p_term_0;
  wire ps_ready;
  wire sys_clk;

  design_1_pid_expand_time_wrap_0_0_term_calculation inst
       (.D(D),
        .DI(DI),
        .E(ps_ready),
        .I2(I2),
        .S(S),
        .SR(SR),
        .d_term0_0(d_term0),
        .d_term_0(d_term_0),
        .derivative(derivative),
        .dt0(dt0),
        .error(error),
        .i_term_0(i_term_0),
        .\i_term_interim_reg[6]_0 (\i_term_interim_reg[6] ),
        .initial_math_0_ps_ready_out(initial_math_0_ps_ready_out),
        .integral1__1_i_16(integral1__1_i_16),
        .integral1__1_i_18(integral1__1_i_18),
        .integral1__1_i_19(integral1__1_i_19),
        .integral1_i_19(integral1_i_19),
        .integral1_i_20(integral1_i_20),
        .kd_in_0(kd_in_0),
        .ki_in_0(ki_in_0),
        .kp_in_0(kp_in_0),
        .p_term_0(p_term_0),
        .sys_clk(sys_clk));
endmodule

(* ORIG_REF_NAME = "pid_expand_time_velocity_calculation_0_0" *) 
module design_1_pid_expand_time_wrap_0_0_pid_expand_time_velocity_calculation_0_0
   (new_velocity_available_0,
    output_velocity_0,
    E,
    sys_clk,
    S,
    DI,
    \velocity_reg[7] ,
    d_term_0,
    i_term_0,
    p_term_0);
  output new_velocity_available_0;
  output [31:0]output_velocity_0;
  input [0:0]E;
  input sys_clk;
  input [2:0]S;
  input [0:0]DI;
  input [2:0]\velocity_reg[7] ;
  input [30:0]d_term_0;
  input [30:0]i_term_0;
  input [24:0]p_term_0;

  wire [0:0]DI;
  wire [0:0]E;
  wire [2:0]S;
  wire [30:0]d_term_0;
  wire [30:0]i_term_0;
  wire new_velocity_available_0;
  wire [31:0]output_velocity_0;
  wire [24:0]p_term_0;
  wire sys_clk;
  wire [2:0]\velocity_reg[7] ;

  design_1_pid_expand_time_wrap_0_0_velocity_calculation inst
       (.DI(DI),
        .E(E),
        .S(S),
        .d_term_0(d_term_0),
        .i_term_0(i_term_0),
        .new_velocity_available_0(new_velocity_available_0),
        .output_velocity_0(output_velocity_0),
        .p_term_0(p_term_0),
        .sys_clk(sys_clk),
        .\velocity_reg[7]_0 (\velocity_reg[7] ));
endmodule

(* ORIG_REF_NAME = "pid_expand_time_wrapper" *) 
module design_1_pid_expand_time_wrap_0_0_pid_expand_time_wrapper
   (Q,
    \i_term_interim_reg[16] ,
    p_term_0,
    i_term_0,
    d_term_0,
    output_velocity_0,
    new_velocity_available_0,
    angle_0,
    timestamp_new_0,
    ps_ready_0,
    sys_clk,
    target_angle_0,
    new_target_angle_available_0,
    kp_in_0,
    ki_in_0,
    kd_in_0);
  output [16:0]Q;
  output [16:0]\i_term_interim_reg[16] ;
  output [24:0]p_term_0;
  output [14:0]i_term_0;
  output [14:0]d_term_0;
  output [31:0]output_velocity_0;
  output new_velocity_available_0;
  input [31:0]angle_0;
  input [31:0]timestamp_new_0;
  input ps_ready_0;
  input sys_clk;
  input [31:0]target_angle_0;
  input new_target_angle_available_0;
  input [7:0]kp_in_0;
  input [7:0]ki_in_0;
  input [7:0]kd_in_0;

  wire [16:0]Q;
  wire [31:0]angle_0;
  wire [14:0]d_term_0;
  wire [14:0]i_term_0;
  wire [16:0]\i_term_interim_reg[16] ;
  wire [7:0]kd_in_0;
  wire [7:0]ki_in_0;
  wire [7:0]kp_in_0;
  wire new_target_angle_available_0;
  wire new_velocity_available_0;
  wire [31:0]output_velocity_0;
  wire [24:0]p_term_0;
  wire ps_ready_0;
  wire sys_clk;
  wire [31:0]target_angle_0;
  wire [31:0]timestamp_new_0;

  design_1_pid_expand_time_wrap_0_0_pid_expand_time pid_expand_time_i
       (.angle_0(angle_0),
        .d_term_0({d_term_0,Q}),
        .i_term_0({i_term_0,\i_term_interim_reg[16] }),
        .kd_in_0(kd_in_0),
        .ki_in_0(ki_in_0),
        .kp_in_0(kp_in_0),
        .new_target_angle_available_0(new_target_angle_available_0),
        .new_velocity_available_0(new_velocity_available_0),
        .output_velocity_0(output_velocity_0),
        .p_term_0(p_term_0),
        .ps_ready_0(ps_ready_0),
        .sys_clk(sys_clk),
        .target_angle_0(target_angle_0),
        .timestamp_new_0(timestamp_new_0));
endmodule

(* ORIG_REF_NAME = "prev_value_flip_flop" *) 
module design_1_pid_expand_time_wrap_0_0_prev_value_flip_flop
   (\timestamp_new_0[3] ,
    \timestamp_new_0[7] ,
    \timestamp_new_0[11] ,
    \timestamp_new_0[15] ,
    \timestamp_new_0[19] ,
    \timestamp_new_0[23] ,
    \timestamp_new_0[27] ,
    \timestamp_new_0[31] ,
    S,
    \integral_reg[30]_0 ,
    \integral_reg[7]_0 ,
    \integral_reg[11]_0 ,
    \integral_reg[15]_0 ,
    \integral_reg[19]_0 ,
    \integral_reg[23]_0 ,
    \integral_reg[27]_0 ,
    \integral_reg[31]_0 ,
    derivative1_i_12_0,
    DI,
    \timestamp_new_0[7]_0 ,
    \timestamp_new_0[7]_1 ,
    \timestamp_new_0[15]_0 ,
    \timestamp_new_0[15]_1 ,
    \timestamp_new_0[23]_0 ,
    \timestamp_new_0[23]_1 ,
    \timestamp_new_0[31]_0 ,
    \timestamp_new_0[31]_1 ,
    B,
    timestamp_new_0_30_sp_1,
    \timestamp_new_0[30]_0 ,
    \timestamp_new_0[30]_1 ,
    \timestamp_new_0[30]_2 ,
    \timestamp_new_0[30]_3 ,
    \timestamp_new_0[30]_4 ,
    Q,
    timestamp_new_0,
    P,
    O,
    \integral_reg[23]_1 ,
    \integral_reg[27]_1 ,
    \integral_reg[31]_1 ,
    derivative1_i_3__6_0,
    integral1__1,
    CO,
    derivative1__6,
    dt0,
    D,
    sys_clk,
    \integral_reg[31]_2 ,
    new_target_angle_available_0,
    \timestamp_reg[31]_0 );
  output [3:0]\timestamp_new_0[3] ;
  output [3:0]\timestamp_new_0[7] ;
  output [3:0]\timestamp_new_0[11] ;
  output [3:0]\timestamp_new_0[15] ;
  output [3:0]\timestamp_new_0[19] ;
  output [3:0]\timestamp_new_0[23] ;
  output [3:0]\timestamp_new_0[27] ;
  output [3:0]\timestamp_new_0[31] ;
  output [3:0]S;
  output [30:0]\integral_reg[30]_0 ;
  output [3:0]\integral_reg[7]_0 ;
  output [3:0]\integral_reg[11]_0 ;
  output [3:0]\integral_reg[15]_0 ;
  output [3:0]\integral_reg[19]_0 ;
  output [3:0]\integral_reg[23]_0 ;
  output [3:0]\integral_reg[27]_0 ;
  output [3:0]\integral_reg[31]_0 ;
  output [0:0]derivative1_i_12_0;
  output [3:0]DI;
  output [3:0]\timestamp_new_0[7]_0 ;
  output [3:0]\timestamp_new_0[7]_1 ;
  output [3:0]\timestamp_new_0[15]_0 ;
  output [3:0]\timestamp_new_0[15]_1 ;
  output [3:0]\timestamp_new_0[23]_0 ;
  output [3:0]\timestamp_new_0[23]_1 ;
  output [3:0]\timestamp_new_0[31]_0 ;
  output [3:0]\timestamp_new_0[31]_1 ;
  output [3:0]B;
  output timestamp_new_0_30_sp_1;
  output \timestamp_new_0[30]_0 ;
  output \timestamp_new_0[30]_1 ;
  output [0:0]\timestamp_new_0[30]_2 ;
  output \timestamp_new_0[30]_3 ;
  output [3:0]\timestamp_new_0[30]_4 ;
  output [31:0]Q;
  input [31:0]timestamp_new_0;
  input [15:0]P;
  input [3:0]O;
  input [3:0]\integral_reg[23]_1 ;
  input [3:0]\integral_reg[27]_1 ;
  input [3:0]\integral_reg[31]_1 ;
  input [0:0]derivative1_i_3__6_0;
  input [3:0]integral1__1;
  input [0:0]CO;
  input [0:0]derivative1__6;
  input [3:0]dt0;
  input [31:0]D;
  input sys_clk;
  input [31:0]\integral_reg[31]_2 ;
  input new_target_angle_available_0;
  input [31:0]\timestamp_reg[31]_0 ;

  wire [3:0]B;
  wire [0:0]CO;
  wire [31:0]D;
  wire [3:0]DI;
  wire [3:0]O;
  wire [15:0]P;
  wire [31:0]Q;
  wire [3:0]S;
  wire [0:0]derivative1__6;
  wire derivative1_i_10__0_n_0;
  wire derivative1_i_11_n_0;
  wire [0:0]derivative1_i_12_0;
  wire derivative1_i_12_n_0;
  wire [0:0]derivative1_i_3__6_0;
  wire derivative1_i_9__6_n_2;
  wire derivative1_i_9__6_n_3;
  wire derivative1_i_9__6_n_6;
  wire derivative1_i_9__6_n_7;
  wire [3:0]dt0;
  wire [0:0]integral;
  wire [3:0]integral1__1;
  wire \integral[0]_i_2_n_0 ;
  wire \integral[0]_i_3_n_0 ;
  wire \integral[0]_i_4_n_0 ;
  wire \integral[0]_i_5_n_0 ;
  wire \integral[0]_i_6_n_0 ;
  wire \integral[0]_i_7_n_0 ;
  wire [3:0]\integral_reg[11]_0 ;
  wire [3:0]\integral_reg[15]_0 ;
  wire [3:0]\integral_reg[19]_0 ;
  wire [3:0]\integral_reg[23]_0 ;
  wire [3:0]\integral_reg[23]_1 ;
  wire [3:0]\integral_reg[27]_0 ;
  wire [3:0]\integral_reg[27]_1 ;
  wire [30:0]\integral_reg[30]_0 ;
  wire [3:0]\integral_reg[31]_0 ;
  wire [3:0]\integral_reg[31]_1 ;
  wire [31:0]\integral_reg[31]_2 ;
  wire [3:0]\integral_reg[7]_0 ;
  wire new_target_angle_available_0;
  wire [31:31]prev_value_flip_flop_0_integral_out;
  wire [31:0]prev_value_flip_flop_0_timestamp_out;
  wire sys_clk;
  wire [31:0]timestamp_new_0;
  wire [3:0]\timestamp_new_0[11] ;
  wire [3:0]\timestamp_new_0[15] ;
  wire [3:0]\timestamp_new_0[15]_0 ;
  wire [3:0]\timestamp_new_0[15]_1 ;
  wire [3:0]\timestamp_new_0[19] ;
  wire [3:0]\timestamp_new_0[23] ;
  wire [3:0]\timestamp_new_0[23]_0 ;
  wire [3:0]\timestamp_new_0[23]_1 ;
  wire [3:0]\timestamp_new_0[27] ;
  wire \timestamp_new_0[30]_0 ;
  wire \timestamp_new_0[30]_1 ;
  wire [0:0]\timestamp_new_0[30]_2 ;
  wire \timestamp_new_0[30]_3 ;
  wire [3:0]\timestamp_new_0[30]_4 ;
  wire [3:0]\timestamp_new_0[31] ;
  wire [3:0]\timestamp_new_0[31]_0 ;
  wire [3:0]\timestamp_new_0[31]_1 ;
  wire [3:0]\timestamp_new_0[3] ;
  wire [3:0]\timestamp_new_0[7] ;
  wire [3:0]\timestamp_new_0[7]_0 ;
  wire [3:0]\timestamp_new_0[7]_1 ;
  wire timestamp_new_0_30_sn_1;
  wire [31:0]\timestamp_reg[31]_0 ;
  wire [3:2]NLW_derivative1_i_9__6_CO_UNCONNECTED;
  wire [3:3]NLW_derivative1_i_9__6_O_UNCONNECTED;

  assign timestamp_new_0_30_sp_1 = timestamp_new_0_30_sn_1;
  LUT2 #(
    .INIT(4'h2)) 
    d_term_interim_reg_i_29
       (.I0(CO),
        .I1(integral1__1[3]),
        .O(\timestamp_new_0[30]_3 ));
  LUT3 #(
    .INIT(8'h47)) 
    derivative1_i_10__0
       (.I0(integral1__1[3]),
        .I1(CO),
        .I2(dt0[3]),
        .O(derivative1_i_10__0_n_0));
  LUT3 #(
    .INIT(8'h47)) 
    derivative1_i_10__1
       (.I0(integral1__1[0]),
        .I1(CO),
        .I2(dt0[0]),
        .O(\timestamp_new_0[30]_2 ));
  LUT3 #(
    .INIT(8'h47)) 
    derivative1_i_11
       (.I0(integral1__1[2]),
        .I1(CO),
        .I2(dt0[2]),
        .O(derivative1_i_11_n_0));
  LUT3 #(
    .INIT(8'h47)) 
    derivative1_i_12
       (.I0(integral1__1[1]),
        .I1(CO),
        .I2(dt0[1]),
        .O(derivative1_i_12_n_0));
  LUT4 #(
    .INIT(16'h47FF)) 
    derivative1_i_1__6
       (.I0(integral1__1[3]),
        .I1(CO),
        .I2(dt0[3]),
        .I3(derivative1_i_12_0),
        .O(DI[3]));
  LUT6 #(
    .INIT(64'h04BF04BF048C37BF)) 
    derivative1_i_2__6
       (.I0(integral1__1[3]),
        .I1(CO),
        .I2(integral1__1[2]),
        .I3(derivative1_i_9__6_n_6),
        .I4(dt0[2]),
        .I5(dt0[3]),
        .O(DI[2]));
  LUT6 #(
    .INIT(64'h04BF04BF048C37BF)) 
    derivative1_i_3__6
       (.I0(integral1__1[3]),
        .I1(CO),
        .I2(integral1__1[1]),
        .I3(derivative1_i_9__6_n_7),
        .I4(dt0[1]),
        .I5(dt0[3]),
        .O(DI[1]));
  LUT6 #(
    .INIT(64'h04BF04BF048C37BF)) 
    derivative1_i_4__5
       (.I0(integral1__1[3]),
        .I1(CO),
        .I2(integral1__1[0]),
        .I3(derivative1__6),
        .I4(dt0[0]),
        .I5(dt0[3]),
        .O(DI[0]));
  LUT4 #(
    .INIT(16'h47FF)) 
    derivative1_i_5__21
       (.I0(integral1__1[3]),
        .I1(CO),
        .I2(dt0[3]),
        .I3(derivative1_i_12_0),
        .O(\timestamp_new_0[30]_4 [3]));
  LUT6 #(
    .INIT(64'hF0F0E4E4FF00E4E4)) 
    derivative1_i_5__6
       (.I0(dt0[3]),
        .I1(dt0[2]),
        .I2(derivative1_i_9__6_n_6),
        .I3(integral1__1[2]),
        .I4(CO),
        .I5(integral1__1[3]),
        .O(timestamp_new_0_30_sn_1));
  LUT6 #(
    .INIT(64'hF0F0E4E4FF00E4E4)) 
    derivative1_i_6
       (.I0(dt0[3]),
        .I1(dt0[1]),
        .I2(derivative1_i_9__6_n_7),
        .I3(integral1__1[1]),
        .I4(CO),
        .I5(integral1__1[3]),
        .O(\timestamp_new_0[30]_0 ));
  LUT6 #(
    .INIT(64'h04BF04BF048C37BF)) 
    derivative1_i_6__21
       (.I0(integral1__1[3]),
        .I1(CO),
        .I2(integral1__1[2]),
        .I3(derivative1_i_9__6_n_6),
        .I4(dt0[2]),
        .I5(dt0[3]),
        .O(\timestamp_new_0[30]_4 [2]));
  LUT6 #(
    .INIT(64'hF0F0E4E4FF00E4E4)) 
    derivative1_i_7
       (.I0(dt0[3]),
        .I1(dt0[0]),
        .I2(derivative1__6),
        .I3(integral1__1[0]),
        .I4(CO),
        .I5(integral1__1[3]),
        .O(\timestamp_new_0[30]_1 ));
  LUT6 #(
    .INIT(64'h04BF04BF048C37BF)) 
    derivative1_i_7__20
       (.I0(integral1__1[3]),
        .I1(CO),
        .I2(integral1__1[1]),
        .I3(derivative1_i_9__6_n_7),
        .I4(dt0[1]),
        .I5(dt0[3]),
        .O(\timestamp_new_0[30]_4 [1]));
  LUT6 #(
    .INIT(64'h04BF04BF048C37BF)) 
    derivative1_i_8__19
       (.I0(integral1__1[3]),
        .I1(CO),
        .I2(integral1__1[0]),
        .I3(derivative1__6),
        .I4(dt0[0]),
        .I5(dt0[3]),
        .O(\timestamp_new_0[30]_4 [0]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 derivative1_i_9__6
       (.CI(derivative1_i_3__6_0),
        .CO({NLW_derivative1_i_9__6_CO_UNCONNECTED[3:2],derivative1_i_9__6_n_2,derivative1_i_9__6_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({NLW_derivative1_i_9__6_O_UNCONNECTED[3],derivative1_i_12_0,derivative1_i_9__6_n_6,derivative1_i_9__6_n_7}),
        .S({1'b0,derivative1_i_10__0_n_0,derivative1_i_11_n_0,derivative1_i_12_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    dt0_carry__0_i_1
       (.I0(timestamp_new_0[7]),
        .I1(prev_value_flip_flop_0_timestamp_out[7]),
        .O(\timestamp_new_0[7] [3]));
  LUT2 #(
    .INIT(4'h9)) 
    dt0_carry__0_i_2
       (.I0(timestamp_new_0[6]),
        .I1(prev_value_flip_flop_0_timestamp_out[6]),
        .O(\timestamp_new_0[7] [2]));
  LUT2 #(
    .INIT(4'h9)) 
    dt0_carry__0_i_3
       (.I0(timestamp_new_0[5]),
        .I1(prev_value_flip_flop_0_timestamp_out[5]),
        .O(\timestamp_new_0[7] [1]));
  LUT2 #(
    .INIT(4'h9)) 
    dt0_carry__0_i_4
       (.I0(timestamp_new_0[4]),
        .I1(prev_value_flip_flop_0_timestamp_out[4]),
        .O(\timestamp_new_0[7] [0]));
  LUT2 #(
    .INIT(4'h9)) 
    dt0_carry__1_i_1
       (.I0(timestamp_new_0[11]),
        .I1(prev_value_flip_flop_0_timestamp_out[11]),
        .O(\timestamp_new_0[11] [3]));
  LUT2 #(
    .INIT(4'h9)) 
    dt0_carry__1_i_2
       (.I0(timestamp_new_0[10]),
        .I1(prev_value_flip_flop_0_timestamp_out[10]),
        .O(\timestamp_new_0[11] [2]));
  LUT2 #(
    .INIT(4'h9)) 
    dt0_carry__1_i_3
       (.I0(timestamp_new_0[9]),
        .I1(prev_value_flip_flop_0_timestamp_out[9]),
        .O(\timestamp_new_0[11] [1]));
  LUT2 #(
    .INIT(4'h9)) 
    dt0_carry__1_i_4
       (.I0(timestamp_new_0[8]),
        .I1(prev_value_flip_flop_0_timestamp_out[8]),
        .O(\timestamp_new_0[11] [0]));
  LUT2 #(
    .INIT(4'h9)) 
    dt0_carry__2_i_1
       (.I0(timestamp_new_0[15]),
        .I1(prev_value_flip_flop_0_timestamp_out[15]),
        .O(\timestamp_new_0[15] [3]));
  LUT2 #(
    .INIT(4'h9)) 
    dt0_carry__2_i_2
       (.I0(timestamp_new_0[14]),
        .I1(prev_value_flip_flop_0_timestamp_out[14]),
        .O(\timestamp_new_0[15] [2]));
  LUT2 #(
    .INIT(4'h9)) 
    dt0_carry__2_i_3
       (.I0(timestamp_new_0[13]),
        .I1(prev_value_flip_flop_0_timestamp_out[13]),
        .O(\timestamp_new_0[15] [1]));
  LUT2 #(
    .INIT(4'h9)) 
    dt0_carry__2_i_4
       (.I0(timestamp_new_0[12]),
        .I1(prev_value_flip_flop_0_timestamp_out[12]),
        .O(\timestamp_new_0[15] [0]));
  LUT2 #(
    .INIT(4'h9)) 
    dt0_carry__3_i_1
       (.I0(timestamp_new_0[19]),
        .I1(prev_value_flip_flop_0_timestamp_out[19]),
        .O(\timestamp_new_0[19] [3]));
  LUT2 #(
    .INIT(4'h9)) 
    dt0_carry__3_i_2
       (.I0(timestamp_new_0[18]),
        .I1(prev_value_flip_flop_0_timestamp_out[18]),
        .O(\timestamp_new_0[19] [2]));
  LUT2 #(
    .INIT(4'h9)) 
    dt0_carry__3_i_3
       (.I0(timestamp_new_0[17]),
        .I1(prev_value_flip_flop_0_timestamp_out[17]),
        .O(\timestamp_new_0[19] [1]));
  LUT2 #(
    .INIT(4'h9)) 
    dt0_carry__3_i_4
       (.I0(timestamp_new_0[16]),
        .I1(prev_value_flip_flop_0_timestamp_out[16]),
        .O(\timestamp_new_0[19] [0]));
  LUT2 #(
    .INIT(4'h9)) 
    dt0_carry__4_i_1
       (.I0(timestamp_new_0[23]),
        .I1(prev_value_flip_flop_0_timestamp_out[23]),
        .O(\timestamp_new_0[23] [3]));
  LUT2 #(
    .INIT(4'h9)) 
    dt0_carry__4_i_2
       (.I0(timestamp_new_0[22]),
        .I1(prev_value_flip_flop_0_timestamp_out[22]),
        .O(\timestamp_new_0[23] [2]));
  LUT2 #(
    .INIT(4'h9)) 
    dt0_carry__4_i_3
       (.I0(timestamp_new_0[21]),
        .I1(prev_value_flip_flop_0_timestamp_out[21]),
        .O(\timestamp_new_0[23] [1]));
  LUT2 #(
    .INIT(4'h9)) 
    dt0_carry__4_i_4
       (.I0(timestamp_new_0[20]),
        .I1(prev_value_flip_flop_0_timestamp_out[20]),
        .O(\timestamp_new_0[23] [0]));
  LUT2 #(
    .INIT(4'h9)) 
    dt0_carry__5_i_1
       (.I0(timestamp_new_0[27]),
        .I1(prev_value_flip_flop_0_timestamp_out[27]),
        .O(\timestamp_new_0[27] [3]));
  LUT2 #(
    .INIT(4'h9)) 
    dt0_carry__5_i_2
       (.I0(timestamp_new_0[26]),
        .I1(prev_value_flip_flop_0_timestamp_out[26]),
        .O(\timestamp_new_0[27] [2]));
  LUT2 #(
    .INIT(4'h9)) 
    dt0_carry__5_i_3
       (.I0(timestamp_new_0[25]),
        .I1(prev_value_flip_flop_0_timestamp_out[25]),
        .O(\timestamp_new_0[27] [1]));
  LUT2 #(
    .INIT(4'h9)) 
    dt0_carry__5_i_4
       (.I0(timestamp_new_0[24]),
        .I1(prev_value_flip_flop_0_timestamp_out[24]),
        .O(\timestamp_new_0[27] [0]));
  LUT2 #(
    .INIT(4'h9)) 
    dt0_carry__6_i_1
       (.I0(timestamp_new_0[31]),
        .I1(prev_value_flip_flop_0_timestamp_out[31]),
        .O(\timestamp_new_0[31] [3]));
  LUT2 #(
    .INIT(4'h9)) 
    dt0_carry__6_i_2
       (.I0(timestamp_new_0[30]),
        .I1(prev_value_flip_flop_0_timestamp_out[30]),
        .O(\timestamp_new_0[31] [2]));
  LUT2 #(
    .INIT(4'h9)) 
    dt0_carry__6_i_3
       (.I0(timestamp_new_0[29]),
        .I1(prev_value_flip_flop_0_timestamp_out[29]),
        .O(\timestamp_new_0[31] [1]));
  LUT2 #(
    .INIT(4'h9)) 
    dt0_carry__6_i_4
       (.I0(timestamp_new_0[28]),
        .I1(prev_value_flip_flop_0_timestamp_out[28]),
        .O(\timestamp_new_0[31] [0]));
  LUT2 #(
    .INIT(4'h9)) 
    dt0_carry_i_1
       (.I0(timestamp_new_0[3]),
        .I1(prev_value_flip_flop_0_timestamp_out[3]),
        .O(\timestamp_new_0[3] [3]));
  LUT2 #(
    .INIT(4'h9)) 
    dt0_carry_i_2
       (.I0(timestamp_new_0[2]),
        .I1(prev_value_flip_flop_0_timestamp_out[2]),
        .O(\timestamp_new_0[3] [2]));
  LUT2 #(
    .INIT(4'h9)) 
    dt0_carry_i_3
       (.I0(timestamp_new_0[1]),
        .I1(prev_value_flip_flop_0_timestamp_out[1]),
        .O(\timestamp_new_0[3] [1]));
  LUT2 #(
    .INIT(4'h9)) 
    dt0_carry_i_4
       (.I0(timestamp_new_0[0]),
        .I1(prev_value_flip_flop_0_timestamp_out[0]),
        .O(\timestamp_new_0[3] [0]));
  LUT4 #(
    .INIT(16'h22B2)) 
    dt1_carry__0_i_1
       (.I0(timestamp_new_0[15]),
        .I1(prev_value_flip_flop_0_timestamp_out[15]),
        .I2(timestamp_new_0[14]),
        .I3(prev_value_flip_flop_0_timestamp_out[14]),
        .O(\timestamp_new_0[15]_0 [3]));
  LUT4 #(
    .INIT(16'h22B2)) 
    dt1_carry__0_i_2
       (.I0(timestamp_new_0[13]),
        .I1(prev_value_flip_flop_0_timestamp_out[13]),
        .I2(timestamp_new_0[12]),
        .I3(prev_value_flip_flop_0_timestamp_out[12]),
        .O(\timestamp_new_0[15]_0 [2]));
  LUT4 #(
    .INIT(16'h22B2)) 
    dt1_carry__0_i_3
       (.I0(timestamp_new_0[11]),
        .I1(prev_value_flip_flop_0_timestamp_out[11]),
        .I2(timestamp_new_0[10]),
        .I3(prev_value_flip_flop_0_timestamp_out[10]),
        .O(\timestamp_new_0[15]_0 [1]));
  LUT4 #(
    .INIT(16'h22B2)) 
    dt1_carry__0_i_4
       (.I0(timestamp_new_0[9]),
        .I1(prev_value_flip_flop_0_timestamp_out[9]),
        .I2(timestamp_new_0[8]),
        .I3(prev_value_flip_flop_0_timestamp_out[8]),
        .O(\timestamp_new_0[15]_0 [0]));
  LUT4 #(
    .INIT(16'h9009)) 
    dt1_carry__0_i_5
       (.I0(timestamp_new_0[15]),
        .I1(prev_value_flip_flop_0_timestamp_out[15]),
        .I2(timestamp_new_0[14]),
        .I3(prev_value_flip_flop_0_timestamp_out[14]),
        .O(\timestamp_new_0[15]_1 [3]));
  LUT4 #(
    .INIT(16'h9009)) 
    dt1_carry__0_i_6
       (.I0(timestamp_new_0[13]),
        .I1(prev_value_flip_flop_0_timestamp_out[13]),
        .I2(timestamp_new_0[12]),
        .I3(prev_value_flip_flop_0_timestamp_out[12]),
        .O(\timestamp_new_0[15]_1 [2]));
  LUT4 #(
    .INIT(16'h9009)) 
    dt1_carry__0_i_7
       (.I0(timestamp_new_0[11]),
        .I1(prev_value_flip_flop_0_timestamp_out[11]),
        .I2(timestamp_new_0[10]),
        .I3(prev_value_flip_flop_0_timestamp_out[10]),
        .O(\timestamp_new_0[15]_1 [1]));
  LUT4 #(
    .INIT(16'h9009)) 
    dt1_carry__0_i_8
       (.I0(timestamp_new_0[9]),
        .I1(prev_value_flip_flop_0_timestamp_out[9]),
        .I2(timestamp_new_0[8]),
        .I3(prev_value_flip_flop_0_timestamp_out[8]),
        .O(\timestamp_new_0[15]_1 [0]));
  LUT4 #(
    .INIT(16'h22B2)) 
    dt1_carry__1_i_1
       (.I0(timestamp_new_0[23]),
        .I1(prev_value_flip_flop_0_timestamp_out[23]),
        .I2(timestamp_new_0[22]),
        .I3(prev_value_flip_flop_0_timestamp_out[22]),
        .O(\timestamp_new_0[23]_0 [3]));
  LUT4 #(
    .INIT(16'h22B2)) 
    dt1_carry__1_i_2
       (.I0(timestamp_new_0[21]),
        .I1(prev_value_flip_flop_0_timestamp_out[21]),
        .I2(timestamp_new_0[20]),
        .I3(prev_value_flip_flop_0_timestamp_out[20]),
        .O(\timestamp_new_0[23]_0 [2]));
  LUT4 #(
    .INIT(16'h22B2)) 
    dt1_carry__1_i_3
       (.I0(timestamp_new_0[19]),
        .I1(prev_value_flip_flop_0_timestamp_out[19]),
        .I2(timestamp_new_0[18]),
        .I3(prev_value_flip_flop_0_timestamp_out[18]),
        .O(\timestamp_new_0[23]_0 [1]));
  LUT4 #(
    .INIT(16'h22B2)) 
    dt1_carry__1_i_4
       (.I0(timestamp_new_0[17]),
        .I1(prev_value_flip_flop_0_timestamp_out[17]),
        .I2(timestamp_new_0[16]),
        .I3(prev_value_flip_flop_0_timestamp_out[16]),
        .O(\timestamp_new_0[23]_0 [0]));
  LUT4 #(
    .INIT(16'h9009)) 
    dt1_carry__1_i_5
       (.I0(timestamp_new_0[23]),
        .I1(prev_value_flip_flop_0_timestamp_out[23]),
        .I2(timestamp_new_0[22]),
        .I3(prev_value_flip_flop_0_timestamp_out[22]),
        .O(\timestamp_new_0[23]_1 [3]));
  LUT4 #(
    .INIT(16'h9009)) 
    dt1_carry__1_i_6
       (.I0(timestamp_new_0[21]),
        .I1(prev_value_flip_flop_0_timestamp_out[21]),
        .I2(timestamp_new_0[20]),
        .I3(prev_value_flip_flop_0_timestamp_out[20]),
        .O(\timestamp_new_0[23]_1 [2]));
  LUT4 #(
    .INIT(16'h9009)) 
    dt1_carry__1_i_7
       (.I0(timestamp_new_0[19]),
        .I1(prev_value_flip_flop_0_timestamp_out[19]),
        .I2(timestamp_new_0[18]),
        .I3(prev_value_flip_flop_0_timestamp_out[18]),
        .O(\timestamp_new_0[23]_1 [1]));
  LUT4 #(
    .INIT(16'h9009)) 
    dt1_carry__1_i_8
       (.I0(timestamp_new_0[17]),
        .I1(prev_value_flip_flop_0_timestamp_out[17]),
        .I2(timestamp_new_0[16]),
        .I3(prev_value_flip_flop_0_timestamp_out[16]),
        .O(\timestamp_new_0[23]_1 [0]));
  LUT4 #(
    .INIT(16'h22B2)) 
    dt1_carry__2_i_1
       (.I0(timestamp_new_0[31]),
        .I1(prev_value_flip_flop_0_timestamp_out[31]),
        .I2(timestamp_new_0[30]),
        .I3(prev_value_flip_flop_0_timestamp_out[30]),
        .O(\timestamp_new_0[31]_0 [3]));
  LUT4 #(
    .INIT(16'h22B2)) 
    dt1_carry__2_i_2
       (.I0(timestamp_new_0[29]),
        .I1(prev_value_flip_flop_0_timestamp_out[29]),
        .I2(timestamp_new_0[28]),
        .I3(prev_value_flip_flop_0_timestamp_out[28]),
        .O(\timestamp_new_0[31]_0 [2]));
  LUT4 #(
    .INIT(16'h22B2)) 
    dt1_carry__2_i_3
       (.I0(timestamp_new_0[27]),
        .I1(prev_value_flip_flop_0_timestamp_out[27]),
        .I2(timestamp_new_0[26]),
        .I3(prev_value_flip_flop_0_timestamp_out[26]),
        .O(\timestamp_new_0[31]_0 [1]));
  LUT4 #(
    .INIT(16'h22B2)) 
    dt1_carry__2_i_4
       (.I0(timestamp_new_0[25]),
        .I1(prev_value_flip_flop_0_timestamp_out[25]),
        .I2(timestamp_new_0[24]),
        .I3(prev_value_flip_flop_0_timestamp_out[24]),
        .O(\timestamp_new_0[31]_0 [0]));
  LUT4 #(
    .INIT(16'h9009)) 
    dt1_carry__2_i_5
       (.I0(timestamp_new_0[31]),
        .I1(prev_value_flip_flop_0_timestamp_out[31]),
        .I2(timestamp_new_0[30]),
        .I3(prev_value_flip_flop_0_timestamp_out[30]),
        .O(\timestamp_new_0[31]_1 [3]));
  LUT4 #(
    .INIT(16'h9009)) 
    dt1_carry__2_i_6
       (.I0(timestamp_new_0[29]),
        .I1(prev_value_flip_flop_0_timestamp_out[29]),
        .I2(timestamp_new_0[28]),
        .I3(prev_value_flip_flop_0_timestamp_out[28]),
        .O(\timestamp_new_0[31]_1 [2]));
  LUT4 #(
    .INIT(16'h9009)) 
    dt1_carry__2_i_7
       (.I0(timestamp_new_0[27]),
        .I1(prev_value_flip_flop_0_timestamp_out[27]),
        .I2(timestamp_new_0[26]),
        .I3(prev_value_flip_flop_0_timestamp_out[26]),
        .O(\timestamp_new_0[31]_1 [1]));
  LUT4 #(
    .INIT(16'h9009)) 
    dt1_carry__2_i_8
       (.I0(timestamp_new_0[25]),
        .I1(prev_value_flip_flop_0_timestamp_out[25]),
        .I2(timestamp_new_0[24]),
        .I3(prev_value_flip_flop_0_timestamp_out[24]),
        .O(\timestamp_new_0[31]_1 [0]));
  LUT4 #(
    .INIT(16'h22B2)) 
    dt1_carry_i_1
       (.I0(timestamp_new_0[7]),
        .I1(prev_value_flip_flop_0_timestamp_out[7]),
        .I2(timestamp_new_0[6]),
        .I3(prev_value_flip_flop_0_timestamp_out[6]),
        .O(\timestamp_new_0[7]_0 [3]));
  LUT4 #(
    .INIT(16'h22B2)) 
    dt1_carry_i_2
       (.I0(timestamp_new_0[5]),
        .I1(prev_value_flip_flop_0_timestamp_out[5]),
        .I2(timestamp_new_0[4]),
        .I3(prev_value_flip_flop_0_timestamp_out[4]),
        .O(\timestamp_new_0[7]_0 [2]));
  LUT4 #(
    .INIT(16'h22B2)) 
    dt1_carry_i_3
       (.I0(timestamp_new_0[3]),
        .I1(prev_value_flip_flop_0_timestamp_out[3]),
        .I2(timestamp_new_0[2]),
        .I3(prev_value_flip_flop_0_timestamp_out[2]),
        .O(\timestamp_new_0[7]_0 [1]));
  LUT4 #(
    .INIT(16'h22B2)) 
    dt1_carry_i_4
       (.I0(timestamp_new_0[1]),
        .I1(prev_value_flip_flop_0_timestamp_out[1]),
        .I2(timestamp_new_0[0]),
        .I3(prev_value_flip_flop_0_timestamp_out[0]),
        .O(\timestamp_new_0[7]_0 [0]));
  LUT4 #(
    .INIT(16'h9009)) 
    dt1_carry_i_5
       (.I0(timestamp_new_0[7]),
        .I1(prev_value_flip_flop_0_timestamp_out[7]),
        .I2(timestamp_new_0[6]),
        .I3(prev_value_flip_flop_0_timestamp_out[6]),
        .O(\timestamp_new_0[7]_1 [3]));
  LUT4 #(
    .INIT(16'h9009)) 
    dt1_carry_i_6
       (.I0(timestamp_new_0[5]),
        .I1(prev_value_flip_flop_0_timestamp_out[5]),
        .I2(timestamp_new_0[4]),
        .I3(prev_value_flip_flop_0_timestamp_out[4]),
        .O(\timestamp_new_0[7]_1 [2]));
  LUT4 #(
    .INIT(16'h9009)) 
    dt1_carry_i_7
       (.I0(timestamp_new_0[3]),
        .I1(prev_value_flip_flop_0_timestamp_out[3]),
        .I2(timestamp_new_0[2]),
        .I3(prev_value_flip_flop_0_timestamp_out[2]),
        .O(\timestamp_new_0[7]_1 [1]));
  LUT4 #(
    .INIT(16'h9009)) 
    dt1_carry_i_8
       (.I0(timestamp_new_0[1]),
        .I1(prev_value_flip_flop_0_timestamp_out[1]),
        .I2(timestamp_new_0[0]),
        .I3(prev_value_flip_flop_0_timestamp_out[0]),
        .O(\timestamp_new_0[7]_1 [0]));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[0] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(D[0]),
        .Q(Q[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[10] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(D[10]),
        .Q(Q[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[11] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(D[11]),
        .Q(Q[11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[12] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(D[12]),
        .Q(Q[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[13] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(D[13]),
        .Q(Q[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[14] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(D[14]),
        .Q(Q[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[15] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(D[15]),
        .Q(Q[15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[16] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(D[16]),
        .Q(Q[16]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[17] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(D[17]),
        .Q(Q[17]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[18] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(D[18]),
        .Q(Q[18]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[19] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(D[19]),
        .Q(Q[19]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[1] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(D[1]),
        .Q(Q[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[20] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(D[20]),
        .Q(Q[20]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[21] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(D[21]),
        .Q(Q[21]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[22] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(D[22]),
        .Q(Q[22]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[23] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(D[23]),
        .Q(Q[23]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[24] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(D[24]),
        .Q(Q[24]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[25] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(D[25]),
        .Q(Q[25]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[26] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(D[26]),
        .Q(Q[26]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[27] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(D[27]),
        .Q(Q[27]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[28] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(D[28]),
        .Q(Q[28]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[29] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(D[29]),
        .Q(Q[29]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[2] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(D[2]),
        .Q(Q[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[30] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(D[30]),
        .Q(Q[30]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[31] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(D[31]),
        .Q(Q[31]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[3] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(D[3]),
        .Q(Q[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[4] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(D[4]),
        .Q(Q[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[5] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(D[5]),
        .Q(Q[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[6] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(D[6]),
        .Q(Q[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[7] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(D[7]),
        .Q(Q[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[8] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(D[8]),
        .Q(Q[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[9] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(D[9]),
        .Q(Q[9]),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h6)) 
    integral0_carry__0_i_1
       (.I0(\integral_reg[30]_0 [7]),
        .I1(P[7]),
        .O(\integral_reg[7]_0 [3]));
  LUT2 #(
    .INIT(4'h6)) 
    integral0_carry__0_i_2
       (.I0(\integral_reg[30]_0 [6]),
        .I1(P[6]),
        .O(\integral_reg[7]_0 [2]));
  LUT2 #(
    .INIT(4'h6)) 
    integral0_carry__0_i_3
       (.I0(\integral_reg[30]_0 [5]),
        .I1(P[5]),
        .O(\integral_reg[7]_0 [1]));
  LUT2 #(
    .INIT(4'h6)) 
    integral0_carry__0_i_4
       (.I0(\integral_reg[30]_0 [4]),
        .I1(P[4]),
        .O(\integral_reg[7]_0 [0]));
  LUT2 #(
    .INIT(4'h6)) 
    integral0_carry__1_i_1
       (.I0(\integral_reg[30]_0 [11]),
        .I1(P[11]),
        .O(\integral_reg[11]_0 [3]));
  LUT2 #(
    .INIT(4'h6)) 
    integral0_carry__1_i_2
       (.I0(\integral_reg[30]_0 [10]),
        .I1(P[10]),
        .O(\integral_reg[11]_0 [2]));
  LUT2 #(
    .INIT(4'h6)) 
    integral0_carry__1_i_3
       (.I0(\integral_reg[30]_0 [9]),
        .I1(P[9]),
        .O(\integral_reg[11]_0 [1]));
  LUT2 #(
    .INIT(4'h6)) 
    integral0_carry__1_i_4
       (.I0(\integral_reg[30]_0 [8]),
        .I1(P[8]),
        .O(\integral_reg[11]_0 [0]));
  LUT2 #(
    .INIT(4'h6)) 
    integral0_carry__2_i_1
       (.I0(\integral_reg[30]_0 [15]),
        .I1(P[15]),
        .O(\integral_reg[15]_0 [3]));
  LUT2 #(
    .INIT(4'h6)) 
    integral0_carry__2_i_2
       (.I0(\integral_reg[30]_0 [14]),
        .I1(P[14]),
        .O(\integral_reg[15]_0 [2]));
  LUT2 #(
    .INIT(4'h6)) 
    integral0_carry__2_i_3
       (.I0(\integral_reg[30]_0 [13]),
        .I1(P[13]),
        .O(\integral_reg[15]_0 [1]));
  LUT2 #(
    .INIT(4'h6)) 
    integral0_carry__2_i_4
       (.I0(\integral_reg[30]_0 [12]),
        .I1(P[12]),
        .O(\integral_reg[15]_0 [0]));
  LUT2 #(
    .INIT(4'h6)) 
    integral0_carry__3_i_1
       (.I0(\integral_reg[30]_0 [19]),
        .I1(O[3]),
        .O(\integral_reg[19]_0 [3]));
  LUT2 #(
    .INIT(4'h6)) 
    integral0_carry__3_i_2
       (.I0(\integral_reg[30]_0 [18]),
        .I1(O[2]),
        .O(\integral_reg[19]_0 [2]));
  LUT2 #(
    .INIT(4'h6)) 
    integral0_carry__3_i_3
       (.I0(\integral_reg[30]_0 [17]),
        .I1(O[1]),
        .O(\integral_reg[19]_0 [1]));
  LUT2 #(
    .INIT(4'h6)) 
    integral0_carry__3_i_4
       (.I0(\integral_reg[30]_0 [16]),
        .I1(O[0]),
        .O(\integral_reg[19]_0 [0]));
  LUT2 #(
    .INIT(4'h6)) 
    integral0_carry__4_i_1
       (.I0(\integral_reg[30]_0 [23]),
        .I1(\integral_reg[23]_1 [3]),
        .O(\integral_reg[23]_0 [3]));
  LUT2 #(
    .INIT(4'h6)) 
    integral0_carry__4_i_2
       (.I0(\integral_reg[30]_0 [22]),
        .I1(\integral_reg[23]_1 [2]),
        .O(\integral_reg[23]_0 [2]));
  LUT2 #(
    .INIT(4'h6)) 
    integral0_carry__4_i_3
       (.I0(\integral_reg[30]_0 [21]),
        .I1(\integral_reg[23]_1 [1]),
        .O(\integral_reg[23]_0 [1]));
  LUT2 #(
    .INIT(4'h6)) 
    integral0_carry__4_i_4
       (.I0(\integral_reg[30]_0 [20]),
        .I1(\integral_reg[23]_1 [0]),
        .O(\integral_reg[23]_0 [0]));
  LUT2 #(
    .INIT(4'h6)) 
    integral0_carry__5_i_1
       (.I0(\integral_reg[30]_0 [27]),
        .I1(\integral_reg[27]_1 [3]),
        .O(\integral_reg[27]_0 [3]));
  LUT2 #(
    .INIT(4'h6)) 
    integral0_carry__5_i_2
       (.I0(\integral_reg[30]_0 [26]),
        .I1(\integral_reg[27]_1 [2]),
        .O(\integral_reg[27]_0 [2]));
  LUT2 #(
    .INIT(4'h6)) 
    integral0_carry__5_i_3
       (.I0(\integral_reg[30]_0 [25]),
        .I1(\integral_reg[27]_1 [1]),
        .O(\integral_reg[27]_0 [1]));
  LUT2 #(
    .INIT(4'h6)) 
    integral0_carry__5_i_4
       (.I0(\integral_reg[30]_0 [24]),
        .I1(\integral_reg[27]_1 [0]),
        .O(\integral_reg[27]_0 [0]));
  LUT2 #(
    .INIT(4'h6)) 
    integral0_carry__6_i_1
       (.I0(prev_value_flip_flop_0_integral_out),
        .I1(\integral_reg[31]_1 [3]),
        .O(\integral_reg[31]_0 [3]));
  LUT2 #(
    .INIT(4'h6)) 
    integral0_carry__6_i_2
       (.I0(\integral_reg[30]_0 [30]),
        .I1(\integral_reg[31]_1 [2]),
        .O(\integral_reg[31]_0 [2]));
  LUT2 #(
    .INIT(4'h6)) 
    integral0_carry__6_i_3
       (.I0(\integral_reg[30]_0 [29]),
        .I1(\integral_reg[31]_1 [1]),
        .O(\integral_reg[31]_0 [1]));
  LUT2 #(
    .INIT(4'h6)) 
    integral0_carry__6_i_4
       (.I0(\integral_reg[30]_0 [28]),
        .I1(\integral_reg[31]_1 [0]),
        .O(\integral_reg[31]_0 [0]));
  LUT2 #(
    .INIT(4'h6)) 
    integral0_carry_i_1
       (.I0(\integral_reg[30]_0 [3]),
        .I1(P[3]),
        .O(S[3]));
  LUT2 #(
    .INIT(4'h6)) 
    integral0_carry_i_2
       (.I0(\integral_reg[30]_0 [2]),
        .I1(P[2]),
        .O(S[2]));
  LUT2 #(
    .INIT(4'h6)) 
    integral0_carry_i_3
       (.I0(\integral_reg[30]_0 [1]),
        .I1(P[1]),
        .O(S[1]));
  LUT2 #(
    .INIT(4'h6)) 
    integral0_carry_i_4
       (.I0(\integral_reg[30]_0 [0]),
        .I1(P[0]),
        .O(S[0]));
  LUT3 #(
    .INIT(8'hE2)) 
    integral1__1_i_1
       (.I0(dt0[3]),
        .I1(CO),
        .I2(integral1__1[3]),
        .O(B[3]));
  LUT3 #(
    .INIT(8'hE2)) 
    integral1__1_i_2
       (.I0(dt0[2]),
        .I1(CO),
        .I2(integral1__1[2]),
        .O(B[2]));
  LUT3 #(
    .INIT(8'hE2)) 
    integral1__1_i_3
       (.I0(dt0[1]),
        .I1(CO),
        .I2(integral1__1[1]),
        .O(B[1]));
  LUT3 #(
    .INIT(8'hE2)) 
    integral1__1_i_4
       (.I0(dt0[0]),
        .I1(CO),
        .I2(integral1__1[0]),
        .O(B[0]));
  LUT2 #(
    .INIT(4'hE)) 
    \integral[0]_i_1 
       (.I0(\integral[0]_i_2_n_0 ),
        .I1(\integral_reg[31]_2 [0]),
        .O(integral));
  LUT6 #(
    .INIT(64'h0000800000000000)) 
    \integral[0]_i_2 
       (.I0(\integral[0]_i_3_n_0 ),
        .I1(\integral[0]_i_4_n_0 ),
        .I2(\integral[0]_i_5_n_0 ),
        .I3(\integral[0]_i_6_n_0 ),
        .I4(\integral_reg[31]_2 [1]),
        .I5(\integral[0]_i_7_n_0 ),
        .O(\integral[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    \integral[0]_i_3 
       (.I0(\integral_reg[31]_2 [28]),
        .I1(\integral_reg[31]_2 [29]),
        .I2(\integral_reg[31]_2 [26]),
        .I3(\integral_reg[31]_2 [27]),
        .I4(\integral_reg[31]_2 [31]),
        .I5(\integral_reg[31]_2 [30]),
        .O(\integral[0]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    \integral[0]_i_4 
       (.I0(\integral_reg[31]_2 [10]),
        .I1(\integral_reg[31]_2 [11]),
        .I2(\integral_reg[31]_2 [8]),
        .I3(\integral_reg[31]_2 [9]),
        .I4(\integral_reg[31]_2 [13]),
        .I5(\integral_reg[31]_2 [12]),
        .O(\integral[0]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    \integral[0]_i_5 
       (.I0(\integral_reg[31]_2 [4]),
        .I1(\integral_reg[31]_2 [5]),
        .I2(\integral_reg[31]_2 [2]),
        .I3(\integral_reg[31]_2 [3]),
        .I4(\integral_reg[31]_2 [7]),
        .I5(\integral_reg[31]_2 [6]),
        .O(\integral[0]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    \integral[0]_i_6 
       (.I0(\integral_reg[31]_2 [22]),
        .I1(\integral_reg[31]_2 [23]),
        .I2(\integral_reg[31]_2 [20]),
        .I3(\integral_reg[31]_2 [21]),
        .I4(\integral_reg[31]_2 [25]),
        .I5(\integral_reg[31]_2 [24]),
        .O(\integral[0]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    \integral[0]_i_7 
       (.I0(\integral_reg[31]_2 [16]),
        .I1(\integral_reg[31]_2 [17]),
        .I2(\integral_reg[31]_2 [14]),
        .I3(\integral_reg[31]_2 [15]),
        .I4(\integral_reg[31]_2 [19]),
        .I5(\integral_reg[31]_2 [18]),
        .O(\integral[0]_i_7_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[0] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(integral),
        .Q(\integral_reg[30]_0 [0]),
        .R(new_target_angle_available_0));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[10] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\integral_reg[31]_2 [10]),
        .Q(\integral_reg[30]_0 [10]),
        .R(new_target_angle_available_0));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[11] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\integral_reg[31]_2 [11]),
        .Q(\integral_reg[30]_0 [11]),
        .R(new_target_angle_available_0));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[12] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\integral_reg[31]_2 [12]),
        .Q(\integral_reg[30]_0 [12]),
        .R(new_target_angle_available_0));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[13] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\integral_reg[31]_2 [13]),
        .Q(\integral_reg[30]_0 [13]),
        .R(new_target_angle_available_0));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[14] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\integral_reg[31]_2 [14]),
        .Q(\integral_reg[30]_0 [14]),
        .R(new_target_angle_available_0));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[15] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\integral_reg[31]_2 [15]),
        .Q(\integral_reg[30]_0 [15]),
        .R(new_target_angle_available_0));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[16] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\integral_reg[31]_2 [16]),
        .Q(\integral_reg[30]_0 [16]),
        .R(new_target_angle_available_0));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[17] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\integral_reg[31]_2 [17]),
        .Q(\integral_reg[30]_0 [17]),
        .R(new_target_angle_available_0));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[18] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\integral_reg[31]_2 [18]),
        .Q(\integral_reg[30]_0 [18]),
        .R(new_target_angle_available_0));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[19] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\integral_reg[31]_2 [19]),
        .Q(\integral_reg[30]_0 [19]),
        .R(new_target_angle_available_0));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[1] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\integral_reg[31]_2 [1]),
        .Q(\integral_reg[30]_0 [1]),
        .R(new_target_angle_available_0));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[20] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\integral_reg[31]_2 [20]),
        .Q(\integral_reg[30]_0 [20]),
        .R(new_target_angle_available_0));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[21] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\integral_reg[31]_2 [21]),
        .Q(\integral_reg[30]_0 [21]),
        .R(new_target_angle_available_0));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[22] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\integral_reg[31]_2 [22]),
        .Q(\integral_reg[30]_0 [22]),
        .R(new_target_angle_available_0));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[23] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\integral_reg[31]_2 [23]),
        .Q(\integral_reg[30]_0 [23]),
        .R(new_target_angle_available_0));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[24] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\integral_reg[31]_2 [24]),
        .Q(\integral_reg[30]_0 [24]),
        .R(new_target_angle_available_0));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[25] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\integral_reg[31]_2 [25]),
        .Q(\integral_reg[30]_0 [25]),
        .R(new_target_angle_available_0));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[26] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\integral_reg[31]_2 [26]),
        .Q(\integral_reg[30]_0 [26]),
        .R(new_target_angle_available_0));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[27] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\integral_reg[31]_2 [27]),
        .Q(\integral_reg[30]_0 [27]),
        .R(new_target_angle_available_0));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[28] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\integral_reg[31]_2 [28]),
        .Q(\integral_reg[30]_0 [28]),
        .R(new_target_angle_available_0));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[29] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\integral_reg[31]_2 [29]),
        .Q(\integral_reg[30]_0 [29]),
        .R(new_target_angle_available_0));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[2] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\integral_reg[31]_2 [2]),
        .Q(\integral_reg[30]_0 [2]),
        .R(new_target_angle_available_0));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[30] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\integral_reg[31]_2 [30]),
        .Q(\integral_reg[30]_0 [30]),
        .R(new_target_angle_available_0));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[31] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\integral_reg[31]_2 [31]),
        .Q(prev_value_flip_flop_0_integral_out),
        .R(new_target_angle_available_0));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[3] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\integral_reg[31]_2 [3]),
        .Q(\integral_reg[30]_0 [3]),
        .R(new_target_angle_available_0));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[4] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\integral_reg[31]_2 [4]),
        .Q(\integral_reg[30]_0 [4]),
        .R(new_target_angle_available_0));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[5] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\integral_reg[31]_2 [5]),
        .Q(\integral_reg[30]_0 [5]),
        .R(new_target_angle_available_0));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[6] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\integral_reg[31]_2 [6]),
        .Q(\integral_reg[30]_0 [6]),
        .R(new_target_angle_available_0));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[7] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\integral_reg[31]_2 [7]),
        .Q(\integral_reg[30]_0 [7]),
        .R(new_target_angle_available_0));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[8] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\integral_reg[31]_2 [8]),
        .Q(\integral_reg[30]_0 [8]),
        .R(new_target_angle_available_0));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[9] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\integral_reg[31]_2 [9]),
        .Q(\integral_reg[30]_0 [9]),
        .R(new_target_angle_available_0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_reg[0] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\timestamp_reg[31]_0 [0]),
        .Q(prev_value_flip_flop_0_timestamp_out[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_reg[10] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\timestamp_reg[31]_0 [10]),
        .Q(prev_value_flip_flop_0_timestamp_out[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_reg[11] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\timestamp_reg[31]_0 [11]),
        .Q(prev_value_flip_flop_0_timestamp_out[11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_reg[12] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\timestamp_reg[31]_0 [12]),
        .Q(prev_value_flip_flop_0_timestamp_out[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_reg[13] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\timestamp_reg[31]_0 [13]),
        .Q(prev_value_flip_flop_0_timestamp_out[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_reg[14] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\timestamp_reg[31]_0 [14]),
        .Q(prev_value_flip_flop_0_timestamp_out[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_reg[15] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\timestamp_reg[31]_0 [15]),
        .Q(prev_value_flip_flop_0_timestamp_out[15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_reg[16] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\timestamp_reg[31]_0 [16]),
        .Q(prev_value_flip_flop_0_timestamp_out[16]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_reg[17] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\timestamp_reg[31]_0 [17]),
        .Q(prev_value_flip_flop_0_timestamp_out[17]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_reg[18] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\timestamp_reg[31]_0 [18]),
        .Q(prev_value_flip_flop_0_timestamp_out[18]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_reg[19] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\timestamp_reg[31]_0 [19]),
        .Q(prev_value_flip_flop_0_timestamp_out[19]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_reg[1] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\timestamp_reg[31]_0 [1]),
        .Q(prev_value_flip_flop_0_timestamp_out[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_reg[20] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\timestamp_reg[31]_0 [20]),
        .Q(prev_value_flip_flop_0_timestamp_out[20]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_reg[21] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\timestamp_reg[31]_0 [21]),
        .Q(prev_value_flip_flop_0_timestamp_out[21]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_reg[22] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\timestamp_reg[31]_0 [22]),
        .Q(prev_value_flip_flop_0_timestamp_out[22]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_reg[23] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\timestamp_reg[31]_0 [23]),
        .Q(prev_value_flip_flop_0_timestamp_out[23]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_reg[24] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\timestamp_reg[31]_0 [24]),
        .Q(prev_value_flip_flop_0_timestamp_out[24]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_reg[25] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\timestamp_reg[31]_0 [25]),
        .Q(prev_value_flip_flop_0_timestamp_out[25]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_reg[26] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\timestamp_reg[31]_0 [26]),
        .Q(prev_value_flip_flop_0_timestamp_out[26]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_reg[27] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\timestamp_reg[31]_0 [27]),
        .Q(prev_value_flip_flop_0_timestamp_out[27]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_reg[28] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\timestamp_reg[31]_0 [28]),
        .Q(prev_value_flip_flop_0_timestamp_out[28]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_reg[29] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\timestamp_reg[31]_0 [29]),
        .Q(prev_value_flip_flop_0_timestamp_out[29]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_reg[2] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\timestamp_reg[31]_0 [2]),
        .Q(prev_value_flip_flop_0_timestamp_out[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_reg[30] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\timestamp_reg[31]_0 [30]),
        .Q(prev_value_flip_flop_0_timestamp_out[30]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_reg[31] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\timestamp_reg[31]_0 [31]),
        .Q(prev_value_flip_flop_0_timestamp_out[31]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_reg[3] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\timestamp_reg[31]_0 [3]),
        .Q(prev_value_flip_flop_0_timestamp_out[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_reg[4] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\timestamp_reg[31]_0 [4]),
        .Q(prev_value_flip_flop_0_timestamp_out[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_reg[5] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\timestamp_reg[31]_0 [5]),
        .Q(prev_value_flip_flop_0_timestamp_out[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_reg[6] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\timestamp_reg[31]_0 [6]),
        .Q(prev_value_flip_flop_0_timestamp_out[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_reg[7] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\timestamp_reg[31]_0 [7]),
        .Q(prev_value_flip_flop_0_timestamp_out[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_reg[8] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\timestamp_reg[31]_0 [8]),
        .Q(prev_value_flip_flop_0_timestamp_out[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_reg[9] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\timestamp_reg[31]_0 [9]),
        .Q(prev_value_flip_flop_0_timestamp_out[9]),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "term_calculation" *) 
module design_1_pid_expand_time_wrap_0_0_term_calculation
   (E,
    p_term_0,
    i_term_0,
    d_term_0,
    S,
    \i_term_interim_reg[6]_0 ,
    DI,
    integral1_i_19,
    integral1_i_20,
    integral1__1_i_18,
    integral1__1_i_19,
    integral1__1_i_16,
    initial_math_0_ps_ready_out,
    sys_clk,
    error,
    kp_in_0,
    I2,
    SR,
    ki_in_0,
    D,
    d_term0_0,
    kd_in_0,
    derivative,
    dt0);
  output [0:0]E;
  output [24:0]p_term_0;
  output [31:0]i_term_0;
  output [31:0]d_term_0;
  output [2:0]S;
  output [2:0]\i_term_interim_reg[6]_0 ;
  output [0:0]DI;
  output integral1_i_19;
  output integral1_i_20;
  output integral1__1_i_18;
  output integral1__1_i_19;
  output integral1__1_i_16;
  input initial_math_0_ps_ready_out;
  input sys_clk;
  input error;
  input [7:0]kp_in_0;
  input [24:0]I2;
  input [0:0]SR;
  input [7:0]ki_in_0;
  input [31:0]D;
  input d_term0_0;
  input [7:0]kd_in_0;
  input [31:0]derivative;
  input [29:0]dt0;

  wire [31:0]D;
  wire [0:0]DI;
  wire [0:0]E;
  wire [24:0]I2;
  wire [2:0]S;
  wire [0:0]SR;
  wire d_term0_0;
  wire d_term0_n_10;
  wire d_term0_n_100;
  wire d_term0_n_101;
  wire d_term0_n_102;
  wire d_term0_n_103;
  wire d_term0_n_104;
  wire d_term0_n_105;
  wire d_term0_n_106;
  wire d_term0_n_107;
  wire d_term0_n_108;
  wire d_term0_n_109;
  wire d_term0_n_11;
  wire d_term0_n_110;
  wire d_term0_n_111;
  wire d_term0_n_112;
  wire d_term0_n_113;
  wire d_term0_n_114;
  wire d_term0_n_115;
  wire d_term0_n_116;
  wire d_term0_n_117;
  wire d_term0_n_118;
  wire d_term0_n_119;
  wire d_term0_n_12;
  wire d_term0_n_120;
  wire d_term0_n_121;
  wire d_term0_n_122;
  wire d_term0_n_123;
  wire d_term0_n_124;
  wire d_term0_n_125;
  wire d_term0_n_126;
  wire d_term0_n_127;
  wire d_term0_n_128;
  wire d_term0_n_129;
  wire d_term0_n_13;
  wire d_term0_n_130;
  wire d_term0_n_131;
  wire d_term0_n_132;
  wire d_term0_n_133;
  wire d_term0_n_134;
  wire d_term0_n_135;
  wire d_term0_n_136;
  wire d_term0_n_137;
  wire d_term0_n_138;
  wire d_term0_n_139;
  wire d_term0_n_14;
  wire d_term0_n_140;
  wire d_term0_n_141;
  wire d_term0_n_142;
  wire d_term0_n_143;
  wire d_term0_n_144;
  wire d_term0_n_145;
  wire d_term0_n_146;
  wire d_term0_n_147;
  wire d_term0_n_148;
  wire d_term0_n_149;
  wire d_term0_n_15;
  wire d_term0_n_150;
  wire d_term0_n_151;
  wire d_term0_n_152;
  wire d_term0_n_153;
  wire d_term0_n_16;
  wire d_term0_n_17;
  wire d_term0_n_18;
  wire d_term0_n_19;
  wire d_term0_n_20;
  wire d_term0_n_21;
  wire d_term0_n_22;
  wire d_term0_n_23;
  wire d_term0_n_58;
  wire d_term0_n_59;
  wire d_term0_n_6;
  wire d_term0_n_60;
  wire d_term0_n_61;
  wire d_term0_n_62;
  wire d_term0_n_63;
  wire d_term0_n_64;
  wire d_term0_n_65;
  wire d_term0_n_66;
  wire d_term0_n_67;
  wire d_term0_n_68;
  wire d_term0_n_69;
  wire d_term0_n_7;
  wire d_term0_n_70;
  wire d_term0_n_71;
  wire d_term0_n_72;
  wire d_term0_n_73;
  wire d_term0_n_74;
  wire d_term0_n_75;
  wire d_term0_n_76;
  wire d_term0_n_77;
  wire d_term0_n_78;
  wire d_term0_n_79;
  wire d_term0_n_8;
  wire d_term0_n_80;
  wire d_term0_n_81;
  wire d_term0_n_82;
  wire d_term0_n_83;
  wire d_term0_n_84;
  wire d_term0_n_85;
  wire d_term0_n_86;
  wire d_term0_n_87;
  wire d_term0_n_88;
  wire d_term0_n_89;
  wire d_term0_n_9;
  wire d_term0_n_90;
  wire d_term0_n_91;
  wire d_term0_n_92;
  wire d_term0_n_93;
  wire d_term0_n_94;
  wire d_term0_n_95;
  wire d_term0_n_96;
  wire d_term0_n_97;
  wire d_term0_n_98;
  wire d_term0_n_99;
  wire [31:0]d_term_0;
  wire d_term_interim_reg_n_58;
  wire d_term_interim_reg_n_59;
  wire d_term_interim_reg_n_60;
  wire d_term_interim_reg_n_61;
  wire d_term_interim_reg_n_62;
  wire d_term_interim_reg_n_63;
  wire d_term_interim_reg_n_64;
  wire d_term_interim_reg_n_65;
  wire d_term_interim_reg_n_66;
  wire d_term_interim_reg_n_67;
  wire d_term_interim_reg_n_68;
  wire d_term_interim_reg_n_69;
  wire d_term_interim_reg_n_70;
  wire d_term_interim_reg_n_71;
  wire d_term_interim_reg_n_72;
  wire d_term_interim_reg_n_73;
  wire d_term_interim_reg_n_74;
  wire d_term_interim_reg_n_75;
  wire d_term_interim_reg_n_76;
  wire d_term_interim_reg_n_77;
  wire d_term_interim_reg_n_78;
  wire d_term_interim_reg_n_79;
  wire d_term_interim_reg_n_80;
  wire d_term_interim_reg_n_81;
  wire d_term_interim_reg_n_82;
  wire d_term_interim_reg_n_83;
  wire d_term_interim_reg_n_84;
  wire d_term_interim_reg_n_85;
  wire d_term_interim_reg_n_86;
  wire d_term_interim_reg_n_87;
  wire d_term_interim_reg_n_88;
  wire d_term_interim_reg_n_89;
  wire d_term_interim_reg_n_90;
  wire [31:0]derivative;
  wire [29:0]dt0;
  wire error;
  wire i_term0_n_10;
  wire i_term0_n_100;
  wire i_term0_n_101;
  wire i_term0_n_102;
  wire i_term0_n_103;
  wire i_term0_n_104;
  wire i_term0_n_105;
  wire i_term0_n_106;
  wire i_term0_n_107;
  wire i_term0_n_108;
  wire i_term0_n_109;
  wire i_term0_n_11;
  wire i_term0_n_110;
  wire i_term0_n_111;
  wire i_term0_n_112;
  wire i_term0_n_113;
  wire i_term0_n_114;
  wire i_term0_n_115;
  wire i_term0_n_116;
  wire i_term0_n_117;
  wire i_term0_n_118;
  wire i_term0_n_119;
  wire i_term0_n_12;
  wire i_term0_n_120;
  wire i_term0_n_121;
  wire i_term0_n_122;
  wire i_term0_n_123;
  wire i_term0_n_124;
  wire i_term0_n_125;
  wire i_term0_n_126;
  wire i_term0_n_127;
  wire i_term0_n_128;
  wire i_term0_n_129;
  wire i_term0_n_13;
  wire i_term0_n_130;
  wire i_term0_n_131;
  wire i_term0_n_132;
  wire i_term0_n_133;
  wire i_term0_n_134;
  wire i_term0_n_135;
  wire i_term0_n_136;
  wire i_term0_n_137;
  wire i_term0_n_138;
  wire i_term0_n_139;
  wire i_term0_n_14;
  wire i_term0_n_140;
  wire i_term0_n_141;
  wire i_term0_n_142;
  wire i_term0_n_143;
  wire i_term0_n_144;
  wire i_term0_n_145;
  wire i_term0_n_146;
  wire i_term0_n_147;
  wire i_term0_n_148;
  wire i_term0_n_149;
  wire i_term0_n_15;
  wire i_term0_n_150;
  wire i_term0_n_151;
  wire i_term0_n_152;
  wire i_term0_n_153;
  wire i_term0_n_16;
  wire i_term0_n_17;
  wire i_term0_n_18;
  wire i_term0_n_19;
  wire i_term0_n_20;
  wire i_term0_n_21;
  wire i_term0_n_22;
  wire i_term0_n_23;
  wire i_term0_n_58;
  wire i_term0_n_59;
  wire i_term0_n_6;
  wire i_term0_n_60;
  wire i_term0_n_61;
  wire i_term0_n_62;
  wire i_term0_n_63;
  wire i_term0_n_64;
  wire i_term0_n_65;
  wire i_term0_n_66;
  wire i_term0_n_67;
  wire i_term0_n_68;
  wire i_term0_n_69;
  wire i_term0_n_7;
  wire i_term0_n_70;
  wire i_term0_n_71;
  wire i_term0_n_72;
  wire i_term0_n_73;
  wire i_term0_n_74;
  wire i_term0_n_75;
  wire i_term0_n_76;
  wire i_term0_n_77;
  wire i_term0_n_78;
  wire i_term0_n_79;
  wire i_term0_n_8;
  wire i_term0_n_80;
  wire i_term0_n_81;
  wire i_term0_n_82;
  wire i_term0_n_83;
  wire i_term0_n_84;
  wire i_term0_n_85;
  wire i_term0_n_86;
  wire i_term0_n_87;
  wire i_term0_n_88;
  wire i_term0_n_89;
  wire i_term0_n_9;
  wire i_term0_n_90;
  wire i_term0_n_91;
  wire i_term0_n_92;
  wire i_term0_n_93;
  wire i_term0_n_94;
  wire i_term0_n_95;
  wire i_term0_n_96;
  wire i_term0_n_97;
  wire i_term0_n_98;
  wire i_term0_n_99;
  wire [31:0]i_term_0;
  wire [2:0]\i_term_interim_reg[6]_0 ;
  wire i_term_interim_reg_n_58;
  wire i_term_interim_reg_n_59;
  wire i_term_interim_reg_n_60;
  wire i_term_interim_reg_n_61;
  wire i_term_interim_reg_n_62;
  wire i_term_interim_reg_n_63;
  wire i_term_interim_reg_n_64;
  wire i_term_interim_reg_n_65;
  wire i_term_interim_reg_n_66;
  wire i_term_interim_reg_n_67;
  wire i_term_interim_reg_n_68;
  wire i_term_interim_reg_n_69;
  wire i_term_interim_reg_n_70;
  wire i_term_interim_reg_n_71;
  wire i_term_interim_reg_n_72;
  wire i_term_interim_reg_n_73;
  wire i_term_interim_reg_n_74;
  wire i_term_interim_reg_n_75;
  wire i_term_interim_reg_n_76;
  wire i_term_interim_reg_n_77;
  wire i_term_interim_reg_n_78;
  wire i_term_interim_reg_n_79;
  wire i_term_interim_reg_n_80;
  wire i_term_interim_reg_n_81;
  wire i_term_interim_reg_n_82;
  wire i_term_interim_reg_n_83;
  wire i_term_interim_reg_n_84;
  wire i_term_interim_reg_n_85;
  wire i_term_interim_reg_n_86;
  wire i_term_interim_reg_n_87;
  wire i_term_interim_reg_n_88;
  wire i_term_interim_reg_n_89;
  wire i_term_interim_reg_n_90;
  wire initial_math_0_ps_ready_out;
  wire integral1__1_i_16;
  wire integral1__1_i_18;
  wire integral1__1_i_19;
  wire integral1_i_19;
  wire integral1_i_20;
  wire [7:0]kd_in_0;
  wire [7:0]ki_in_0;
  wire [7:0]kp_in_0;
  wire p_term1_n_72;
  wire p_term1_n_73;
  wire p_term1_n_74;
  wire p_term1_n_75;
  wire p_term1_n_76;
  wire p_term1_n_77;
  wire p_term1_n_78;
  wire p_term1_n_79;
  wire p_term1_n_80;
  wire [24:0]p_term_0;
  wire sys_clk;
  wire NLW_d_term0_CARRYCASCOUT_UNCONNECTED;
  wire NLW_d_term0_MULTSIGNOUT_UNCONNECTED;
  wire NLW_d_term0_OVERFLOW_UNCONNECTED;
  wire NLW_d_term0_PATTERNBDETECT_UNCONNECTED;
  wire NLW_d_term0_PATTERNDETECT_UNCONNECTED;
  wire NLW_d_term0_UNDERFLOW_UNCONNECTED;
  wire [29:0]NLW_d_term0_ACOUT_UNCONNECTED;
  wire [3:0]NLW_d_term0_CARRYOUT_UNCONNECTED;
  wire NLW_d_term_interim_reg_CARRYCASCOUT_UNCONNECTED;
  wire NLW_d_term_interim_reg_MULTSIGNOUT_UNCONNECTED;
  wire NLW_d_term_interim_reg_OVERFLOW_UNCONNECTED;
  wire NLW_d_term_interim_reg_PATTERNBDETECT_UNCONNECTED;
  wire NLW_d_term_interim_reg_PATTERNDETECT_UNCONNECTED;
  wire NLW_d_term_interim_reg_UNDERFLOW_UNCONNECTED;
  wire [29:0]NLW_d_term_interim_reg_ACOUT_UNCONNECTED;
  wire [17:0]NLW_d_term_interim_reg_BCOUT_UNCONNECTED;
  wire [3:0]NLW_d_term_interim_reg_CARRYOUT_UNCONNECTED;
  wire [47:0]NLW_d_term_interim_reg_PCOUT_UNCONNECTED;
  wire NLW_i_term0_CARRYCASCOUT_UNCONNECTED;
  wire NLW_i_term0_MULTSIGNOUT_UNCONNECTED;
  wire NLW_i_term0_OVERFLOW_UNCONNECTED;
  wire NLW_i_term0_PATTERNBDETECT_UNCONNECTED;
  wire NLW_i_term0_PATTERNDETECT_UNCONNECTED;
  wire NLW_i_term0_UNDERFLOW_UNCONNECTED;
  wire [29:0]NLW_i_term0_ACOUT_UNCONNECTED;
  wire [3:0]NLW_i_term0_CARRYOUT_UNCONNECTED;
  wire NLW_i_term_interim_reg_CARRYCASCOUT_UNCONNECTED;
  wire NLW_i_term_interim_reg_MULTSIGNOUT_UNCONNECTED;
  wire NLW_i_term_interim_reg_OVERFLOW_UNCONNECTED;
  wire NLW_i_term_interim_reg_PATTERNBDETECT_UNCONNECTED;
  wire NLW_i_term_interim_reg_PATTERNDETECT_UNCONNECTED;
  wire NLW_i_term_interim_reg_UNDERFLOW_UNCONNECTED;
  wire [29:0]NLW_i_term_interim_reg_ACOUT_UNCONNECTED;
  wire [17:0]NLW_i_term_interim_reg_BCOUT_UNCONNECTED;
  wire [3:0]NLW_i_term_interim_reg_CARRYOUT_UNCONNECTED;
  wire [47:0]NLW_i_term_interim_reg_PCOUT_UNCONNECTED;
  wire NLW_p_term1_CARRYCASCOUT_UNCONNECTED;
  wire NLW_p_term1_MULTSIGNOUT_UNCONNECTED;
  wire NLW_p_term1_OVERFLOW_UNCONNECTED;
  wire NLW_p_term1_PATTERNBDETECT_UNCONNECTED;
  wire NLW_p_term1_PATTERNDETECT_UNCONNECTED;
  wire NLW_p_term1_UNDERFLOW_UNCONNECTED;
  wire [29:0]NLW_p_term1_ACOUT_UNCONNECTED;
  wire [17:0]NLW_p_term1_BCOUT_UNCONNECTED;
  wire [3:0]NLW_p_term1_CARRYOUT_UNCONNECTED;
  wire [47:34]NLW_p_term1_P_UNCONNECTED;
  wire [47:0]NLW_p_term1_PCOUT_UNCONNECTED;

  (* METHODOLOGY_DRC_VIOS = "{SYNTH-11 {cell *THIS*}}" *) 
  DSP48E1 #(
    .ACASCREG(1),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(1),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(1),
    .BREG(1),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(0),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(0),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    d_term0
       (.A({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,derivative[16:0]}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(NLW_d_term0_ACOUT_UNCONNECTED[29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,kd_in_0}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT({d_term0_n_6,d_term0_n_7,d_term0_n_8,d_term0_n_9,d_term0_n_10,d_term0_n_11,d_term0_n_12,d_term0_n_13,d_term0_n_14,d_term0_n_15,d_term0_n_16,d_term0_n_17,d_term0_n_18,d_term0_n_19,d_term0_n_20,d_term0_n_21,d_term0_n_22,d_term0_n_23}),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_d_term0_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(NLW_d_term0_CARRYOUT_UNCONNECTED[3:0]),
        .CEA1(1'b0),
        .CEA2(error),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b1),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(1'b0),
        .CEP(1'b0),
        .CLK(sys_clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_d_term0_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(NLW_d_term0_OVERFLOW_UNCONNECTED),
        .P({d_term0_n_58,d_term0_n_59,d_term0_n_60,d_term0_n_61,d_term0_n_62,d_term0_n_63,d_term0_n_64,d_term0_n_65,d_term0_n_66,d_term0_n_67,d_term0_n_68,d_term0_n_69,d_term0_n_70,d_term0_n_71,d_term0_n_72,d_term0_n_73,d_term0_n_74,d_term0_n_75,d_term0_n_76,d_term0_n_77,d_term0_n_78,d_term0_n_79,d_term0_n_80,d_term0_n_81,d_term0_n_82,d_term0_n_83,d_term0_n_84,d_term0_n_85,d_term0_n_86,d_term0_n_87,d_term0_n_88,d_term0_n_89,d_term0_n_90,d_term0_n_91,d_term0_n_92,d_term0_n_93,d_term0_n_94,d_term0_n_95,d_term0_n_96,d_term0_n_97,d_term0_n_98,d_term0_n_99,d_term0_n_100,d_term0_n_101,d_term0_n_102,d_term0_n_103,d_term0_n_104,d_term0_n_105}),
        .PATTERNBDETECT(NLW_d_term0_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_d_term0_PATTERNDETECT_UNCONNECTED),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT({d_term0_n_106,d_term0_n_107,d_term0_n_108,d_term0_n_109,d_term0_n_110,d_term0_n_111,d_term0_n_112,d_term0_n_113,d_term0_n_114,d_term0_n_115,d_term0_n_116,d_term0_n_117,d_term0_n_118,d_term0_n_119,d_term0_n_120,d_term0_n_121,d_term0_n_122,d_term0_n_123,d_term0_n_124,d_term0_n_125,d_term0_n_126,d_term0_n_127,d_term0_n_128,d_term0_n_129,d_term0_n_130,d_term0_n_131,d_term0_n_132,d_term0_n_133,d_term0_n_134,d_term0_n_135,d_term0_n_136,d_term0_n_137,d_term0_n_138,d_term0_n_139,d_term0_n_140,d_term0_n_141,d_term0_n_142,d_term0_n_143,d_term0_n_144,d_term0_n_145,d_term0_n_146,d_term0_n_147,d_term0_n_148,d_term0_n_149,d_term0_n_150,d_term0_n_151,d_term0_n_152,d_term0_n_153}),
        .RSTA(d_term0_0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(1'b0),
        .RSTP(1'b0),
        .UNDERFLOW(NLW_d_term0_UNDERFLOW_UNCONNECTED));
  DSP48E1 #(
    .ACASCREG(1),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(1),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(0),
    .BREG(0),
    .B_INPUT("CASCADE"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(0),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(1),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    d_term_interim_reg
       (.A({derivative[31],derivative[31],derivative[31],derivative[31],derivative[31],derivative[31],derivative[31],derivative[31],derivative[31],derivative[31],derivative[31],derivative[31],derivative[31],derivative[31],derivative[31],derivative[31:17]}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(NLW_d_term_interim_reg_ACOUT_UNCONNECTED[29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCIN({d_term0_n_6,d_term0_n_7,d_term0_n_8,d_term0_n_9,d_term0_n_10,d_term0_n_11,d_term0_n_12,d_term0_n_13,d_term0_n_14,d_term0_n_15,d_term0_n_16,d_term0_n_17,d_term0_n_18,d_term0_n_19,d_term0_n_20,d_term0_n_21,d_term0_n_22,d_term0_n_23}),
        .BCOUT(NLW_d_term_interim_reg_BCOUT_UNCONNECTED[17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_d_term_interim_reg_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(NLW_d_term_interim_reg_CARRYOUT_UNCONNECTED[3:0]),
        .CEA1(1'b0),
        .CEA2(error),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b0),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(1'b0),
        .CEP(E),
        .CLK(sys_clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_d_term_interim_reg_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b1,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(NLW_d_term_interim_reg_OVERFLOW_UNCONNECTED),
        .P({d_term_interim_reg_n_58,d_term_interim_reg_n_59,d_term_interim_reg_n_60,d_term_interim_reg_n_61,d_term_interim_reg_n_62,d_term_interim_reg_n_63,d_term_interim_reg_n_64,d_term_interim_reg_n_65,d_term_interim_reg_n_66,d_term_interim_reg_n_67,d_term_interim_reg_n_68,d_term_interim_reg_n_69,d_term_interim_reg_n_70,d_term_interim_reg_n_71,d_term_interim_reg_n_72,d_term_interim_reg_n_73,d_term_interim_reg_n_74,d_term_interim_reg_n_75,d_term_interim_reg_n_76,d_term_interim_reg_n_77,d_term_interim_reg_n_78,d_term_interim_reg_n_79,d_term_interim_reg_n_80,d_term_interim_reg_n_81,d_term_interim_reg_n_82,d_term_interim_reg_n_83,d_term_interim_reg_n_84,d_term_interim_reg_n_85,d_term_interim_reg_n_86,d_term_interim_reg_n_87,d_term_interim_reg_n_88,d_term_interim_reg_n_89,d_term_interim_reg_n_90,d_term_0[31:17]}),
        .PATTERNBDETECT(NLW_d_term_interim_reg_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_d_term_interim_reg_PATTERNDETECT_UNCONNECTED),
        .PCIN({d_term0_n_106,d_term0_n_107,d_term0_n_108,d_term0_n_109,d_term0_n_110,d_term0_n_111,d_term0_n_112,d_term0_n_113,d_term0_n_114,d_term0_n_115,d_term0_n_116,d_term0_n_117,d_term0_n_118,d_term0_n_119,d_term0_n_120,d_term0_n_121,d_term0_n_122,d_term0_n_123,d_term0_n_124,d_term0_n_125,d_term0_n_126,d_term0_n_127,d_term0_n_128,d_term0_n_129,d_term0_n_130,d_term0_n_131,d_term0_n_132,d_term0_n_133,d_term0_n_134,d_term0_n_135,d_term0_n_136,d_term0_n_137,d_term0_n_138,d_term0_n_139,d_term0_n_140,d_term0_n_141,d_term0_n_142,d_term0_n_143,d_term0_n_144,d_term0_n_145,d_term0_n_146,d_term0_n_147,d_term0_n_148,d_term0_n_149,d_term0_n_150,d_term0_n_151,d_term0_n_152,d_term0_n_153}),
        .PCOUT(NLW_d_term_interim_reg_PCOUT_UNCONNECTED[47:0]),
        .RSTA(d_term0_0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(1'b0),
        .RSTP(1'b0),
        .UNDERFLOW(NLW_d_term_interim_reg_UNDERFLOW_UNCONNECTED));
  FDRE \d_term_interim_reg[0] 
       (.C(sys_clk),
        .CE(E),
        .D(d_term0_n_105),
        .Q(d_term_0[0]),
        .R(1'b0));
  FDRE \d_term_interim_reg[10] 
       (.C(sys_clk),
        .CE(E),
        .D(d_term0_n_95),
        .Q(d_term_0[10]),
        .R(1'b0));
  FDRE \d_term_interim_reg[11] 
       (.C(sys_clk),
        .CE(E),
        .D(d_term0_n_94),
        .Q(d_term_0[11]),
        .R(1'b0));
  FDRE \d_term_interim_reg[12] 
       (.C(sys_clk),
        .CE(E),
        .D(d_term0_n_93),
        .Q(d_term_0[12]),
        .R(1'b0));
  FDRE \d_term_interim_reg[13] 
       (.C(sys_clk),
        .CE(E),
        .D(d_term0_n_92),
        .Q(d_term_0[13]),
        .R(1'b0));
  FDRE \d_term_interim_reg[14] 
       (.C(sys_clk),
        .CE(E),
        .D(d_term0_n_91),
        .Q(d_term_0[14]),
        .R(1'b0));
  FDRE \d_term_interim_reg[15] 
       (.C(sys_clk),
        .CE(E),
        .D(d_term0_n_90),
        .Q(d_term_0[15]),
        .R(1'b0));
  FDRE \d_term_interim_reg[16] 
       (.C(sys_clk),
        .CE(E),
        .D(d_term0_n_89),
        .Q(d_term_0[16]),
        .R(1'b0));
  FDRE \d_term_interim_reg[1] 
       (.C(sys_clk),
        .CE(E),
        .D(d_term0_n_104),
        .Q(d_term_0[1]),
        .R(1'b0));
  FDRE \d_term_interim_reg[2] 
       (.C(sys_clk),
        .CE(E),
        .D(d_term0_n_103),
        .Q(d_term_0[2]),
        .R(1'b0));
  FDRE \d_term_interim_reg[3] 
       (.C(sys_clk),
        .CE(E),
        .D(d_term0_n_102),
        .Q(d_term_0[3]),
        .R(1'b0));
  FDRE \d_term_interim_reg[4] 
       (.C(sys_clk),
        .CE(E),
        .D(d_term0_n_101),
        .Q(d_term_0[4]),
        .R(1'b0));
  FDRE \d_term_interim_reg[5] 
       (.C(sys_clk),
        .CE(E),
        .D(d_term0_n_100),
        .Q(d_term_0[5]),
        .R(1'b0));
  FDRE \d_term_interim_reg[6] 
       (.C(sys_clk),
        .CE(E),
        .D(d_term0_n_99),
        .Q(d_term_0[6]),
        .R(1'b0));
  FDRE \d_term_interim_reg[7] 
       (.C(sys_clk),
        .CE(E),
        .D(d_term0_n_98),
        .Q(d_term_0[7]),
        .R(1'b0));
  FDRE \d_term_interim_reg[8] 
       (.C(sys_clk),
        .CE(E),
        .D(d_term0_n_97),
        .Q(d_term_0[8]),
        .R(1'b0));
  FDRE \d_term_interim_reg[9] 
       (.C(sys_clk),
        .CE(E),
        .D(d_term0_n_96),
        .Q(d_term_0[9]),
        .R(1'b0));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    d_term_interim_reg_i_31
       (.I0(dt0[20]),
        .I1(dt0[21]),
        .I2(dt0[18]),
        .I3(dt0[19]),
        .I4(dt0[23]),
        .I5(dt0[22]),
        .O(integral1__1_i_18));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    d_term_interim_reg_i_32
       (.I0(dt0[26]),
        .I1(dt0[27]),
        .I2(dt0[24]),
        .I3(dt0[25]),
        .I4(dt0[29]),
        .I5(dt0[28]),
        .O(integral1__1_i_16));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    d_term_interim_reg_i_33
       (.I0(dt0[14]),
        .I1(dt0[15]),
        .I2(dt0[12]),
        .I3(dt0[13]),
        .I4(dt0[17]),
        .I5(dt0[16]),
        .O(integral1__1_i_19));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    d_term_interim_reg_i_34
       (.I0(dt0[8]),
        .I1(dt0[9]),
        .I2(dt0[6]),
        .I3(dt0[7]),
        .I4(dt0[11]),
        .I5(dt0[10]),
        .O(integral1_i_19));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    d_term_interim_reg_i_36
       (.I0(dt0[2]),
        .I1(dt0[3]),
        .I2(dt0[0]),
        .I3(dt0[1]),
        .I4(dt0[5]),
        .I5(dt0[4]),
        .O(integral1_i_20));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-11 {cell *THIS*}}" *) 
  DSP48E1 #(
    .ACASCREG(1),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(1),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(1),
    .BREG(1),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(0),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(0),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    i_term0
       (.A({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,D[16:0]}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(NLW_i_term0_ACOUT_UNCONNECTED[29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,ki_in_0}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT({i_term0_n_6,i_term0_n_7,i_term0_n_8,i_term0_n_9,i_term0_n_10,i_term0_n_11,i_term0_n_12,i_term0_n_13,i_term0_n_14,i_term0_n_15,i_term0_n_16,i_term0_n_17,i_term0_n_18,i_term0_n_19,i_term0_n_20,i_term0_n_21,i_term0_n_22,i_term0_n_23}),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_i_term0_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(NLW_i_term0_CARRYOUT_UNCONNECTED[3:0]),
        .CEA1(1'b0),
        .CEA2(initial_math_0_ps_ready_out),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b1),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(1'b0),
        .CEP(1'b0),
        .CLK(sys_clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_i_term0_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(NLW_i_term0_OVERFLOW_UNCONNECTED),
        .P({i_term0_n_58,i_term0_n_59,i_term0_n_60,i_term0_n_61,i_term0_n_62,i_term0_n_63,i_term0_n_64,i_term0_n_65,i_term0_n_66,i_term0_n_67,i_term0_n_68,i_term0_n_69,i_term0_n_70,i_term0_n_71,i_term0_n_72,i_term0_n_73,i_term0_n_74,i_term0_n_75,i_term0_n_76,i_term0_n_77,i_term0_n_78,i_term0_n_79,i_term0_n_80,i_term0_n_81,i_term0_n_82,i_term0_n_83,i_term0_n_84,i_term0_n_85,i_term0_n_86,i_term0_n_87,i_term0_n_88,i_term0_n_89,i_term0_n_90,i_term0_n_91,i_term0_n_92,i_term0_n_93,i_term0_n_94,i_term0_n_95,i_term0_n_96,i_term0_n_97,i_term0_n_98,i_term0_n_99,i_term0_n_100,i_term0_n_101,i_term0_n_102,i_term0_n_103,i_term0_n_104,i_term0_n_105}),
        .PATTERNBDETECT(NLW_i_term0_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_i_term0_PATTERNDETECT_UNCONNECTED),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT({i_term0_n_106,i_term0_n_107,i_term0_n_108,i_term0_n_109,i_term0_n_110,i_term0_n_111,i_term0_n_112,i_term0_n_113,i_term0_n_114,i_term0_n_115,i_term0_n_116,i_term0_n_117,i_term0_n_118,i_term0_n_119,i_term0_n_120,i_term0_n_121,i_term0_n_122,i_term0_n_123,i_term0_n_124,i_term0_n_125,i_term0_n_126,i_term0_n_127,i_term0_n_128,i_term0_n_129,i_term0_n_130,i_term0_n_131,i_term0_n_132,i_term0_n_133,i_term0_n_134,i_term0_n_135,i_term0_n_136,i_term0_n_137,i_term0_n_138,i_term0_n_139,i_term0_n_140,i_term0_n_141,i_term0_n_142,i_term0_n_143,i_term0_n_144,i_term0_n_145,i_term0_n_146,i_term0_n_147,i_term0_n_148,i_term0_n_149,i_term0_n_150,i_term0_n_151,i_term0_n_152,i_term0_n_153}),
        .RSTA(SR),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(1'b0),
        .RSTP(1'b0),
        .UNDERFLOW(NLW_i_term0_UNDERFLOW_UNCONNECTED));
  DSP48E1 #(
    .ACASCREG(1),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(1),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(0),
    .BREG(0),
    .B_INPUT("CASCADE"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(0),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(1),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    i_term_interim_reg
       (.A({D[31],D[31],D[31],D[31],D[31],D[31],D[31],D[31],D[31],D[31],D[31],D[31],D[31],D[31],D[31],D[31:17]}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(NLW_i_term_interim_reg_ACOUT_UNCONNECTED[29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCIN({i_term0_n_6,i_term0_n_7,i_term0_n_8,i_term0_n_9,i_term0_n_10,i_term0_n_11,i_term0_n_12,i_term0_n_13,i_term0_n_14,i_term0_n_15,i_term0_n_16,i_term0_n_17,i_term0_n_18,i_term0_n_19,i_term0_n_20,i_term0_n_21,i_term0_n_22,i_term0_n_23}),
        .BCOUT(NLW_i_term_interim_reg_BCOUT_UNCONNECTED[17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_i_term_interim_reg_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(NLW_i_term_interim_reg_CARRYOUT_UNCONNECTED[3:0]),
        .CEA1(1'b0),
        .CEA2(initial_math_0_ps_ready_out),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b0),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(1'b0),
        .CEP(E),
        .CLK(sys_clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_i_term_interim_reg_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b1,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(NLW_i_term_interim_reg_OVERFLOW_UNCONNECTED),
        .P({i_term_interim_reg_n_58,i_term_interim_reg_n_59,i_term_interim_reg_n_60,i_term_interim_reg_n_61,i_term_interim_reg_n_62,i_term_interim_reg_n_63,i_term_interim_reg_n_64,i_term_interim_reg_n_65,i_term_interim_reg_n_66,i_term_interim_reg_n_67,i_term_interim_reg_n_68,i_term_interim_reg_n_69,i_term_interim_reg_n_70,i_term_interim_reg_n_71,i_term_interim_reg_n_72,i_term_interim_reg_n_73,i_term_interim_reg_n_74,i_term_interim_reg_n_75,i_term_interim_reg_n_76,i_term_interim_reg_n_77,i_term_interim_reg_n_78,i_term_interim_reg_n_79,i_term_interim_reg_n_80,i_term_interim_reg_n_81,i_term_interim_reg_n_82,i_term_interim_reg_n_83,i_term_interim_reg_n_84,i_term_interim_reg_n_85,i_term_interim_reg_n_86,i_term_interim_reg_n_87,i_term_interim_reg_n_88,i_term_interim_reg_n_89,i_term_interim_reg_n_90,i_term_0[31:17]}),
        .PATTERNBDETECT(NLW_i_term_interim_reg_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_i_term_interim_reg_PATTERNDETECT_UNCONNECTED),
        .PCIN({i_term0_n_106,i_term0_n_107,i_term0_n_108,i_term0_n_109,i_term0_n_110,i_term0_n_111,i_term0_n_112,i_term0_n_113,i_term0_n_114,i_term0_n_115,i_term0_n_116,i_term0_n_117,i_term0_n_118,i_term0_n_119,i_term0_n_120,i_term0_n_121,i_term0_n_122,i_term0_n_123,i_term0_n_124,i_term0_n_125,i_term0_n_126,i_term0_n_127,i_term0_n_128,i_term0_n_129,i_term0_n_130,i_term0_n_131,i_term0_n_132,i_term0_n_133,i_term0_n_134,i_term0_n_135,i_term0_n_136,i_term0_n_137,i_term0_n_138,i_term0_n_139,i_term0_n_140,i_term0_n_141,i_term0_n_142,i_term0_n_143,i_term0_n_144,i_term0_n_145,i_term0_n_146,i_term0_n_147,i_term0_n_148,i_term0_n_149,i_term0_n_150,i_term0_n_151,i_term0_n_152,i_term0_n_153}),
        .PCOUT(NLW_i_term_interim_reg_PCOUT_UNCONNECTED[47:0]),
        .RSTA(SR),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(1'b0),
        .RSTP(1'b0),
        .UNDERFLOW(NLW_i_term_interim_reg_UNDERFLOW_UNCONNECTED));
  FDRE \i_term_interim_reg[0] 
       (.C(sys_clk),
        .CE(E),
        .D(i_term0_n_105),
        .Q(i_term_0[0]),
        .R(1'b0));
  FDRE \i_term_interim_reg[10] 
       (.C(sys_clk),
        .CE(E),
        .D(i_term0_n_95),
        .Q(i_term_0[10]),
        .R(1'b0));
  FDRE \i_term_interim_reg[11] 
       (.C(sys_clk),
        .CE(E),
        .D(i_term0_n_94),
        .Q(i_term_0[11]),
        .R(1'b0));
  FDRE \i_term_interim_reg[12] 
       (.C(sys_clk),
        .CE(E),
        .D(i_term0_n_93),
        .Q(i_term_0[12]),
        .R(1'b0));
  FDRE \i_term_interim_reg[13] 
       (.C(sys_clk),
        .CE(E),
        .D(i_term0_n_92),
        .Q(i_term_0[13]),
        .R(1'b0));
  FDRE \i_term_interim_reg[14] 
       (.C(sys_clk),
        .CE(E),
        .D(i_term0_n_91),
        .Q(i_term_0[14]),
        .R(1'b0));
  FDRE \i_term_interim_reg[15] 
       (.C(sys_clk),
        .CE(E),
        .D(i_term0_n_90),
        .Q(i_term_0[15]),
        .R(1'b0));
  FDRE \i_term_interim_reg[16] 
       (.C(sys_clk),
        .CE(E),
        .D(i_term0_n_89),
        .Q(i_term_0[16]),
        .R(1'b0));
  FDRE \i_term_interim_reg[1] 
       (.C(sys_clk),
        .CE(E),
        .D(i_term0_n_104),
        .Q(i_term_0[1]),
        .R(1'b0));
  FDRE \i_term_interim_reg[2] 
       (.C(sys_clk),
        .CE(E),
        .D(i_term0_n_103),
        .Q(i_term_0[2]),
        .R(1'b0));
  FDRE \i_term_interim_reg[3] 
       (.C(sys_clk),
        .CE(E),
        .D(i_term0_n_102),
        .Q(i_term_0[3]),
        .R(1'b0));
  FDRE \i_term_interim_reg[4] 
       (.C(sys_clk),
        .CE(E),
        .D(i_term0_n_101),
        .Q(i_term_0[4]),
        .R(1'b0));
  FDRE \i_term_interim_reg[5] 
       (.C(sys_clk),
        .CE(E),
        .D(i_term0_n_100),
        .Q(i_term_0[5]),
        .R(1'b0));
  FDRE \i_term_interim_reg[6] 
       (.C(sys_clk),
        .CE(E),
        .D(i_term0_n_99),
        .Q(i_term_0[6]),
        .R(1'b0));
  FDRE \i_term_interim_reg[7] 
       (.C(sys_clk),
        .CE(E),
        .D(i_term0_n_98),
        .Q(i_term_0[7]),
        .R(1'b0));
  FDRE \i_term_interim_reg[8] 
       (.C(sys_clk),
        .CE(E),
        .D(i_term0_n_97),
        .Q(i_term_0[8]),
        .R(1'b0));
  FDRE \i_term_interim_reg[9] 
       (.C(sys_clk),
        .CE(E),
        .D(i_term0_n_96),
        .Q(i_term_0[9]),
        .R(1'b0));
  DSP48E1 #(
    .ACASCREG(1),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(1),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(1),
    .BREG(1),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(0),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(1),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    p_term1
       (.A({I2[24],I2[24],I2[24],I2[24],I2[24],I2}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(NLW_p_term1_ACOUT_UNCONNECTED[29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,kp_in_0}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(NLW_p_term1_BCOUT_UNCONNECTED[17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_p_term1_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(NLW_p_term1_CARRYOUT_UNCONNECTED[3:0]),
        .CEA1(1'b0),
        .CEA2(error),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b1),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(1'b0),
        .CEP(E),
        .CLK(sys_clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_p_term1_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(NLW_p_term1_OVERFLOW_UNCONNECTED),
        .P({NLW_p_term1_P_UNCONNECTED[47:34],p_term1_n_72,p_term1_n_73,p_term1_n_74,p_term1_n_75,p_term1_n_76,p_term1_n_77,p_term1_n_78,p_term1_n_79,p_term1_n_80,p_term_0}),
        .PATTERNBDETECT(NLW_p_term1_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_p_term1_PATTERNDETECT_UNCONNECTED),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT(NLW_p_term1_PCOUT_UNCONNECTED[47:0]),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(1'b0),
        .RSTP(1'b0),
        .UNDERFLOW(NLW_p_term1_UNDERFLOW_UNCONNECTED));
  FDRE #(
    .INIT(1'b0)) 
    \ps_ready_reg[0] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(initial_math_0_ps_ready_out),
        .Q(E),
        .R(1'b0));
  LUT4 #(
    .INIT(16'h8778)) 
    \velocity[3]_i_5 
       (.I0(d_term_0[2]),
        .I1(i_term_0[2]),
        .I2(i_term_0[3]),
        .I3(d_term_0[3]),
        .O(S[2]));
  LUT4 #(
    .INIT(16'h8778)) 
    \velocity[3]_i_6 
       (.I0(d_term_0[1]),
        .I1(i_term_0[1]),
        .I2(i_term_0[2]),
        .I3(d_term_0[2]),
        .O(S[1]));
  LUT4 #(
    .INIT(16'h8778)) 
    \velocity[3]_i_7 
       (.I0(d_term_0[0]),
        .I1(i_term_0[0]),
        .I2(i_term_0[1]),
        .I3(d_term_0[1]),
        .O(S[0]));
  (* HLUTNM = "lutpair23" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \velocity[7]_i_2 
       (.I0(i_term_0[6]),
        .I1(d_term_0[6]),
        .O(DI));
  (* HLUTNM = "lutpair23" *) 
  LUT4 #(
    .INIT(16'h9666)) 
    \velocity[7]_i_7 
       (.I0(i_term_0[6]),
        .I1(d_term_0[6]),
        .I2(d_term_0[5]),
        .I3(i_term_0[5]),
        .O(\i_term_interim_reg[6]_0 [2]));
  LUT4 #(
    .INIT(16'h8778)) 
    \velocity[7]_i_8 
       (.I0(d_term_0[4]),
        .I1(i_term_0[4]),
        .I2(i_term_0[5]),
        .I3(d_term_0[5]),
        .O(\i_term_interim_reg[6]_0 [1]));
  LUT4 #(
    .INIT(16'h8778)) 
    \velocity[7]_i_9 
       (.I0(d_term_0[3]),
        .I1(i_term_0[3]),
        .I2(i_term_0[4]),
        .I3(d_term_0[4]),
        .O(\i_term_interim_reg[6]_0 [0]));
endmodule

(* ORIG_REF_NAME = "velocity_calculation" *) 
module design_1_pid_expand_time_wrap_0_0_velocity_calculation
   (new_velocity_available_0,
    output_velocity_0,
    E,
    sys_clk,
    S,
    DI,
    \velocity_reg[7]_0 ,
    d_term_0,
    i_term_0,
    p_term_0);
  output new_velocity_available_0;
  output [31:0]output_velocity_0;
  input [0:0]E;
  input sys_clk;
  input [2:0]S;
  input [0:0]DI;
  input [2:0]\velocity_reg[7]_0 ;
  input [30:0]d_term_0;
  input [30:0]i_term_0;
  input [24:0]p_term_0;

  wire [0:0]DI;
  wire [0:0]E;
  wire [2:0]S;
  wire [30:0]d_term_0;
  wire [30:0]i_term_0;
  wire new_velocity_available_0;
  wire [31:0]output_velocity_0;
  wire [31:0]p_0_in;
  wire [24:0]p_term_0;
  wire sys_clk;
  wire \velocity[11]_i_2_n_0 ;
  wire \velocity[11]_i_3_n_0 ;
  wire \velocity[11]_i_4_n_0 ;
  wire \velocity[11]_i_5_n_0 ;
  wire \velocity[11]_i_6_n_0 ;
  wire \velocity[11]_i_7_n_0 ;
  wire \velocity[11]_i_8_n_0 ;
  wire \velocity[11]_i_9_n_0 ;
  wire \velocity[15]_i_2_n_0 ;
  wire \velocity[15]_i_3_n_0 ;
  wire \velocity[15]_i_4_n_0 ;
  wire \velocity[15]_i_5_n_0 ;
  wire \velocity[15]_i_6_n_0 ;
  wire \velocity[15]_i_7_n_0 ;
  wire \velocity[15]_i_8_n_0 ;
  wire \velocity[15]_i_9_n_0 ;
  wire \velocity[19]_i_2_n_0 ;
  wire \velocity[19]_i_3_n_0 ;
  wire \velocity[19]_i_4_n_0 ;
  wire \velocity[19]_i_5_n_0 ;
  wire \velocity[19]_i_6_n_0 ;
  wire \velocity[19]_i_7_n_0 ;
  wire \velocity[19]_i_8_n_0 ;
  wire \velocity[19]_i_9_n_0 ;
  wire \velocity[23]_i_2_n_0 ;
  wire \velocity[23]_i_3_n_0 ;
  wire \velocity[23]_i_4_n_0 ;
  wire \velocity[23]_i_5_n_0 ;
  wire \velocity[23]_i_6_n_0 ;
  wire \velocity[23]_i_7_n_0 ;
  wire \velocity[23]_i_8_n_0 ;
  wire \velocity[23]_i_9_n_0 ;
  wire \velocity[27]_i_2_n_0 ;
  wire \velocity[27]_i_3_n_0 ;
  wire \velocity[27]_i_4_n_0 ;
  wire \velocity[27]_i_5_n_0 ;
  wire \velocity[27]_i_6_n_0 ;
  wire \velocity[27]_i_7_n_0 ;
  wire \velocity[27]_i_8_n_0 ;
  wire \velocity[27]_i_9_n_0 ;
  wire \velocity[31]_i_2_n_0 ;
  wire \velocity[31]_i_3_n_0 ;
  wire \velocity[31]_i_4_n_0 ;
  wire \velocity[31]_i_5_n_0 ;
  wire \velocity[31]_i_6_n_0 ;
  wire \velocity[31]_i_7_n_0 ;
  wire \velocity[31]_i_8_n_0 ;
  wire \velocity[3]_i_2_n_0 ;
  wire \velocity[3]_i_3_n_0 ;
  wire \velocity[3]_i_4_n_0 ;
  wire \velocity[3]_i_8_n_0 ;
  wire \velocity[7]_i_3_n_0 ;
  wire \velocity[7]_i_4_n_0 ;
  wire \velocity[7]_i_5_n_0 ;
  wire \velocity[7]_i_6_n_0 ;
  wire \velocity_reg[11]_i_1_n_0 ;
  wire \velocity_reg[11]_i_1_n_1 ;
  wire \velocity_reg[11]_i_1_n_2 ;
  wire \velocity_reg[11]_i_1_n_3 ;
  wire \velocity_reg[15]_i_1_n_0 ;
  wire \velocity_reg[15]_i_1_n_1 ;
  wire \velocity_reg[15]_i_1_n_2 ;
  wire \velocity_reg[15]_i_1_n_3 ;
  wire \velocity_reg[19]_i_1_n_0 ;
  wire \velocity_reg[19]_i_1_n_1 ;
  wire \velocity_reg[19]_i_1_n_2 ;
  wire \velocity_reg[19]_i_1_n_3 ;
  wire \velocity_reg[23]_i_1_n_0 ;
  wire \velocity_reg[23]_i_1_n_1 ;
  wire \velocity_reg[23]_i_1_n_2 ;
  wire \velocity_reg[23]_i_1_n_3 ;
  wire \velocity_reg[27]_i_1_n_0 ;
  wire \velocity_reg[27]_i_1_n_1 ;
  wire \velocity_reg[27]_i_1_n_2 ;
  wire \velocity_reg[27]_i_1_n_3 ;
  wire \velocity_reg[31]_i_1_n_1 ;
  wire \velocity_reg[31]_i_1_n_2 ;
  wire \velocity_reg[31]_i_1_n_3 ;
  wire \velocity_reg[3]_i_1_n_0 ;
  wire \velocity_reg[3]_i_1_n_1 ;
  wire \velocity_reg[3]_i_1_n_2 ;
  wire \velocity_reg[3]_i_1_n_3 ;
  wire [2:0]\velocity_reg[7]_0 ;
  wire \velocity_reg[7]_i_1_n_0 ;
  wire \velocity_reg[7]_i_1_n_1 ;
  wire \velocity_reg[7]_i_1_n_2 ;
  wire \velocity_reg[7]_i_1_n_3 ;
  wire [3:3]\NLW_velocity_reg[31]_i_1_CO_UNCONNECTED ;

  FDRE #(
    .INIT(1'b0)) 
    nv_flag_reg
       (.C(sys_clk),
        .CE(1'b1),
        .D(E),
        .Q(new_velocity_available_0),
        .R(1'b0));
  (* HLUTNM = "lutpair3" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \velocity[11]_i_2 
       (.I0(i_term_0[9]),
        .I1(d_term_0[9]),
        .I2(p_term_0[3]),
        .O(\velocity[11]_i_2_n_0 ));
  (* HLUTNM = "lutpair2" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \velocity[11]_i_3 
       (.I0(i_term_0[8]),
        .I1(d_term_0[8]),
        .I2(p_term_0[2]),
        .O(\velocity[11]_i_3_n_0 ));
  (* HLUTNM = "lutpair1" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \velocity[11]_i_4 
       (.I0(i_term_0[7]),
        .I1(d_term_0[7]),
        .I2(p_term_0[1]),
        .O(\velocity[11]_i_4_n_0 ));
  (* HLUTNM = "lutpair0" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \velocity[11]_i_5 
       (.I0(i_term_0[6]),
        .I1(d_term_0[6]),
        .I2(p_term_0[0]),
        .O(\velocity[11]_i_5_n_0 ));
  (* HLUTNM = "lutpair4" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \velocity[11]_i_6 
       (.I0(i_term_0[10]),
        .I1(d_term_0[10]),
        .I2(p_term_0[4]),
        .I3(\velocity[11]_i_2_n_0 ),
        .O(\velocity[11]_i_6_n_0 ));
  (* HLUTNM = "lutpair3" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \velocity[11]_i_7 
       (.I0(i_term_0[9]),
        .I1(d_term_0[9]),
        .I2(p_term_0[3]),
        .I3(\velocity[11]_i_3_n_0 ),
        .O(\velocity[11]_i_7_n_0 ));
  (* HLUTNM = "lutpair2" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \velocity[11]_i_8 
       (.I0(i_term_0[8]),
        .I1(d_term_0[8]),
        .I2(p_term_0[2]),
        .I3(\velocity[11]_i_4_n_0 ),
        .O(\velocity[11]_i_8_n_0 ));
  (* HLUTNM = "lutpair1" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \velocity[11]_i_9 
       (.I0(i_term_0[7]),
        .I1(d_term_0[7]),
        .I2(p_term_0[1]),
        .I3(\velocity[11]_i_5_n_0 ),
        .O(\velocity[11]_i_9_n_0 ));
  (* HLUTNM = "lutpair7" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \velocity[15]_i_2 
       (.I0(i_term_0[13]),
        .I1(d_term_0[13]),
        .I2(p_term_0[7]),
        .O(\velocity[15]_i_2_n_0 ));
  (* HLUTNM = "lutpair6" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \velocity[15]_i_3 
       (.I0(i_term_0[12]),
        .I1(d_term_0[12]),
        .I2(p_term_0[6]),
        .O(\velocity[15]_i_3_n_0 ));
  (* HLUTNM = "lutpair5" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \velocity[15]_i_4 
       (.I0(i_term_0[11]),
        .I1(d_term_0[11]),
        .I2(p_term_0[5]),
        .O(\velocity[15]_i_4_n_0 ));
  (* HLUTNM = "lutpair4" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \velocity[15]_i_5 
       (.I0(i_term_0[10]),
        .I1(d_term_0[10]),
        .I2(p_term_0[4]),
        .O(\velocity[15]_i_5_n_0 ));
  (* HLUTNM = "lutpair8" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \velocity[15]_i_6 
       (.I0(i_term_0[14]),
        .I1(d_term_0[14]),
        .I2(p_term_0[8]),
        .I3(\velocity[15]_i_2_n_0 ),
        .O(\velocity[15]_i_6_n_0 ));
  (* HLUTNM = "lutpair7" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \velocity[15]_i_7 
       (.I0(i_term_0[13]),
        .I1(d_term_0[13]),
        .I2(p_term_0[7]),
        .I3(\velocity[15]_i_3_n_0 ),
        .O(\velocity[15]_i_7_n_0 ));
  (* HLUTNM = "lutpair6" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \velocity[15]_i_8 
       (.I0(i_term_0[12]),
        .I1(d_term_0[12]),
        .I2(p_term_0[6]),
        .I3(\velocity[15]_i_4_n_0 ),
        .O(\velocity[15]_i_8_n_0 ));
  (* HLUTNM = "lutpair5" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \velocity[15]_i_9 
       (.I0(i_term_0[11]),
        .I1(d_term_0[11]),
        .I2(p_term_0[5]),
        .I3(\velocity[15]_i_5_n_0 ),
        .O(\velocity[15]_i_9_n_0 ));
  (* HLUTNM = "lutpair11" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \velocity[19]_i_2 
       (.I0(i_term_0[17]),
        .I1(d_term_0[17]),
        .I2(p_term_0[11]),
        .O(\velocity[19]_i_2_n_0 ));
  (* HLUTNM = "lutpair10" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \velocity[19]_i_3 
       (.I0(i_term_0[16]),
        .I1(d_term_0[16]),
        .I2(p_term_0[10]),
        .O(\velocity[19]_i_3_n_0 ));
  (* HLUTNM = "lutpair9" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \velocity[19]_i_4 
       (.I0(i_term_0[15]),
        .I1(d_term_0[15]),
        .I2(p_term_0[9]),
        .O(\velocity[19]_i_4_n_0 ));
  (* HLUTNM = "lutpair8" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \velocity[19]_i_5 
       (.I0(i_term_0[14]),
        .I1(d_term_0[14]),
        .I2(p_term_0[8]),
        .O(\velocity[19]_i_5_n_0 ));
  (* HLUTNM = "lutpair12" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \velocity[19]_i_6 
       (.I0(i_term_0[18]),
        .I1(d_term_0[18]),
        .I2(p_term_0[12]),
        .I3(\velocity[19]_i_2_n_0 ),
        .O(\velocity[19]_i_6_n_0 ));
  (* HLUTNM = "lutpair11" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \velocity[19]_i_7 
       (.I0(i_term_0[17]),
        .I1(d_term_0[17]),
        .I2(p_term_0[11]),
        .I3(\velocity[19]_i_3_n_0 ),
        .O(\velocity[19]_i_7_n_0 ));
  (* HLUTNM = "lutpair10" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \velocity[19]_i_8 
       (.I0(i_term_0[16]),
        .I1(d_term_0[16]),
        .I2(p_term_0[10]),
        .I3(\velocity[19]_i_4_n_0 ),
        .O(\velocity[19]_i_8_n_0 ));
  (* HLUTNM = "lutpair9" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \velocity[19]_i_9 
       (.I0(i_term_0[15]),
        .I1(d_term_0[15]),
        .I2(p_term_0[9]),
        .I3(\velocity[19]_i_5_n_0 ),
        .O(\velocity[19]_i_9_n_0 ));
  (* HLUTNM = "lutpair15" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \velocity[23]_i_2 
       (.I0(i_term_0[21]),
        .I1(d_term_0[21]),
        .I2(p_term_0[15]),
        .O(\velocity[23]_i_2_n_0 ));
  (* HLUTNM = "lutpair14" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \velocity[23]_i_3 
       (.I0(i_term_0[20]),
        .I1(d_term_0[20]),
        .I2(p_term_0[14]),
        .O(\velocity[23]_i_3_n_0 ));
  (* HLUTNM = "lutpair13" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \velocity[23]_i_4 
       (.I0(i_term_0[19]),
        .I1(d_term_0[19]),
        .I2(p_term_0[13]),
        .O(\velocity[23]_i_4_n_0 ));
  (* HLUTNM = "lutpair12" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \velocity[23]_i_5 
       (.I0(i_term_0[18]),
        .I1(d_term_0[18]),
        .I2(p_term_0[12]),
        .O(\velocity[23]_i_5_n_0 ));
  (* HLUTNM = "lutpair16" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \velocity[23]_i_6 
       (.I0(i_term_0[22]),
        .I1(d_term_0[22]),
        .I2(p_term_0[16]),
        .I3(\velocity[23]_i_2_n_0 ),
        .O(\velocity[23]_i_6_n_0 ));
  (* HLUTNM = "lutpair15" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \velocity[23]_i_7 
       (.I0(i_term_0[21]),
        .I1(d_term_0[21]),
        .I2(p_term_0[15]),
        .I3(\velocity[23]_i_3_n_0 ),
        .O(\velocity[23]_i_7_n_0 ));
  (* HLUTNM = "lutpair14" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \velocity[23]_i_8 
       (.I0(i_term_0[20]),
        .I1(d_term_0[20]),
        .I2(p_term_0[14]),
        .I3(\velocity[23]_i_4_n_0 ),
        .O(\velocity[23]_i_8_n_0 ));
  (* HLUTNM = "lutpair13" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \velocity[23]_i_9 
       (.I0(i_term_0[19]),
        .I1(d_term_0[19]),
        .I2(p_term_0[13]),
        .I3(\velocity[23]_i_5_n_0 ),
        .O(\velocity[23]_i_9_n_0 ));
  (* HLUTNM = "lutpair19" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \velocity[27]_i_2 
       (.I0(i_term_0[25]),
        .I1(d_term_0[25]),
        .I2(p_term_0[19]),
        .O(\velocity[27]_i_2_n_0 ));
  (* HLUTNM = "lutpair18" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \velocity[27]_i_3 
       (.I0(i_term_0[24]),
        .I1(d_term_0[24]),
        .I2(p_term_0[18]),
        .O(\velocity[27]_i_3_n_0 ));
  (* HLUTNM = "lutpair17" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \velocity[27]_i_4 
       (.I0(i_term_0[23]),
        .I1(d_term_0[23]),
        .I2(p_term_0[17]),
        .O(\velocity[27]_i_4_n_0 ));
  (* HLUTNM = "lutpair16" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \velocity[27]_i_5 
       (.I0(i_term_0[22]),
        .I1(d_term_0[22]),
        .I2(p_term_0[16]),
        .O(\velocity[27]_i_5_n_0 ));
  (* HLUTNM = "lutpair20" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \velocity[27]_i_6 
       (.I0(i_term_0[26]),
        .I1(d_term_0[26]),
        .I2(p_term_0[20]),
        .I3(\velocity[27]_i_2_n_0 ),
        .O(\velocity[27]_i_6_n_0 ));
  (* HLUTNM = "lutpair19" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \velocity[27]_i_7 
       (.I0(i_term_0[25]),
        .I1(d_term_0[25]),
        .I2(p_term_0[19]),
        .I3(\velocity[27]_i_3_n_0 ),
        .O(\velocity[27]_i_7_n_0 ));
  (* HLUTNM = "lutpair18" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \velocity[27]_i_8 
       (.I0(i_term_0[24]),
        .I1(d_term_0[24]),
        .I2(p_term_0[18]),
        .I3(\velocity[27]_i_4_n_0 ),
        .O(\velocity[27]_i_8_n_0 ));
  (* HLUTNM = "lutpair17" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \velocity[27]_i_9 
       (.I0(i_term_0[23]),
        .I1(d_term_0[23]),
        .I2(p_term_0[17]),
        .I3(\velocity[27]_i_5_n_0 ),
        .O(\velocity[27]_i_9_n_0 ));
  (* HLUTNM = "lutpair22" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \velocity[31]_i_2 
       (.I0(i_term_0[28]),
        .I1(d_term_0[28]),
        .I2(p_term_0[22]),
        .O(\velocity[31]_i_2_n_0 ));
  (* HLUTNM = "lutpair21" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \velocity[31]_i_3 
       (.I0(i_term_0[27]),
        .I1(d_term_0[27]),
        .I2(p_term_0[21]),
        .O(\velocity[31]_i_3_n_0 ));
  (* HLUTNM = "lutpair20" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \velocity[31]_i_4 
       (.I0(i_term_0[26]),
        .I1(d_term_0[26]),
        .I2(p_term_0[20]),
        .O(\velocity[31]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \velocity[31]_i_5 
       (.I0(p_term_0[23]),
        .I1(d_term_0[29]),
        .I2(i_term_0[29]),
        .I3(d_term_0[30]),
        .I4(i_term_0[30]),
        .I5(p_term_0[24]),
        .O(\velocity[31]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \velocity[31]_i_6 
       (.I0(\velocity[31]_i_2_n_0 ),
        .I1(d_term_0[29]),
        .I2(i_term_0[29]),
        .I3(p_term_0[23]),
        .O(\velocity[31]_i_6_n_0 ));
  (* HLUTNM = "lutpair22" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \velocity[31]_i_7 
       (.I0(i_term_0[28]),
        .I1(d_term_0[28]),
        .I2(p_term_0[22]),
        .I3(\velocity[31]_i_3_n_0 ),
        .O(\velocity[31]_i_7_n_0 ));
  (* HLUTNM = "lutpair21" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \velocity[31]_i_8 
       (.I0(i_term_0[27]),
        .I1(d_term_0[27]),
        .I2(p_term_0[21]),
        .I3(\velocity[31]_i_4_n_0 ),
        .O(\velocity[31]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \velocity[3]_i_2 
       (.I0(d_term_0[2]),
        .I1(i_term_0[2]),
        .O(\velocity[3]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \velocity[3]_i_3 
       (.I0(d_term_0[1]),
        .I1(i_term_0[1]),
        .O(\velocity[3]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \velocity[3]_i_4 
       (.I0(d_term_0[0]),
        .I1(i_term_0[0]),
        .O(\velocity[3]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \velocity[3]_i_8 
       (.I0(d_term_0[0]),
        .I1(i_term_0[0]),
        .O(\velocity[3]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \velocity[7]_i_3 
       (.I0(d_term_0[5]),
        .I1(i_term_0[5]),
        .O(\velocity[7]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \velocity[7]_i_4 
       (.I0(d_term_0[4]),
        .I1(i_term_0[4]),
        .O(\velocity[7]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \velocity[7]_i_5 
       (.I0(d_term_0[3]),
        .I1(i_term_0[3]),
        .O(\velocity[7]_i_5_n_0 ));
  (* HLUTNM = "lutpair0" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \velocity[7]_i_6 
       (.I0(i_term_0[6]),
        .I1(d_term_0[6]),
        .I2(p_term_0[0]),
        .I3(DI),
        .O(\velocity[7]_i_6_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \velocity_reg[0] 
       (.C(sys_clk),
        .CE(E),
        .D(p_0_in[0]),
        .Q(output_velocity_0[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \velocity_reg[10] 
       (.C(sys_clk),
        .CE(E),
        .D(p_0_in[10]),
        .Q(output_velocity_0[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \velocity_reg[11] 
       (.C(sys_clk),
        .CE(E),
        .D(p_0_in[11]),
        .Q(output_velocity_0[11]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \velocity_reg[11]_i_1 
       (.CI(\velocity_reg[7]_i_1_n_0 ),
        .CO({\velocity_reg[11]_i_1_n_0 ,\velocity_reg[11]_i_1_n_1 ,\velocity_reg[11]_i_1_n_2 ,\velocity_reg[11]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\velocity[11]_i_2_n_0 ,\velocity[11]_i_3_n_0 ,\velocity[11]_i_4_n_0 ,\velocity[11]_i_5_n_0 }),
        .O(p_0_in[11:8]),
        .S({\velocity[11]_i_6_n_0 ,\velocity[11]_i_7_n_0 ,\velocity[11]_i_8_n_0 ,\velocity[11]_i_9_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \velocity_reg[12] 
       (.C(sys_clk),
        .CE(E),
        .D(p_0_in[12]),
        .Q(output_velocity_0[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \velocity_reg[13] 
       (.C(sys_clk),
        .CE(E),
        .D(p_0_in[13]),
        .Q(output_velocity_0[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \velocity_reg[14] 
       (.C(sys_clk),
        .CE(E),
        .D(p_0_in[14]),
        .Q(output_velocity_0[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \velocity_reg[15] 
       (.C(sys_clk),
        .CE(E),
        .D(p_0_in[15]),
        .Q(output_velocity_0[15]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \velocity_reg[15]_i_1 
       (.CI(\velocity_reg[11]_i_1_n_0 ),
        .CO({\velocity_reg[15]_i_1_n_0 ,\velocity_reg[15]_i_1_n_1 ,\velocity_reg[15]_i_1_n_2 ,\velocity_reg[15]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\velocity[15]_i_2_n_0 ,\velocity[15]_i_3_n_0 ,\velocity[15]_i_4_n_0 ,\velocity[15]_i_5_n_0 }),
        .O(p_0_in[15:12]),
        .S({\velocity[15]_i_6_n_0 ,\velocity[15]_i_7_n_0 ,\velocity[15]_i_8_n_0 ,\velocity[15]_i_9_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \velocity_reg[16] 
       (.C(sys_clk),
        .CE(E),
        .D(p_0_in[16]),
        .Q(output_velocity_0[16]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \velocity_reg[17] 
       (.C(sys_clk),
        .CE(E),
        .D(p_0_in[17]),
        .Q(output_velocity_0[17]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \velocity_reg[18] 
       (.C(sys_clk),
        .CE(E),
        .D(p_0_in[18]),
        .Q(output_velocity_0[18]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \velocity_reg[19] 
       (.C(sys_clk),
        .CE(E),
        .D(p_0_in[19]),
        .Q(output_velocity_0[19]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \velocity_reg[19]_i_1 
       (.CI(\velocity_reg[15]_i_1_n_0 ),
        .CO({\velocity_reg[19]_i_1_n_0 ,\velocity_reg[19]_i_1_n_1 ,\velocity_reg[19]_i_1_n_2 ,\velocity_reg[19]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\velocity[19]_i_2_n_0 ,\velocity[19]_i_3_n_0 ,\velocity[19]_i_4_n_0 ,\velocity[19]_i_5_n_0 }),
        .O(p_0_in[19:16]),
        .S({\velocity[19]_i_6_n_0 ,\velocity[19]_i_7_n_0 ,\velocity[19]_i_8_n_0 ,\velocity[19]_i_9_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \velocity_reg[1] 
       (.C(sys_clk),
        .CE(E),
        .D(p_0_in[1]),
        .Q(output_velocity_0[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \velocity_reg[20] 
       (.C(sys_clk),
        .CE(E),
        .D(p_0_in[20]),
        .Q(output_velocity_0[20]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \velocity_reg[21] 
       (.C(sys_clk),
        .CE(E),
        .D(p_0_in[21]),
        .Q(output_velocity_0[21]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \velocity_reg[22] 
       (.C(sys_clk),
        .CE(E),
        .D(p_0_in[22]),
        .Q(output_velocity_0[22]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \velocity_reg[23] 
       (.C(sys_clk),
        .CE(E),
        .D(p_0_in[23]),
        .Q(output_velocity_0[23]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \velocity_reg[23]_i_1 
       (.CI(\velocity_reg[19]_i_1_n_0 ),
        .CO({\velocity_reg[23]_i_1_n_0 ,\velocity_reg[23]_i_1_n_1 ,\velocity_reg[23]_i_1_n_2 ,\velocity_reg[23]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\velocity[23]_i_2_n_0 ,\velocity[23]_i_3_n_0 ,\velocity[23]_i_4_n_0 ,\velocity[23]_i_5_n_0 }),
        .O(p_0_in[23:20]),
        .S({\velocity[23]_i_6_n_0 ,\velocity[23]_i_7_n_0 ,\velocity[23]_i_8_n_0 ,\velocity[23]_i_9_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \velocity_reg[24] 
       (.C(sys_clk),
        .CE(E),
        .D(p_0_in[24]),
        .Q(output_velocity_0[24]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \velocity_reg[25] 
       (.C(sys_clk),
        .CE(E),
        .D(p_0_in[25]),
        .Q(output_velocity_0[25]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \velocity_reg[26] 
       (.C(sys_clk),
        .CE(E),
        .D(p_0_in[26]),
        .Q(output_velocity_0[26]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \velocity_reg[27] 
       (.C(sys_clk),
        .CE(E),
        .D(p_0_in[27]),
        .Q(output_velocity_0[27]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \velocity_reg[27]_i_1 
       (.CI(\velocity_reg[23]_i_1_n_0 ),
        .CO({\velocity_reg[27]_i_1_n_0 ,\velocity_reg[27]_i_1_n_1 ,\velocity_reg[27]_i_1_n_2 ,\velocity_reg[27]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\velocity[27]_i_2_n_0 ,\velocity[27]_i_3_n_0 ,\velocity[27]_i_4_n_0 ,\velocity[27]_i_5_n_0 }),
        .O(p_0_in[27:24]),
        .S({\velocity[27]_i_6_n_0 ,\velocity[27]_i_7_n_0 ,\velocity[27]_i_8_n_0 ,\velocity[27]_i_9_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \velocity_reg[28] 
       (.C(sys_clk),
        .CE(E),
        .D(p_0_in[28]),
        .Q(output_velocity_0[28]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \velocity_reg[29] 
       (.C(sys_clk),
        .CE(E),
        .D(p_0_in[29]),
        .Q(output_velocity_0[29]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \velocity_reg[2] 
       (.C(sys_clk),
        .CE(E),
        .D(p_0_in[2]),
        .Q(output_velocity_0[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \velocity_reg[30] 
       (.C(sys_clk),
        .CE(E),
        .D(p_0_in[30]),
        .Q(output_velocity_0[30]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \velocity_reg[31] 
       (.C(sys_clk),
        .CE(E),
        .D(p_0_in[31]),
        .Q(output_velocity_0[31]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \velocity_reg[31]_i_1 
       (.CI(\velocity_reg[27]_i_1_n_0 ),
        .CO({\NLW_velocity_reg[31]_i_1_CO_UNCONNECTED [3],\velocity_reg[31]_i_1_n_1 ,\velocity_reg[31]_i_1_n_2 ,\velocity_reg[31]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,\velocity[31]_i_2_n_0 ,\velocity[31]_i_3_n_0 ,\velocity[31]_i_4_n_0 }),
        .O(p_0_in[31:28]),
        .S({\velocity[31]_i_5_n_0 ,\velocity[31]_i_6_n_0 ,\velocity[31]_i_7_n_0 ,\velocity[31]_i_8_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \velocity_reg[3] 
       (.C(sys_clk),
        .CE(E),
        .D(p_0_in[3]),
        .Q(output_velocity_0[3]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \velocity_reg[3]_i_1 
       (.CI(1'b0),
        .CO({\velocity_reg[3]_i_1_n_0 ,\velocity_reg[3]_i_1_n_1 ,\velocity_reg[3]_i_1_n_2 ,\velocity_reg[3]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\velocity[3]_i_2_n_0 ,\velocity[3]_i_3_n_0 ,\velocity[3]_i_4_n_0 ,1'b0}),
        .O(p_0_in[3:0]),
        .S({S,\velocity[3]_i_8_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \velocity_reg[4] 
       (.C(sys_clk),
        .CE(E),
        .D(p_0_in[4]),
        .Q(output_velocity_0[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \velocity_reg[5] 
       (.C(sys_clk),
        .CE(E),
        .D(p_0_in[5]),
        .Q(output_velocity_0[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \velocity_reg[6] 
       (.C(sys_clk),
        .CE(E),
        .D(p_0_in[6]),
        .Q(output_velocity_0[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \velocity_reg[7] 
       (.C(sys_clk),
        .CE(E),
        .D(p_0_in[7]),
        .Q(output_velocity_0[7]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \velocity_reg[7]_i_1 
       (.CI(\velocity_reg[3]_i_1_n_0 ),
        .CO({\velocity_reg[7]_i_1_n_0 ,\velocity_reg[7]_i_1_n_1 ,\velocity_reg[7]_i_1_n_2 ,\velocity_reg[7]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({DI,\velocity[7]_i_3_n_0 ,\velocity[7]_i_4_n_0 ,\velocity[7]_i_5_n_0 }),
        .O(p_0_in[7:4]),
        .S({\velocity[7]_i_6_n_0 ,\velocity_reg[7]_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \velocity_reg[8] 
       (.C(sys_clk),
        .CE(E),
        .D(p_0_in[8]),
        .Q(output_velocity_0[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \velocity_reg[9] 
       (.C(sys_clk),
        .CE(E),
        .D(p_0_in[9]),
        .Q(output_velocity_0[9]),
        .R(1'b0));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
