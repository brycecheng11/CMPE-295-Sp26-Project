// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.1 (lin64) Build 3247384 Thu Jun 10 19:36:07 MDT 2021
// Date        : Sun Nov  8 14:29:41 2026
// Host        : kenny-ThinkPad-T480s running 64-bit Linux Mint 22.1
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ design_1_pid_reexpanded_wrapp_0_2_sim_netlist.v
// Design      : design_1_pid_reexpanded_wrapp_0_2
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "design_1_pid_reexpanded_wrapp_0_2,pid_reexpanded_wrapper,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "package_project" *) 
(* X_CORE_INFO = "pid_reexpanded_wrapper,Vivado 2021.1" *) 
(* NotValidForBitStream *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix
   (angle_0,
    angle_out_0,
    kd_in_0,
    ki_in_0,
    kp_in_0,
    new_target_angle_available_0,
    new_velocity_available_0,
    output_velocity_0,
    ps_ready_0,
    sys_clk,
    target_angle_0);
  input [31:0]angle_0;
  output [31:0]angle_out_0;
  input [11:0]kd_in_0;
  input [11:0]ki_in_0;
  input [11:0]kp_in_0;
  input [0:0]new_target_angle_available_0;
  output [0:0]new_velocity_available_0;
  output [31:0]output_velocity_0;
  input ps_ready_0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 sys_clk CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME sys_clk, FREQ_HZ 50000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, INSERT_VIP 0" *) input [0:0]sys_clk;
  input [31:0]target_angle_0;

  wire [31:0]angle_0;
  wire [31:0]angle_out_0;
  wire [11:0]kd_in_0;
  wire [11:0]ki_in_0;
  wire [11:0]kp_in_0;
  wire [0:0]new_target_angle_available_0;
  wire [0:0]new_velocity_available_0;
  wire [31:0]output_velocity_0;
  wire ps_ready_0;
  wire [0:0]sys_clk;
  wire [31:0]target_angle_0;

  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_pid_reexpanded_wrapper inst
       (.angle_0(angle_0),
        .angle_out_0(angle_out_0),
        .kd_in_0(kd_in_0[11:4]),
        .ki_in_0(ki_in_0[11:4]),
        .kp_in_0(kp_in_0[11:4]),
        .new_target_angle_available_0(new_target_angle_available_0),
        .new_velocity_available_0(new_velocity_available_0),
        .output_velocity_0(output_velocity_0),
        .ps_ready_0(ps_ready_0),
        .sys_clk(sys_clk),
        .target_angle_0(target_angle_0));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_initial_math
   (D,
    p_0_in,
    Q,
    E,
    SR,
    angle_out_0,
    \saved_target_angle_reg[30]_0 ,
    \integral_reg[31]_0 ,
    DI,
    S,
    \integral_reg[7]_0 ,
    \integral_reg[7]_1 ,
    \integral_reg[11]_0 ,
    \integral_reg[11]_1 ,
    \integral_reg[15]_0 ,
    \integral_reg[15]_1 ,
    \integral_reg[19]_0 ,
    \integral_reg[19]_1 ,
    \integral_reg[23]_0 ,
    \integral_reg[23]_1 ,
    \integral_reg[27]_0 ,
    \integral_reg[27]_1 ,
    \integral_reg[31]_1 ,
    \integral_reg[31]_2 ,
    sys_clk,
    new_target_angle_available_0,
    angle_0,
    d_term_interim_reg,
    \integral_reg[27]_2 ,
    target_angle_0);
  output [31:0]D;
  output [26:0]p_0_in;
  output [30:0]Q;
  output [0:0]E;
  output [0:0]SR;
  output [31:0]angle_out_0;
  output [31:0]\saved_target_angle_reg[30]_0 ;
  output [31:0]\integral_reg[31]_0 ;
  input [3:0]DI;
  input [3:0]S;
  input [3:0]\integral_reg[7]_0 ;
  input [3:0]\integral_reg[7]_1 ;
  input [3:0]\integral_reg[11]_0 ;
  input [3:0]\integral_reg[11]_1 ;
  input [3:0]\integral_reg[15]_0 ;
  input [3:0]\integral_reg[15]_1 ;
  input [3:0]\integral_reg[19]_0 ;
  input [3:0]\integral_reg[19]_1 ;
  input [3:0]\integral_reg[23]_0 ;
  input [3:0]\integral_reg[23]_1 ;
  input [1:0]\integral_reg[27]_0 ;
  input [1:0]\integral_reg[27]_1 ;
  input [2:0]\integral_reg[31]_1 ;
  input [3:0]\integral_reg[31]_2 ;
  input [0:0]sys_clk;
  input [0:0]new_target_angle_available_0;
  input [31:0]angle_0;
  input [26:0]d_term_interim_reg;
  input \integral_reg[27]_2 ;
  input [31:0]target_angle_0;

  wire [31:0]D;
  wire [3:0]DI;
  wire [0:0]E;
  wire [30:0]Q;
  wire [3:0]S;
  wire [0:0]SR;
  wire [31:0]angle_0;
  wire [31:0]angle_out_0;
  wire clock_count;
  wire clock_count_i_1_n_0;
  wire [26:0]d_term_interim_reg;
  wire derivative1_carry__0_i_1_n_0;
  wire derivative1_carry__0_i_2_n_0;
  wire derivative1_carry__0_i_3_n_0;
  wire derivative1_carry__0_i_4_n_0;
  wire derivative1_carry__0_n_0;
  wire derivative1_carry__0_n_1;
  wire derivative1_carry__0_n_2;
  wire derivative1_carry__0_n_3;
  wire derivative1_carry__1_i_1_n_0;
  wire derivative1_carry__1_i_2_n_0;
  wire derivative1_carry__1_i_3_n_0;
  wire derivative1_carry__1_i_4_n_0;
  wire derivative1_carry__1_n_0;
  wire derivative1_carry__1_n_1;
  wire derivative1_carry__1_n_2;
  wire derivative1_carry__1_n_3;
  wire derivative1_carry__2_i_1_n_0;
  wire derivative1_carry__2_i_2_n_0;
  wire derivative1_carry__2_i_3_n_0;
  wire derivative1_carry__2_i_4_n_0;
  wire derivative1_carry__2_n_0;
  wire derivative1_carry__2_n_1;
  wire derivative1_carry__2_n_2;
  wire derivative1_carry__2_n_3;
  wire derivative1_carry__3_i_1_n_0;
  wire derivative1_carry__3_i_2_n_0;
  wire derivative1_carry__3_i_3_n_0;
  wire derivative1_carry__3_i_4_n_0;
  wire derivative1_carry__3_n_0;
  wire derivative1_carry__3_n_1;
  wire derivative1_carry__3_n_2;
  wire derivative1_carry__3_n_3;
  wire derivative1_carry__4_i_1_n_0;
  wire derivative1_carry__4_i_2_n_0;
  wire derivative1_carry__4_i_3_n_0;
  wire derivative1_carry__4_i_4_n_0;
  wire derivative1_carry__4_n_0;
  wire derivative1_carry__4_n_1;
  wire derivative1_carry__4_n_2;
  wire derivative1_carry__4_n_3;
  wire derivative1_carry__5_i_1_n_0;
  wire derivative1_carry__5_i_2_n_0;
  wire derivative1_carry__5_i_3_n_0;
  wire derivative1_carry__5_n_2;
  wire derivative1_carry__5_n_3;
  wire derivative1_carry_i_1_n_0;
  wire derivative1_carry_i_2_n_0;
  wire derivative1_carry_i_3_n_0;
  wire derivative1_carry_i_4_n_0;
  wire derivative1_carry_n_0;
  wire derivative1_carry_n_1;
  wire derivative1_carry_n_2;
  wire derivative1_carry_n_3;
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
  wire integral0_carry__5_i_1_n_0;
  wire integral0_carry__5_i_2_n_0;
  wire integral0_carry__5_i_3_n_0;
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
  wire integral10;
  wire [3:0]\integral_reg[11]_0 ;
  wire [3:0]\integral_reg[11]_1 ;
  wire [3:0]\integral_reg[15]_0 ;
  wire [3:0]\integral_reg[15]_1 ;
  wire [3:0]\integral_reg[19]_0 ;
  wire [3:0]\integral_reg[19]_1 ;
  wire [3:0]\integral_reg[23]_0 ;
  wire [3:0]\integral_reg[23]_1 ;
  wire [1:0]\integral_reg[27]_0 ;
  wire [1:0]\integral_reg[27]_1 ;
  wire \integral_reg[27]_2 ;
  wire [31:0]\integral_reg[31]_0 ;
  wire [2:0]\integral_reg[31]_1 ;
  wire [3:0]\integral_reg[31]_2 ;
  wire [3:0]\integral_reg[7]_0 ;
  wire [3:0]\integral_reg[7]_1 ;
  wire [0:0]new_target_angle_available_0;
  wire [26:0]p_0_in;
  wire [31:0]saved_target_angle;
  wire saved_target_angle_0;
  wire [31:0]\saved_target_angle_reg[30]_0 ;
  wire [0:0]sys_clk;
  wire [31:0]target_angle_0;
  wire [3:2]NLW_derivative1_carry__5_CO_UNCONNECTED;
  wire [3:3]NLW_derivative1_carry__5_O_UNCONNECTED;
  wire [3:3]NLW_error0_carry__6_CO_UNCONNECTED;
  wire [3:3]NLW_integral0_carry__6_CO_UNCONNECTED;

  LUT2 #(
    .INIT(4'h7)) 
    clock_count_i_1
       (.I0(new_target_angle_available_0),
        .I1(clock_count),
        .O(clock_count_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    clock_count_reg
       (.C(sys_clk),
        .CE(1'b1),
        .D(clock_count_i_1_n_0),
        .Q(clock_count),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 derivative1_carry
       (.CI(1'b0),
        .CO({derivative1_carry_n_0,derivative1_carry_n_1,derivative1_carry_n_2,derivative1_carry_n_3}),
        .CYINIT(1'b1),
        .DI(Q[3:0]),
        .O(p_0_in[3:0]),
        .S({derivative1_carry_i_1_n_0,derivative1_carry_i_2_n_0,derivative1_carry_i_3_n_0,derivative1_carry_i_4_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 derivative1_carry__0
       (.CI(derivative1_carry_n_0),
        .CO({derivative1_carry__0_n_0,derivative1_carry__0_n_1,derivative1_carry__0_n_2,derivative1_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI(Q[7:4]),
        .O(p_0_in[7:4]),
        .S({derivative1_carry__0_i_1_n_0,derivative1_carry__0_i_2_n_0,derivative1_carry__0_i_3_n_0,derivative1_carry__0_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    derivative1_carry__0_i_1
       (.I0(Q[7]),
        .I1(d_term_interim_reg[7]),
        .O(derivative1_carry__0_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    derivative1_carry__0_i_2
       (.I0(Q[6]),
        .I1(d_term_interim_reg[6]),
        .O(derivative1_carry__0_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    derivative1_carry__0_i_3
       (.I0(Q[5]),
        .I1(d_term_interim_reg[5]),
        .O(derivative1_carry__0_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    derivative1_carry__0_i_4
       (.I0(Q[4]),
        .I1(d_term_interim_reg[4]),
        .O(derivative1_carry__0_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 derivative1_carry__1
       (.CI(derivative1_carry__0_n_0),
        .CO({derivative1_carry__1_n_0,derivative1_carry__1_n_1,derivative1_carry__1_n_2,derivative1_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI(Q[11:8]),
        .O(p_0_in[11:8]),
        .S({derivative1_carry__1_i_1_n_0,derivative1_carry__1_i_2_n_0,derivative1_carry__1_i_3_n_0,derivative1_carry__1_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    derivative1_carry__1_i_1
       (.I0(Q[11]),
        .I1(d_term_interim_reg[11]),
        .O(derivative1_carry__1_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    derivative1_carry__1_i_2
       (.I0(Q[10]),
        .I1(d_term_interim_reg[10]),
        .O(derivative1_carry__1_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    derivative1_carry__1_i_3
       (.I0(Q[9]),
        .I1(d_term_interim_reg[9]),
        .O(derivative1_carry__1_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    derivative1_carry__1_i_4
       (.I0(Q[8]),
        .I1(d_term_interim_reg[8]),
        .O(derivative1_carry__1_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 derivative1_carry__2
       (.CI(derivative1_carry__1_n_0),
        .CO({derivative1_carry__2_n_0,derivative1_carry__2_n_1,derivative1_carry__2_n_2,derivative1_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI(Q[15:12]),
        .O(p_0_in[15:12]),
        .S({derivative1_carry__2_i_1_n_0,derivative1_carry__2_i_2_n_0,derivative1_carry__2_i_3_n_0,derivative1_carry__2_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    derivative1_carry__2_i_1
       (.I0(Q[15]),
        .I1(d_term_interim_reg[15]),
        .O(derivative1_carry__2_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    derivative1_carry__2_i_2
       (.I0(Q[14]),
        .I1(d_term_interim_reg[14]),
        .O(derivative1_carry__2_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    derivative1_carry__2_i_3
       (.I0(Q[13]),
        .I1(d_term_interim_reg[13]),
        .O(derivative1_carry__2_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    derivative1_carry__2_i_4
       (.I0(Q[12]),
        .I1(d_term_interim_reg[12]),
        .O(derivative1_carry__2_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 derivative1_carry__3
       (.CI(derivative1_carry__2_n_0),
        .CO({derivative1_carry__3_n_0,derivative1_carry__3_n_1,derivative1_carry__3_n_2,derivative1_carry__3_n_3}),
        .CYINIT(1'b0),
        .DI(Q[19:16]),
        .O(p_0_in[19:16]),
        .S({derivative1_carry__3_i_1_n_0,derivative1_carry__3_i_2_n_0,derivative1_carry__3_i_3_n_0,derivative1_carry__3_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    derivative1_carry__3_i_1
       (.I0(Q[19]),
        .I1(d_term_interim_reg[19]),
        .O(derivative1_carry__3_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    derivative1_carry__3_i_2
       (.I0(Q[18]),
        .I1(d_term_interim_reg[18]),
        .O(derivative1_carry__3_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    derivative1_carry__3_i_3
       (.I0(Q[17]),
        .I1(d_term_interim_reg[17]),
        .O(derivative1_carry__3_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    derivative1_carry__3_i_4
       (.I0(Q[16]),
        .I1(d_term_interim_reg[16]),
        .O(derivative1_carry__3_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 derivative1_carry__4
       (.CI(derivative1_carry__3_n_0),
        .CO({derivative1_carry__4_n_0,derivative1_carry__4_n_1,derivative1_carry__4_n_2,derivative1_carry__4_n_3}),
        .CYINIT(1'b0),
        .DI(Q[23:20]),
        .O(p_0_in[23:20]),
        .S({derivative1_carry__4_i_1_n_0,derivative1_carry__4_i_2_n_0,derivative1_carry__4_i_3_n_0,derivative1_carry__4_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    derivative1_carry__4_i_1
       (.I0(Q[23]),
        .I1(d_term_interim_reg[23]),
        .O(derivative1_carry__4_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    derivative1_carry__4_i_2
       (.I0(Q[22]),
        .I1(d_term_interim_reg[22]),
        .O(derivative1_carry__4_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    derivative1_carry__4_i_3
       (.I0(Q[21]),
        .I1(d_term_interim_reg[21]),
        .O(derivative1_carry__4_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    derivative1_carry__4_i_4
       (.I0(Q[20]),
        .I1(d_term_interim_reg[20]),
        .O(derivative1_carry__4_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 derivative1_carry__5
       (.CI(derivative1_carry__4_n_0),
        .CO({NLW_derivative1_carry__5_CO_UNCONNECTED[3:2],derivative1_carry__5_n_2,derivative1_carry__5_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,Q[25:24]}),
        .O({NLW_derivative1_carry__5_O_UNCONNECTED[3],p_0_in[26:24]}),
        .S({1'b0,derivative1_carry__5_i_1_n_0,derivative1_carry__5_i_2_n_0,derivative1_carry__5_i_3_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    derivative1_carry__5_i_1
       (.I0(Q[26]),
        .I1(d_term_interim_reg[26]),
        .O(derivative1_carry__5_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    derivative1_carry__5_i_2
       (.I0(Q[25]),
        .I1(d_term_interim_reg[25]),
        .O(derivative1_carry__5_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    derivative1_carry__5_i_3
       (.I0(Q[24]),
        .I1(d_term_interim_reg[24]),
        .O(derivative1_carry__5_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    derivative1_carry_i_1
       (.I0(Q[3]),
        .I1(d_term_interim_reg[3]),
        .O(derivative1_carry_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    derivative1_carry_i_2
       (.I0(Q[2]),
        .I1(d_term_interim_reg[2]),
        .O(derivative1_carry_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    derivative1_carry_i_3
       (.I0(Q[1]),
        .I1(d_term_interim_reg[1]),
        .O(derivative1_carry_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    derivative1_carry_i_4
       (.I0(Q[0]),
        .I1(d_term_interim_reg[0]),
        .O(derivative1_carry_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 error0_carry
       (.CI(1'b0),
        .CO({error0_carry_n_0,error0_carry_n_1,error0_carry_n_2,error0_carry_n_3}),
        .CYINIT(1'b1),
        .DI(saved_target_angle[3:0]),
        .O(\saved_target_angle_reg[30]_0 [3:0]),
        .S({error0_carry_i_1_n_0,error0_carry_i_2_n_0,error0_carry_i_3_n_0,error0_carry_i_4_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 error0_carry__0
       (.CI(error0_carry_n_0),
        .CO({error0_carry__0_n_0,error0_carry__0_n_1,error0_carry__0_n_2,error0_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI(saved_target_angle[7:4]),
        .O(\saved_target_angle_reg[30]_0 [7:4]),
        .S({error0_carry__0_i_1_n_0,error0_carry__0_i_2_n_0,error0_carry__0_i_3_n_0,error0_carry__0_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    error0_carry__0_i_1
       (.I0(saved_target_angle[7]),
        .I1(angle_0[7]),
        .O(error0_carry__0_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    error0_carry__0_i_2
       (.I0(saved_target_angle[6]),
        .I1(angle_0[6]),
        .O(error0_carry__0_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    error0_carry__0_i_3
       (.I0(saved_target_angle[5]),
        .I1(angle_0[5]),
        .O(error0_carry__0_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    error0_carry__0_i_4
       (.I0(saved_target_angle[4]),
        .I1(angle_0[4]),
        .O(error0_carry__0_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 error0_carry__1
       (.CI(error0_carry__0_n_0),
        .CO({error0_carry__1_n_0,error0_carry__1_n_1,error0_carry__1_n_2,error0_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI(saved_target_angle[11:8]),
        .O(\saved_target_angle_reg[30]_0 [11:8]),
        .S({error0_carry__1_i_1_n_0,error0_carry__1_i_2_n_0,error0_carry__1_i_3_n_0,error0_carry__1_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    error0_carry__1_i_1
       (.I0(saved_target_angle[11]),
        .I1(angle_0[11]),
        .O(error0_carry__1_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    error0_carry__1_i_2
       (.I0(saved_target_angle[10]),
        .I1(angle_0[10]),
        .O(error0_carry__1_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    error0_carry__1_i_3
       (.I0(saved_target_angle[9]),
        .I1(angle_0[9]),
        .O(error0_carry__1_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    error0_carry__1_i_4
       (.I0(saved_target_angle[8]),
        .I1(angle_0[8]),
        .O(error0_carry__1_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 error0_carry__2
       (.CI(error0_carry__1_n_0),
        .CO({error0_carry__2_n_0,error0_carry__2_n_1,error0_carry__2_n_2,error0_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI(saved_target_angle[15:12]),
        .O(\saved_target_angle_reg[30]_0 [15:12]),
        .S({error0_carry__2_i_1_n_0,error0_carry__2_i_2_n_0,error0_carry__2_i_3_n_0,error0_carry__2_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    error0_carry__2_i_1
       (.I0(saved_target_angle[15]),
        .I1(angle_0[15]),
        .O(error0_carry__2_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    error0_carry__2_i_2
       (.I0(saved_target_angle[14]),
        .I1(angle_0[14]),
        .O(error0_carry__2_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    error0_carry__2_i_3
       (.I0(saved_target_angle[13]),
        .I1(angle_0[13]),
        .O(error0_carry__2_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    error0_carry__2_i_4
       (.I0(saved_target_angle[12]),
        .I1(angle_0[12]),
        .O(error0_carry__2_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 error0_carry__3
       (.CI(error0_carry__2_n_0),
        .CO({error0_carry__3_n_0,error0_carry__3_n_1,error0_carry__3_n_2,error0_carry__3_n_3}),
        .CYINIT(1'b0),
        .DI(saved_target_angle[19:16]),
        .O(\saved_target_angle_reg[30]_0 [19:16]),
        .S({error0_carry__3_i_1_n_0,error0_carry__3_i_2_n_0,error0_carry__3_i_3_n_0,error0_carry__3_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    error0_carry__3_i_1
       (.I0(saved_target_angle[19]),
        .I1(angle_0[19]),
        .O(error0_carry__3_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    error0_carry__3_i_2
       (.I0(saved_target_angle[18]),
        .I1(angle_0[18]),
        .O(error0_carry__3_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    error0_carry__3_i_3
       (.I0(saved_target_angle[17]),
        .I1(angle_0[17]),
        .O(error0_carry__3_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    error0_carry__3_i_4
       (.I0(saved_target_angle[16]),
        .I1(angle_0[16]),
        .O(error0_carry__3_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 error0_carry__4
       (.CI(error0_carry__3_n_0),
        .CO({error0_carry__4_n_0,error0_carry__4_n_1,error0_carry__4_n_2,error0_carry__4_n_3}),
        .CYINIT(1'b0),
        .DI(saved_target_angle[23:20]),
        .O(\saved_target_angle_reg[30]_0 [23:20]),
        .S({error0_carry__4_i_1_n_0,error0_carry__4_i_2_n_0,error0_carry__4_i_3_n_0,error0_carry__4_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    error0_carry__4_i_1
       (.I0(saved_target_angle[23]),
        .I1(angle_0[23]),
        .O(error0_carry__4_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    error0_carry__4_i_2
       (.I0(saved_target_angle[22]),
        .I1(angle_0[22]),
        .O(error0_carry__4_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    error0_carry__4_i_3
       (.I0(saved_target_angle[21]),
        .I1(angle_0[21]),
        .O(error0_carry__4_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    error0_carry__4_i_4
       (.I0(saved_target_angle[20]),
        .I1(angle_0[20]),
        .O(error0_carry__4_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 error0_carry__5
       (.CI(error0_carry__4_n_0),
        .CO({error0_carry__5_n_0,error0_carry__5_n_1,error0_carry__5_n_2,error0_carry__5_n_3}),
        .CYINIT(1'b0),
        .DI(saved_target_angle[27:24]),
        .O(\saved_target_angle_reg[30]_0 [27:24]),
        .S({error0_carry__5_i_1_n_0,error0_carry__5_i_2_n_0,error0_carry__5_i_3_n_0,error0_carry__5_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    error0_carry__5_i_1
       (.I0(saved_target_angle[27]),
        .I1(angle_0[27]),
        .O(error0_carry__5_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    error0_carry__5_i_2
       (.I0(saved_target_angle[26]),
        .I1(angle_0[26]),
        .O(error0_carry__5_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    error0_carry__5_i_3
       (.I0(saved_target_angle[25]),
        .I1(angle_0[25]),
        .O(error0_carry__5_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    error0_carry__5_i_4
       (.I0(saved_target_angle[24]),
        .I1(angle_0[24]),
        .O(error0_carry__5_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 error0_carry__6
       (.CI(error0_carry__5_n_0),
        .CO({NLW_error0_carry__6_CO_UNCONNECTED[3],error0_carry__6_n_1,error0_carry__6_n_2,error0_carry__6_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,saved_target_angle[30:28]}),
        .O(\saved_target_angle_reg[30]_0 [31:28]),
        .S({error0_carry__6_i_1_n_0,error0_carry__6_i_2_n_0,error0_carry__6_i_3_n_0,error0_carry__6_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    error0_carry__6_i_1
       (.I0(saved_target_angle[31]),
        .I1(angle_0[31]),
        .O(error0_carry__6_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    error0_carry__6_i_2
       (.I0(saved_target_angle[30]),
        .I1(angle_0[30]),
        .O(error0_carry__6_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    error0_carry__6_i_3
       (.I0(saved_target_angle[29]),
        .I1(angle_0[29]),
        .O(error0_carry__6_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    error0_carry__6_i_4
       (.I0(saved_target_angle[28]),
        .I1(angle_0[28]),
        .O(error0_carry__6_i_4_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    error0_carry_i_1
       (.I0(saved_target_angle[3]),
        .I1(angle_0[3]),
        .O(error0_carry_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    error0_carry_i_2
       (.I0(saved_target_angle[2]),
        .I1(angle_0[2]),
        .O(error0_carry_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    error0_carry_i_3
       (.I0(saved_target_angle[1]),
        .I1(angle_0[1]),
        .O(error0_carry_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    error0_carry_i_4
       (.I0(saved_target_angle[0]),
        .I1(angle_0[0]),
        .O(error0_carry_i_4_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    \error[31]_i_1 
       (.I0(clock_count),
        .I1(new_target_angle_available_0),
        .O(E));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[0] 
       (.C(sys_clk),
        .CE(E),
        .D(\saved_target_angle_reg[30]_0 [0]),
        .Q(Q[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[10] 
       (.C(sys_clk),
        .CE(E),
        .D(\saved_target_angle_reg[30]_0 [10]),
        .Q(Q[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[11] 
       (.C(sys_clk),
        .CE(E),
        .D(\saved_target_angle_reg[30]_0 [11]),
        .Q(Q[11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[12] 
       (.C(sys_clk),
        .CE(E),
        .D(\saved_target_angle_reg[30]_0 [12]),
        .Q(Q[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[13] 
       (.C(sys_clk),
        .CE(E),
        .D(\saved_target_angle_reg[30]_0 [13]),
        .Q(Q[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[14] 
       (.C(sys_clk),
        .CE(E),
        .D(\saved_target_angle_reg[30]_0 [14]),
        .Q(Q[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[15] 
       (.C(sys_clk),
        .CE(E),
        .D(\saved_target_angle_reg[30]_0 [15]),
        .Q(Q[15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[16] 
       (.C(sys_clk),
        .CE(E),
        .D(\saved_target_angle_reg[30]_0 [16]),
        .Q(Q[16]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[17] 
       (.C(sys_clk),
        .CE(E),
        .D(\saved_target_angle_reg[30]_0 [17]),
        .Q(Q[17]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[18] 
       (.C(sys_clk),
        .CE(E),
        .D(\saved_target_angle_reg[30]_0 [18]),
        .Q(Q[18]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[19] 
       (.C(sys_clk),
        .CE(E),
        .D(\saved_target_angle_reg[30]_0 [19]),
        .Q(Q[19]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[1] 
       (.C(sys_clk),
        .CE(E),
        .D(\saved_target_angle_reg[30]_0 [1]),
        .Q(Q[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[20] 
       (.C(sys_clk),
        .CE(E),
        .D(\saved_target_angle_reg[30]_0 [20]),
        .Q(Q[20]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[21] 
       (.C(sys_clk),
        .CE(E),
        .D(\saved_target_angle_reg[30]_0 [21]),
        .Q(Q[21]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[22] 
       (.C(sys_clk),
        .CE(E),
        .D(\saved_target_angle_reg[30]_0 [22]),
        .Q(Q[22]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[23] 
       (.C(sys_clk),
        .CE(E),
        .D(\saved_target_angle_reg[30]_0 [23]),
        .Q(Q[23]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[24] 
       (.C(sys_clk),
        .CE(E),
        .D(\saved_target_angle_reg[30]_0 [24]),
        .Q(Q[24]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[25] 
       (.C(sys_clk),
        .CE(E),
        .D(\saved_target_angle_reg[30]_0 [25]),
        .Q(Q[25]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[26] 
       (.C(sys_clk),
        .CE(E),
        .D(\saved_target_angle_reg[30]_0 [26]),
        .Q(Q[26]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[27] 
       (.C(sys_clk),
        .CE(E),
        .D(\saved_target_angle_reg[30]_0 [27]),
        .Q(Q[27]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[28] 
       (.C(sys_clk),
        .CE(E),
        .D(\saved_target_angle_reg[30]_0 [28]),
        .Q(Q[28]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[29] 
       (.C(sys_clk),
        .CE(E),
        .D(\saved_target_angle_reg[30]_0 [29]),
        .Q(Q[29]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[2] 
       (.C(sys_clk),
        .CE(E),
        .D(\saved_target_angle_reg[30]_0 [2]),
        .Q(Q[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[30] 
       (.C(sys_clk),
        .CE(E),
        .D(\saved_target_angle_reg[30]_0 [30]),
        .Q(Q[30]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[31] 
       (.C(sys_clk),
        .CE(E),
        .D(\saved_target_angle_reg[30]_0 [31]),
        .Q(integral10),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[3] 
       (.C(sys_clk),
        .CE(E),
        .D(\saved_target_angle_reg[30]_0 [3]),
        .Q(Q[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[4] 
       (.C(sys_clk),
        .CE(E),
        .D(\saved_target_angle_reg[30]_0 [4]),
        .Q(Q[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[5] 
       (.C(sys_clk),
        .CE(E),
        .D(\saved_target_angle_reg[30]_0 [5]),
        .Q(Q[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[6] 
       (.C(sys_clk),
        .CE(E),
        .D(\saved_target_angle_reg[30]_0 [6]),
        .Q(Q[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[7] 
       (.C(sys_clk),
        .CE(E),
        .D(\saved_target_angle_reg[30]_0 [7]),
        .Q(Q[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[8] 
       (.C(sys_clk),
        .CE(E),
        .D(\saved_target_angle_reg[30]_0 [8]),
        .Q(Q[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[9] 
       (.C(sys_clk),
        .CE(E),
        .D(\saved_target_angle_reg[30]_0 [9]),
        .Q(Q[9]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 integral0_carry
       (.CI(1'b0),
        .CO({integral0_carry_n_0,integral0_carry_n_1,integral0_carry_n_2,integral0_carry_n_3}),
        .CYINIT(1'b0),
        .DI(DI),
        .O(D[3:0]),
        .S(S));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 integral0_carry__0
       (.CI(integral0_carry_n_0),
        .CO({integral0_carry__0_n_0,integral0_carry__0_n_1,integral0_carry__0_n_2,integral0_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI(\integral_reg[7]_0 ),
        .O(D[7:4]),
        .S(\integral_reg[7]_1 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 integral0_carry__1
       (.CI(integral0_carry__0_n_0),
        .CO({integral0_carry__1_n_0,integral0_carry__1_n_1,integral0_carry__1_n_2,integral0_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI(\integral_reg[11]_0 ),
        .O(D[11:8]),
        .S(\integral_reg[11]_1 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 integral0_carry__2
       (.CI(integral0_carry__1_n_0),
        .CO({integral0_carry__2_n_0,integral0_carry__2_n_1,integral0_carry__2_n_2,integral0_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI(\integral_reg[15]_0 ),
        .O(D[15:12]),
        .S(\integral_reg[15]_1 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 integral0_carry__3
       (.CI(integral0_carry__2_n_0),
        .CO({integral0_carry__3_n_0,integral0_carry__3_n_1,integral0_carry__3_n_2,integral0_carry__3_n_3}),
        .CYINIT(1'b0),
        .DI(\integral_reg[19]_0 ),
        .O(D[19:16]),
        .S(\integral_reg[19]_1 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 integral0_carry__4
       (.CI(integral0_carry__3_n_0),
        .CO({integral0_carry__4_n_0,integral0_carry__4_n_1,integral0_carry__4_n_2,integral0_carry__4_n_3}),
        .CYINIT(1'b0),
        .DI(\integral_reg[23]_0 ),
        .O(D[23:20]),
        .S(\integral_reg[23]_1 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 integral0_carry__5
       (.CI(integral0_carry__4_n_0),
        .CO({integral0_carry__5_n_0,integral0_carry__5_n_1,integral0_carry__5_n_2,integral0_carry__5_n_3}),
        .CYINIT(1'b0),
        .DI({integral0_carry__5_i_1_n_0,integral10,\integral_reg[27]_0 }),
        .O(D[27:24]),
        .S({integral0_carry__5_i_2_n_0,integral0_carry__5_i_3_n_0,\integral_reg[27]_1 }));
  LUT1 #(
    .INIT(2'h1)) 
    integral0_carry__5_i_1
       (.I0(integral10),
        .O(integral0_carry__5_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    integral0_carry__5_i_2
       (.I0(integral10),
        .I1(\integral_reg[31]_1 [0]),
        .O(integral0_carry__5_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    integral0_carry__5_i_3
       (.I0(integral10),
        .I1(\integral_reg[27]_2 ),
        .O(integral0_carry__5_i_3_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 integral0_carry__6
       (.CI(integral0_carry__5_n_0),
        .CO({NLW_integral0_carry__6_CO_UNCONNECTED[3],integral0_carry__6_n_1,integral0_carry__6_n_2,integral0_carry__6_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,\integral_reg[31]_1 }),
        .O(D[31:28]),
        .S(\integral_reg[31]_2 ));
  LUT2 #(
    .INIT(4'hB)) 
    \integral[31]_i_1 
       (.I0(new_target_angle_available_0),
        .I1(clock_count),
        .O(SR));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[0] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(D[0]),
        .Q(\integral_reg[31]_0 [0]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[10] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(D[10]),
        .Q(\integral_reg[31]_0 [10]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[11] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(D[11]),
        .Q(\integral_reg[31]_0 [11]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[12] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(D[12]),
        .Q(\integral_reg[31]_0 [12]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[13] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(D[13]),
        .Q(\integral_reg[31]_0 [13]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[14] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(D[14]),
        .Q(\integral_reg[31]_0 [14]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[15] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(D[15]),
        .Q(\integral_reg[31]_0 [15]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[16] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(D[16]),
        .Q(\integral_reg[31]_0 [16]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[17] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(D[17]),
        .Q(\integral_reg[31]_0 [17]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[18] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(D[18]),
        .Q(\integral_reg[31]_0 [18]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[19] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(D[19]),
        .Q(\integral_reg[31]_0 [19]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[1] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(D[1]),
        .Q(\integral_reg[31]_0 [1]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[20] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(D[20]),
        .Q(\integral_reg[31]_0 [20]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[21] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(D[21]),
        .Q(\integral_reg[31]_0 [21]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[22] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(D[22]),
        .Q(\integral_reg[31]_0 [22]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[23] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(D[23]),
        .Q(\integral_reg[31]_0 [23]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[24] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(D[24]),
        .Q(\integral_reg[31]_0 [24]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[25] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(D[25]),
        .Q(\integral_reg[31]_0 [25]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[26] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(D[26]),
        .Q(\integral_reg[31]_0 [26]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[27] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(D[27]),
        .Q(\integral_reg[31]_0 [27]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[28] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(D[28]),
        .Q(\integral_reg[31]_0 [28]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[29] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(D[29]),
        .Q(\integral_reg[31]_0 [29]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[2] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(D[2]),
        .Q(\integral_reg[31]_0 [2]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[30] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(D[30]),
        .Q(\integral_reg[31]_0 [30]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[31] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(D[31]),
        .Q(\integral_reg[31]_0 [31]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[3] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(D[3]),
        .Q(\integral_reg[31]_0 [3]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[4] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(D[4]),
        .Q(\integral_reg[31]_0 [4]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[5] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(D[5]),
        .Q(\integral_reg[31]_0 [5]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[6] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(D[6]),
        .Q(\integral_reg[31]_0 [6]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[7] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(D[7]),
        .Q(\integral_reg[31]_0 [7]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[8] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(D[8]),
        .Q(\integral_reg[31]_0 [8]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[9] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(D[9]),
        .Q(\integral_reg[31]_0 [9]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \saved_angle_reg[0] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(angle_0[0]),
        .Q(angle_out_0[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_angle_reg[10] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(angle_0[10]),
        .Q(angle_out_0[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_angle_reg[11] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(angle_0[11]),
        .Q(angle_out_0[11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_angle_reg[12] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(angle_0[12]),
        .Q(angle_out_0[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_angle_reg[13] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(angle_0[13]),
        .Q(angle_out_0[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_angle_reg[14] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(angle_0[14]),
        .Q(angle_out_0[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_angle_reg[15] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(angle_0[15]),
        .Q(angle_out_0[15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_angle_reg[16] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(angle_0[16]),
        .Q(angle_out_0[16]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_angle_reg[17] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(angle_0[17]),
        .Q(angle_out_0[17]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_angle_reg[18] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(angle_0[18]),
        .Q(angle_out_0[18]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_angle_reg[19] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(angle_0[19]),
        .Q(angle_out_0[19]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_angle_reg[1] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(angle_0[1]),
        .Q(angle_out_0[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_angle_reg[20] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(angle_0[20]),
        .Q(angle_out_0[20]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_angle_reg[21] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(angle_0[21]),
        .Q(angle_out_0[21]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_angle_reg[22] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(angle_0[22]),
        .Q(angle_out_0[22]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_angle_reg[23] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(angle_0[23]),
        .Q(angle_out_0[23]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_angle_reg[24] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(angle_0[24]),
        .Q(angle_out_0[24]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_angle_reg[25] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(angle_0[25]),
        .Q(angle_out_0[25]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_angle_reg[26] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(angle_0[26]),
        .Q(angle_out_0[26]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_angle_reg[27] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(angle_0[27]),
        .Q(angle_out_0[27]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_angle_reg[28] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(angle_0[28]),
        .Q(angle_out_0[28]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_angle_reg[29] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(angle_0[29]),
        .Q(angle_out_0[29]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_angle_reg[2] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(angle_0[2]),
        .Q(angle_out_0[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_angle_reg[30] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(angle_0[30]),
        .Q(angle_out_0[30]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_angle_reg[31] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(angle_0[31]),
        .Q(angle_out_0[31]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_angle_reg[3] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(angle_0[3]),
        .Q(angle_out_0[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_angle_reg[4] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(angle_0[4]),
        .Q(angle_out_0[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_angle_reg[5] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(angle_0[5]),
        .Q(angle_out_0[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_angle_reg[6] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(angle_0[6]),
        .Q(angle_out_0[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_angle_reg[7] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(angle_0[7]),
        .Q(angle_out_0[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_angle_reg[8] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(angle_0[8]),
        .Q(angle_out_0[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_angle_reg[9] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(angle_0[9]),
        .Q(angle_out_0[9]),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h8)) 
    \saved_target_angle[31]_i_1 
       (.I0(clock_count),
        .I1(new_target_angle_available_0),
        .O(saved_target_angle_0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_target_angle_reg[0] 
       (.C(sys_clk),
        .CE(saved_target_angle_0),
        .D(target_angle_0[0]),
        .Q(saved_target_angle[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_target_angle_reg[10] 
       (.C(sys_clk),
        .CE(saved_target_angle_0),
        .D(target_angle_0[10]),
        .Q(saved_target_angle[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_target_angle_reg[11] 
       (.C(sys_clk),
        .CE(saved_target_angle_0),
        .D(target_angle_0[11]),
        .Q(saved_target_angle[11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_target_angle_reg[12] 
       (.C(sys_clk),
        .CE(saved_target_angle_0),
        .D(target_angle_0[12]),
        .Q(saved_target_angle[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_target_angle_reg[13] 
       (.C(sys_clk),
        .CE(saved_target_angle_0),
        .D(target_angle_0[13]),
        .Q(saved_target_angle[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_target_angle_reg[14] 
       (.C(sys_clk),
        .CE(saved_target_angle_0),
        .D(target_angle_0[14]),
        .Q(saved_target_angle[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_target_angle_reg[15] 
       (.C(sys_clk),
        .CE(saved_target_angle_0),
        .D(target_angle_0[15]),
        .Q(saved_target_angle[15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_target_angle_reg[16] 
       (.C(sys_clk),
        .CE(saved_target_angle_0),
        .D(target_angle_0[16]),
        .Q(saved_target_angle[16]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_target_angle_reg[17] 
       (.C(sys_clk),
        .CE(saved_target_angle_0),
        .D(target_angle_0[17]),
        .Q(saved_target_angle[17]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_target_angle_reg[18] 
       (.C(sys_clk),
        .CE(saved_target_angle_0),
        .D(target_angle_0[18]),
        .Q(saved_target_angle[18]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_target_angle_reg[19] 
       (.C(sys_clk),
        .CE(saved_target_angle_0),
        .D(target_angle_0[19]),
        .Q(saved_target_angle[19]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_target_angle_reg[1] 
       (.C(sys_clk),
        .CE(saved_target_angle_0),
        .D(target_angle_0[1]),
        .Q(saved_target_angle[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_target_angle_reg[20] 
       (.C(sys_clk),
        .CE(saved_target_angle_0),
        .D(target_angle_0[20]),
        .Q(saved_target_angle[20]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_target_angle_reg[21] 
       (.C(sys_clk),
        .CE(saved_target_angle_0),
        .D(target_angle_0[21]),
        .Q(saved_target_angle[21]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_target_angle_reg[22] 
       (.C(sys_clk),
        .CE(saved_target_angle_0),
        .D(target_angle_0[22]),
        .Q(saved_target_angle[22]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_target_angle_reg[23] 
       (.C(sys_clk),
        .CE(saved_target_angle_0),
        .D(target_angle_0[23]),
        .Q(saved_target_angle[23]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_target_angle_reg[24] 
       (.C(sys_clk),
        .CE(saved_target_angle_0),
        .D(target_angle_0[24]),
        .Q(saved_target_angle[24]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_target_angle_reg[25] 
       (.C(sys_clk),
        .CE(saved_target_angle_0),
        .D(target_angle_0[25]),
        .Q(saved_target_angle[25]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_target_angle_reg[26] 
       (.C(sys_clk),
        .CE(saved_target_angle_0),
        .D(target_angle_0[26]),
        .Q(saved_target_angle[26]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_target_angle_reg[27] 
       (.C(sys_clk),
        .CE(saved_target_angle_0),
        .D(target_angle_0[27]),
        .Q(saved_target_angle[27]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_target_angle_reg[28] 
       (.C(sys_clk),
        .CE(saved_target_angle_0),
        .D(target_angle_0[28]),
        .Q(saved_target_angle[28]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_target_angle_reg[29] 
       (.C(sys_clk),
        .CE(saved_target_angle_0),
        .D(target_angle_0[29]),
        .Q(saved_target_angle[29]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_target_angle_reg[2] 
       (.C(sys_clk),
        .CE(saved_target_angle_0),
        .D(target_angle_0[2]),
        .Q(saved_target_angle[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_target_angle_reg[30] 
       (.C(sys_clk),
        .CE(saved_target_angle_0),
        .D(target_angle_0[30]),
        .Q(saved_target_angle[30]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_target_angle_reg[31] 
       (.C(sys_clk),
        .CE(saved_target_angle_0),
        .D(target_angle_0[31]),
        .Q(saved_target_angle[31]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_target_angle_reg[3] 
       (.C(sys_clk),
        .CE(saved_target_angle_0),
        .D(target_angle_0[3]),
        .Q(saved_target_angle[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_target_angle_reg[4] 
       (.C(sys_clk),
        .CE(saved_target_angle_0),
        .D(target_angle_0[4]),
        .Q(saved_target_angle[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_target_angle_reg[5] 
       (.C(sys_clk),
        .CE(saved_target_angle_0),
        .D(target_angle_0[5]),
        .Q(saved_target_angle[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_target_angle_reg[6] 
       (.C(sys_clk),
        .CE(saved_target_angle_0),
        .D(target_angle_0[6]),
        .Q(saved_target_angle[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_target_angle_reg[7] 
       (.C(sys_clk),
        .CE(saved_target_angle_0),
        .D(target_angle_0[7]),
        .Q(saved_target_angle[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_target_angle_reg[8] 
       (.C(sys_clk),
        .CE(saved_target_angle_0),
        .D(target_angle_0[8]),
        .Q(saved_target_angle[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \saved_target_angle_reg[9] 
       (.C(sys_clk),
        .CE(saved_target_angle_0),
        .D(target_angle_0[9]),
        .Q(saved_target_angle[9]),
        .R(1'b0));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_pid_reexpanded
   (output_velocity_0,
    angle_out_0,
    new_velocity_available_0,
    new_target_angle_available_0,
    angle_0,
    sys_clk,
    target_angle_0,
    ki_in_0,
    kd_in_0,
    kp_in_0,
    ps_ready_0);
  output [31:0]output_velocity_0;
  output [31:0]angle_out_0;
  output [0:0]new_velocity_available_0;
  input [0:0]new_target_angle_available_0;
  input [31:0]angle_0;
  input [0:0]sys_clk;
  input [31:0]target_angle_0;
  input [7:0]ki_in_0;
  input [7:0]kd_in_0;
  input [7:0]kp_in_0;
  input ps_ready_0;

  wire [31:0]angle_0;
  wire [31:0]angle_out_0;
  wire [31:0]error0;
  wire initial_math_0_n_0;
  wire initial_math_0_n_1;
  wire initial_math_0_n_10;
  wire initial_math_0_n_11;
  wire initial_math_0_n_12;
  wire initial_math_0_n_13;
  wire initial_math_0_n_14;
  wire initial_math_0_n_15;
  wire initial_math_0_n_16;
  wire initial_math_0_n_17;
  wire initial_math_0_n_18;
  wire initial_math_0_n_19;
  wire initial_math_0_n_2;
  wire initial_math_0_n_20;
  wire initial_math_0_n_21;
  wire initial_math_0_n_22;
  wire initial_math_0_n_23;
  wire initial_math_0_n_24;
  wire initial_math_0_n_25;
  wire initial_math_0_n_26;
  wire initial_math_0_n_27;
  wire initial_math_0_n_28;
  wire initial_math_0_n_29;
  wire initial_math_0_n_3;
  wire initial_math_0_n_30;
  wire initial_math_0_n_31;
  wire initial_math_0_n_4;
  wire initial_math_0_n_5;
  wire initial_math_0_n_59;
  wire initial_math_0_n_6;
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
  wire initial_math_0_n_7;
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
  wire initial_math_0_n_8;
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
  wire initial_math_0_n_9;
  wire initial_math_0_n_90;
  wire initial_math_0_n_91;
  wire [31:0]\inst/d_term_interim_reg ;
  wire [31:0]\inst/i_term_interim_reg ;
  wire [31:0]\inst/p_term_interim_reg ;
  wire [31:0]integral;
  wire [7:0]kd_in_0;
  wire [7:0]ki_in_0;
  wire [7:0]kp_in_0;
  wire [0:0]new_target_angle_available_0;
  wire [0:0]new_velocity_available_0;
  wire [31:0]output_velocity_0;
  wire [31:5]p_0_in;
  wire prev_value_flip_flop_0_n_0;
  wire prev_value_flip_flop_0_n_1;
  wire prev_value_flip_flop_0_n_10;
  wire prev_value_flip_flop_0_n_11;
  wire prev_value_flip_flop_0_n_12;
  wire prev_value_flip_flop_0_n_13;
  wire prev_value_flip_flop_0_n_14;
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
  wire prev_value_flip_flop_0_n_36;
  wire prev_value_flip_flop_0_n_37;
  wire prev_value_flip_flop_0_n_38;
  wire prev_value_flip_flop_0_n_39;
  wire prev_value_flip_flop_0_n_4;
  wire prev_value_flip_flop_0_n_40;
  wire prev_value_flip_flop_0_n_41;
  wire prev_value_flip_flop_0_n_42;
  wire prev_value_flip_flop_0_n_43;
  wire prev_value_flip_flop_0_n_44;
  wire prev_value_flip_flop_0_n_45;
  wire prev_value_flip_flop_0_n_46;
  wire prev_value_flip_flop_0_n_47;
  wire prev_value_flip_flop_0_n_48;
  wire prev_value_flip_flop_0_n_49;
  wire prev_value_flip_flop_0_n_5;
  wire prev_value_flip_flop_0_n_50;
  wire prev_value_flip_flop_0_n_51;
  wire prev_value_flip_flop_0_n_52;
  wire prev_value_flip_flop_0_n_53;
  wire prev_value_flip_flop_0_n_54;
  wire prev_value_flip_flop_0_n_55;
  wire prev_value_flip_flop_0_n_56;
  wire prev_value_flip_flop_0_n_57;
  wire prev_value_flip_flop_0_n_58;
  wire prev_value_flip_flop_0_n_59;
  wire prev_value_flip_flop_0_n_6;
  wire prev_value_flip_flop_0_n_60;
  wire prev_value_flip_flop_0_n_61;
  wire prev_value_flip_flop_0_n_62;
  wire prev_value_flip_flop_0_n_63;
  wire prev_value_flip_flop_0_n_64;
  wire prev_value_flip_flop_0_n_65;
  wire prev_value_flip_flop_0_n_66;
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
  wire prev_value_flip_flop_0_n_9;
  wire ps_ready_0;
  wire [0:0]sys_clk;
  wire [31:0]target_angle_0;

  (* X_CORE_INFO = "initial_math,Vivado 2021.1" *) 
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_pid_reexpanded_initial_math_0_0 initial_math_0
       (.D({initial_math_0_n_0,initial_math_0_n_1,initial_math_0_n_2,initial_math_0_n_3,initial_math_0_n_4,initial_math_0_n_5,initial_math_0_n_6,initial_math_0_n_7,initial_math_0_n_8,initial_math_0_n_9,initial_math_0_n_10,initial_math_0_n_11,initial_math_0_n_12,initial_math_0_n_13,initial_math_0_n_14,initial_math_0_n_15,initial_math_0_n_16,initial_math_0_n_17,initial_math_0_n_18,initial_math_0_n_19,initial_math_0_n_20,initial_math_0_n_21,initial_math_0_n_22,initial_math_0_n_23,initial_math_0_n_24,initial_math_0_n_25,initial_math_0_n_26,initial_math_0_n_27,initial_math_0_n_28,initial_math_0_n_29,initial_math_0_n_30,initial_math_0_n_31}),
        .DI({prev_value_flip_flop_0_n_11,prev_value_flip_flop_0_n_12,prev_value_flip_flop_0_n_13,prev_value_flip_flop_0_n_14}),
        .E(initial_math_0_n_90),
        .Q({initial_math_0_n_59,initial_math_0_n_60,initial_math_0_n_61,initial_math_0_n_62,initial_math_0_n_63,initial_math_0_n_64,initial_math_0_n_65,initial_math_0_n_66,initial_math_0_n_67,initial_math_0_n_68,initial_math_0_n_69,initial_math_0_n_70,initial_math_0_n_71,initial_math_0_n_72,initial_math_0_n_73,initial_math_0_n_74,initial_math_0_n_75,initial_math_0_n_76,initial_math_0_n_77,initial_math_0_n_78,initial_math_0_n_79,initial_math_0_n_80,initial_math_0_n_81,initial_math_0_n_82,initial_math_0_n_83,initial_math_0_n_84,initial_math_0_n_85,initial_math_0_n_86,initial_math_0_n_87,initial_math_0_n_88,initial_math_0_n_89}),
        .S({prev_value_flip_flop_0_n_7,prev_value_flip_flop_0_n_8,prev_value_flip_flop_0_n_9,prev_value_flip_flop_0_n_10}),
        .SR(initial_math_0_n_91),
        .angle_0(angle_0),
        .angle_out_0(angle_out_0),
        .d_term_interim_reg({prev_value_flip_flop_0_n_60,prev_value_flip_flop_0_n_61,prev_value_flip_flop_0_n_62,prev_value_flip_flop_0_n_63,prev_value_flip_flop_0_n_64,prev_value_flip_flop_0_n_65,prev_value_flip_flop_0_n_66,prev_value_flip_flop_0_n_67,prev_value_flip_flop_0_n_68,prev_value_flip_flop_0_n_69,prev_value_flip_flop_0_n_70,prev_value_flip_flop_0_n_71,prev_value_flip_flop_0_n_72,prev_value_flip_flop_0_n_73,prev_value_flip_flop_0_n_74,prev_value_flip_flop_0_n_75,prev_value_flip_flop_0_n_76,prev_value_flip_flop_0_n_77,prev_value_flip_flop_0_n_78,prev_value_flip_flop_0_n_79,prev_value_flip_flop_0_n_80,prev_value_flip_flop_0_n_81,prev_value_flip_flop_0_n_82,prev_value_flip_flop_0_n_83,prev_value_flip_flop_0_n_84,prev_value_flip_flop_0_n_85,prev_value_flip_flop_0_n_86}),
        .\integral_reg[11] ({prev_value_flip_flop_0_n_27,prev_value_flip_flop_0_n_28,prev_value_flip_flop_0_n_29,prev_value_flip_flop_0_n_30}),
        .\integral_reg[11]_0 ({prev_value_flip_flop_0_n_23,prev_value_flip_flop_0_n_24,prev_value_flip_flop_0_n_25,prev_value_flip_flop_0_n_26}),
        .\integral_reg[15] ({prev_value_flip_flop_0_n_35,prev_value_flip_flop_0_n_36,prev_value_flip_flop_0_n_37,prev_value_flip_flop_0_n_38}),
        .\integral_reg[15]_0 ({prev_value_flip_flop_0_n_31,prev_value_flip_flop_0_n_32,prev_value_flip_flop_0_n_33,prev_value_flip_flop_0_n_34}),
        .\integral_reg[19] ({prev_value_flip_flop_0_n_43,prev_value_flip_flop_0_n_44,prev_value_flip_flop_0_n_45,prev_value_flip_flop_0_n_46}),
        .\integral_reg[19]_0 ({prev_value_flip_flop_0_n_39,prev_value_flip_flop_0_n_40,prev_value_flip_flop_0_n_41,prev_value_flip_flop_0_n_42}),
        .\integral_reg[23] ({prev_value_flip_flop_0_n_51,prev_value_flip_flop_0_n_52,prev_value_flip_flop_0_n_53,prev_value_flip_flop_0_n_54}),
        .\integral_reg[23]_0 ({prev_value_flip_flop_0_n_47,prev_value_flip_flop_0_n_48,prev_value_flip_flop_0_n_49,prev_value_flip_flop_0_n_50}),
        .\integral_reg[27] ({prev_value_flip_flop_0_n_57,prev_value_flip_flop_0_n_58}),
        .\integral_reg[27]_0 ({prev_value_flip_flop_0_n_55,prev_value_flip_flop_0_n_56}),
        .\integral_reg[27]_1 (prev_value_flip_flop_0_n_59),
        .\integral_reg[31] (integral),
        .\integral_reg[31]_0 ({prev_value_flip_flop_0_n_4,prev_value_flip_flop_0_n_5,prev_value_flip_flop_0_n_6}),
        .\integral_reg[31]_1 ({prev_value_flip_flop_0_n_0,prev_value_flip_flop_0_n_1,prev_value_flip_flop_0_n_2,prev_value_flip_flop_0_n_3}),
        .\integral_reg[7] ({prev_value_flip_flop_0_n_19,prev_value_flip_flop_0_n_20,prev_value_flip_flop_0_n_21,prev_value_flip_flop_0_n_22}),
        .\integral_reg[7]_0 ({prev_value_flip_flop_0_n_15,prev_value_flip_flop_0_n_16,prev_value_flip_flop_0_n_17,prev_value_flip_flop_0_n_18}),
        .new_target_angle_available_0(new_target_angle_available_0),
        .p_0_in(p_0_in),
        .\saved_target_angle_reg[30] (error0),
        .sys_clk(sys_clk),
        .target_angle_0(target_angle_0));
  (* X_CORE_INFO = "prev_value_flip_flop,Vivado 2021.1" *) 
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_pid_reexpanded_prev_value_flip_flop_0_0 prev_value_flip_flop_0
       (.DI({prev_value_flip_flop_0_n_11,prev_value_flip_flop_0_n_12,prev_value_flip_flop_0_n_13,prev_value_flip_flop_0_n_14}),
        .Q({initial_math_0_n_59,initial_math_0_n_60,initial_math_0_n_61,initial_math_0_n_62,initial_math_0_n_63,initial_math_0_n_64,initial_math_0_n_65,initial_math_0_n_66,initial_math_0_n_67,initial_math_0_n_68,initial_math_0_n_69,initial_math_0_n_70,initial_math_0_n_71,initial_math_0_n_72,initial_math_0_n_73,initial_math_0_n_74,initial_math_0_n_75,initial_math_0_n_76,initial_math_0_n_77,initial_math_0_n_78,initial_math_0_n_79,initial_math_0_n_80,initial_math_0_n_81,initial_math_0_n_82,initial_math_0_n_83,initial_math_0_n_84,initial_math_0_n_85,initial_math_0_n_86,initial_math_0_n_87,initial_math_0_n_88,initial_math_0_n_89}),
        .S({prev_value_flip_flop_0_n_7,prev_value_flip_flop_0_n_8,prev_value_flip_flop_0_n_9,prev_value_flip_flop_0_n_10}),
        .\error_reg[26] ({prev_value_flip_flop_0_n_60,prev_value_flip_flop_0_n_61,prev_value_flip_flop_0_n_62,prev_value_flip_flop_0_n_63,prev_value_flip_flop_0_n_64,prev_value_flip_flop_0_n_65,prev_value_flip_flop_0_n_66,prev_value_flip_flop_0_n_67,prev_value_flip_flop_0_n_68,prev_value_flip_flop_0_n_69,prev_value_flip_flop_0_n_70,prev_value_flip_flop_0_n_71,prev_value_flip_flop_0_n_72,prev_value_flip_flop_0_n_73,prev_value_flip_flop_0_n_74,prev_value_flip_flop_0_n_75,prev_value_flip_flop_0_n_76,prev_value_flip_flop_0_n_77,prev_value_flip_flop_0_n_78,prev_value_flip_flop_0_n_79,prev_value_flip_flop_0_n_80,prev_value_flip_flop_0_n_81,prev_value_flip_flop_0_n_82,prev_value_flip_flop_0_n_83,prev_value_flip_flop_0_n_84,prev_value_flip_flop_0_n_85,prev_value_flip_flop_0_n_86}),
        .\integral_reg[11] ({prev_value_flip_flop_0_n_23,prev_value_flip_flop_0_n_24,prev_value_flip_flop_0_n_25,prev_value_flip_flop_0_n_26}),
        .\integral_reg[11]_0 ({prev_value_flip_flop_0_n_27,prev_value_flip_flop_0_n_28,prev_value_flip_flop_0_n_29,prev_value_flip_flop_0_n_30}),
        .\integral_reg[15] ({prev_value_flip_flop_0_n_31,prev_value_flip_flop_0_n_32,prev_value_flip_flop_0_n_33,prev_value_flip_flop_0_n_34}),
        .\integral_reg[15]_0 ({prev_value_flip_flop_0_n_35,prev_value_flip_flop_0_n_36,prev_value_flip_flop_0_n_37,prev_value_flip_flop_0_n_38}),
        .\integral_reg[19] ({prev_value_flip_flop_0_n_39,prev_value_flip_flop_0_n_40,prev_value_flip_flop_0_n_41,prev_value_flip_flop_0_n_42}),
        .\integral_reg[19]_0 ({prev_value_flip_flop_0_n_43,prev_value_flip_flop_0_n_44,prev_value_flip_flop_0_n_45,prev_value_flip_flop_0_n_46}),
        .\integral_reg[23] ({prev_value_flip_flop_0_n_47,prev_value_flip_flop_0_n_48,prev_value_flip_flop_0_n_49,prev_value_flip_flop_0_n_50}),
        .\integral_reg[23]_0 ({prev_value_flip_flop_0_n_51,prev_value_flip_flop_0_n_52,prev_value_flip_flop_0_n_53,prev_value_flip_flop_0_n_54}),
        .\integral_reg[25] ({prev_value_flip_flop_0_n_55,prev_value_flip_flop_0_n_56}),
        .\integral_reg[25]_0 ({prev_value_flip_flop_0_n_57,prev_value_flip_flop_0_n_58}),
        .\integral_reg[26] (prev_value_flip_flop_0_n_59),
        .\integral_reg[29] ({prev_value_flip_flop_0_n_4,prev_value_flip_flop_0_n_5,prev_value_flip_flop_0_n_6}),
        .\integral_reg[30] ({prev_value_flip_flop_0_n_0,prev_value_flip_flop_0_n_1,prev_value_flip_flop_0_n_2,prev_value_flip_flop_0_n_3}),
        .\integral_reg[31] (integral),
        .\integral_reg[7] ({prev_value_flip_flop_0_n_15,prev_value_flip_flop_0_n_16,prev_value_flip_flop_0_n_17,prev_value_flip_flop_0_n_18}),
        .\integral_reg[7]_0 ({prev_value_flip_flop_0_n_19,prev_value_flip_flop_0_n_20,prev_value_flip_flop_0_n_21,prev_value_flip_flop_0_n_22}),
        .new_target_angle_available_0(new_target_angle_available_0),
        .sys_clk(sys_clk));
  (* X_CORE_INFO = "term_calculation,Vivado 2021.1" *) 
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_pid_reexpanded_term_calculation_0_0 term_calculation_0
       (.D({initial_math_0_n_0,initial_math_0_n_1,initial_math_0_n_2,initial_math_0_n_3,initial_math_0_n_4,initial_math_0_n_5,initial_math_0_n_6,initial_math_0_n_7,initial_math_0_n_8,initial_math_0_n_9,initial_math_0_n_10,initial_math_0_n_11,initial_math_0_n_12,initial_math_0_n_13,initial_math_0_n_14,initial_math_0_n_15,initial_math_0_n_16,initial_math_0_n_17,initial_math_0_n_18,initial_math_0_n_19,initial_math_0_n_20,initial_math_0_n_21,initial_math_0_n_22,initial_math_0_n_23,initial_math_0_n_24,initial_math_0_n_25,initial_math_0_n_26,initial_math_0_n_27,initial_math_0_n_28,initial_math_0_n_29,initial_math_0_n_30,initial_math_0_n_31}),
        .E(initial_math_0_n_90),
        .SR(initial_math_0_n_91),
        .d_term_interim_reg(\inst/d_term_interim_reg ),
        .i_term_interim_reg(\inst/i_term_interim_reg ),
        .kd_in_0(kd_in_0),
        .ki_in_0(ki_in_0),
        .kp_in_0(kp_in_0),
        .p_0_in(p_0_in),
        .p_term_interim_reg(\inst/p_term_interim_reg ),
        .p_term_interim_reg_0(error0),
        .sys_clk(sys_clk));
  (* X_CORE_INFO = "velocity_calculation,Vivado 2021.1" *) 
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_pid_reexpanded_velocity_calculation_0_0 velocity_calculation_0
       (.Q(output_velocity_0),
        .\interim_reg[31] (\inst/d_term_interim_reg ),
        .\interim_reg[31]_0 (\inst/i_term_interim_reg ),
        .\interim_reg[31]_1 (\inst/p_term_interim_reg ),
        .new_velocity_available_0(new_velocity_available_0),
        .ps_ready_0(ps_ready_0),
        .sys_clk(sys_clk));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_pid_reexpanded_initial_math_0_0
   (D,
    p_0_in,
    Q,
    E,
    SR,
    angle_out_0,
    \saved_target_angle_reg[30] ,
    \integral_reg[31] ,
    DI,
    S,
    \integral_reg[7] ,
    \integral_reg[7]_0 ,
    \integral_reg[11] ,
    \integral_reg[11]_0 ,
    \integral_reg[15] ,
    \integral_reg[15]_0 ,
    \integral_reg[19] ,
    \integral_reg[19]_0 ,
    \integral_reg[23] ,
    \integral_reg[23]_0 ,
    \integral_reg[27] ,
    \integral_reg[27]_0 ,
    \integral_reg[31]_0 ,
    \integral_reg[31]_1 ,
    sys_clk,
    new_target_angle_available_0,
    angle_0,
    d_term_interim_reg,
    \integral_reg[27]_1 ,
    target_angle_0);
  output [31:0]D;
  output [26:0]p_0_in;
  output [30:0]Q;
  output [0:0]E;
  output [0:0]SR;
  output [31:0]angle_out_0;
  output [31:0]\saved_target_angle_reg[30] ;
  output [31:0]\integral_reg[31] ;
  input [3:0]DI;
  input [3:0]S;
  input [3:0]\integral_reg[7] ;
  input [3:0]\integral_reg[7]_0 ;
  input [3:0]\integral_reg[11] ;
  input [3:0]\integral_reg[11]_0 ;
  input [3:0]\integral_reg[15] ;
  input [3:0]\integral_reg[15]_0 ;
  input [3:0]\integral_reg[19] ;
  input [3:0]\integral_reg[19]_0 ;
  input [3:0]\integral_reg[23] ;
  input [3:0]\integral_reg[23]_0 ;
  input [1:0]\integral_reg[27] ;
  input [1:0]\integral_reg[27]_0 ;
  input [2:0]\integral_reg[31]_0 ;
  input [3:0]\integral_reg[31]_1 ;
  input [0:0]sys_clk;
  input [0:0]new_target_angle_available_0;
  input [31:0]angle_0;
  input [26:0]d_term_interim_reg;
  input \integral_reg[27]_1 ;
  input [31:0]target_angle_0;

  wire [31:0]D;
  wire [3:0]DI;
  wire [0:0]E;
  wire [30:0]Q;
  wire [3:0]S;
  wire [0:0]SR;
  wire [31:0]angle_0;
  wire [31:0]angle_out_0;
  wire [26:0]d_term_interim_reg;
  wire [3:0]\integral_reg[11] ;
  wire [3:0]\integral_reg[11]_0 ;
  wire [3:0]\integral_reg[15] ;
  wire [3:0]\integral_reg[15]_0 ;
  wire [3:0]\integral_reg[19] ;
  wire [3:0]\integral_reg[19]_0 ;
  wire [3:0]\integral_reg[23] ;
  wire [3:0]\integral_reg[23]_0 ;
  wire [1:0]\integral_reg[27] ;
  wire [1:0]\integral_reg[27]_0 ;
  wire \integral_reg[27]_1 ;
  wire [31:0]\integral_reg[31] ;
  wire [2:0]\integral_reg[31]_0 ;
  wire [3:0]\integral_reg[31]_1 ;
  wire [3:0]\integral_reg[7] ;
  wire [3:0]\integral_reg[7]_0 ;
  wire [0:0]new_target_angle_available_0;
  wire [26:0]p_0_in;
  wire [31:0]\saved_target_angle_reg[30] ;
  wire [0:0]sys_clk;
  wire [31:0]target_angle_0;

  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_initial_math inst
       (.D(D),
        .DI(DI),
        .E(E),
        .Q(Q),
        .S(S),
        .SR(SR),
        .angle_0(angle_0),
        .angle_out_0(angle_out_0),
        .d_term_interim_reg(d_term_interim_reg),
        .\integral_reg[11]_0 (\integral_reg[11] ),
        .\integral_reg[11]_1 (\integral_reg[11]_0 ),
        .\integral_reg[15]_0 (\integral_reg[15] ),
        .\integral_reg[15]_1 (\integral_reg[15]_0 ),
        .\integral_reg[19]_0 (\integral_reg[19] ),
        .\integral_reg[19]_1 (\integral_reg[19]_0 ),
        .\integral_reg[23]_0 (\integral_reg[23] ),
        .\integral_reg[23]_1 (\integral_reg[23]_0 ),
        .\integral_reg[27]_0 (\integral_reg[27] ),
        .\integral_reg[27]_1 (\integral_reg[27]_0 ),
        .\integral_reg[27]_2 (\integral_reg[27]_1 ),
        .\integral_reg[31]_0 (\integral_reg[31] ),
        .\integral_reg[31]_1 (\integral_reg[31]_0 ),
        .\integral_reg[31]_2 (\integral_reg[31]_1 ),
        .\integral_reg[7]_0 (\integral_reg[7] ),
        .\integral_reg[7]_1 (\integral_reg[7]_0 ),
        .new_target_angle_available_0(new_target_angle_available_0),
        .p_0_in(p_0_in),
        .\saved_target_angle_reg[30]_0 (\saved_target_angle_reg[30] ),
        .sys_clk(sys_clk),
        .target_angle_0(target_angle_0));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_pid_reexpanded_prev_value_flip_flop_0_0
   (\integral_reg[30] ,
    \integral_reg[29] ,
    S,
    DI,
    \integral_reg[7] ,
    \integral_reg[7]_0 ,
    \integral_reg[11] ,
    \integral_reg[11]_0 ,
    \integral_reg[15] ,
    \integral_reg[15]_0 ,
    \integral_reg[19] ,
    \integral_reg[19]_0 ,
    \integral_reg[23] ,
    \integral_reg[23]_0 ,
    \integral_reg[25] ,
    \integral_reg[25]_0 ,
    \integral_reg[26] ,
    \error_reg[26] ,
    Q,
    new_target_angle_available_0,
    \integral_reg[31] ,
    sys_clk);
  output [3:0]\integral_reg[30] ;
  output [2:0]\integral_reg[29] ;
  output [3:0]S;
  output [3:0]DI;
  output [3:0]\integral_reg[7] ;
  output [3:0]\integral_reg[7]_0 ;
  output [3:0]\integral_reg[11] ;
  output [3:0]\integral_reg[11]_0 ;
  output [3:0]\integral_reg[15] ;
  output [3:0]\integral_reg[15]_0 ;
  output [3:0]\integral_reg[19] ;
  output [3:0]\integral_reg[19]_0 ;
  output [3:0]\integral_reg[23] ;
  output [3:0]\integral_reg[23]_0 ;
  output [1:0]\integral_reg[25] ;
  output [1:0]\integral_reg[25]_0 ;
  output \integral_reg[26] ;
  output [26:0]\error_reg[26] ;
  input [30:0]Q;
  input [0:0]new_target_angle_available_0;
  input [31:0]\integral_reg[31] ;
  input [0:0]sys_clk;

  wire [3:0]DI;
  wire [30:0]Q;
  wire [3:0]S;
  wire [26:0]\error_reg[26] ;
  wire [3:0]\integral_reg[11] ;
  wire [3:0]\integral_reg[11]_0 ;
  wire [3:0]\integral_reg[15] ;
  wire [3:0]\integral_reg[15]_0 ;
  wire [3:0]\integral_reg[19] ;
  wire [3:0]\integral_reg[19]_0 ;
  wire [3:0]\integral_reg[23] ;
  wire [3:0]\integral_reg[23]_0 ;
  wire [1:0]\integral_reg[25] ;
  wire [1:0]\integral_reg[25]_0 ;
  wire \integral_reg[26] ;
  wire [2:0]\integral_reg[29] ;
  wire [3:0]\integral_reg[30] ;
  wire [31:0]\integral_reg[31] ;
  wire [3:0]\integral_reg[7] ;
  wire [3:0]\integral_reg[7]_0 ;
  wire [0:0]new_target_angle_available_0;
  wire [0:0]sys_clk;

  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_prev_value_flip_flop inst
       (.DI(DI),
        .Q(Q),
        .S(S),
        .\error_reg[26]_0 (\error_reg[26] ),
        .\integral_reg[11]_0 (\integral_reg[11] ),
        .\integral_reg[11]_1 (\integral_reg[11]_0 ),
        .\integral_reg[15]_0 (\integral_reg[15] ),
        .\integral_reg[15]_1 (\integral_reg[15]_0 ),
        .\integral_reg[19]_0 (\integral_reg[19] ),
        .\integral_reg[19]_1 (\integral_reg[19]_0 ),
        .\integral_reg[23]_0 (\integral_reg[23] ),
        .\integral_reg[23]_1 (\integral_reg[23]_0 ),
        .\integral_reg[25]_0 (\integral_reg[25] ),
        .\integral_reg[25]_1 (\integral_reg[25]_0 ),
        .\integral_reg[26]_0 (\integral_reg[26] ),
        .\integral_reg[29]_0 (\integral_reg[29] ),
        .\integral_reg[30]_0 (\integral_reg[30] ),
        .\integral_reg[31]_0 (\integral_reg[31] ),
        .\integral_reg[7]_0 (\integral_reg[7] ),
        .\integral_reg[7]_1 (\integral_reg[7]_0 ),
        .new_target_angle_available_0(new_target_angle_available_0),
        .sys_clk(sys_clk));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_pid_reexpanded_term_calculation_0_0
   (i_term_interim_reg,
    d_term_interim_reg,
    p_term_interim_reg,
    sys_clk,
    SR,
    ki_in_0,
    D,
    E,
    kd_in_0,
    p_0_in,
    kp_in_0,
    p_term_interim_reg_0);
  output [31:0]i_term_interim_reg;
  output [31:0]d_term_interim_reg;
  output [31:0]p_term_interim_reg;
  input [0:0]sys_clk;
  input [0:0]SR;
  input [7:0]ki_in_0;
  input [31:0]D;
  input [0:0]E;
  input [7:0]kd_in_0;
  input [26:0]p_0_in;
  input [7:0]kp_in_0;
  input [31:0]p_term_interim_reg_0;

  wire [31:0]D;
  wire [0:0]E;
  wire [0:0]SR;
  wire [31:0]d_term_interim_reg;
  wire [31:0]i_term_interim_reg;
  wire [7:0]kd_in_0;
  wire [7:0]ki_in_0;
  wire [7:0]kp_in_0;
  wire [26:0]p_0_in;
  wire [31:0]p_term_interim_reg;
  wire [31:0]p_term_interim_reg_0;
  wire [0:0]sys_clk;

  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_term_calculation inst
       (.D(D),
        .E(E),
        .SR(SR),
        .d_term_interim_reg_0(d_term_interim_reg),
        .i_term_interim_reg_0(i_term_interim_reg),
        .kd_in_0(kd_in_0),
        .ki_in_0(ki_in_0),
        .kp_in_0(kp_in_0),
        .p_0_in(p_0_in),
        .p_term_interim_reg_0(p_term_interim_reg),
        .p_term_interim_reg_1(p_term_interim_reg_0),
        .sys_clk(sys_clk));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_pid_reexpanded_velocity_calculation_0_0
   (new_velocity_available_0,
    Q,
    sys_clk,
    \interim_reg[31] ,
    \interim_reg[31]_0 ,
    \interim_reg[31]_1 ,
    ps_ready_0);
  output [0:0]new_velocity_available_0;
  output [31:0]Q;
  input [0:0]sys_clk;
  input [31:0]\interim_reg[31] ;
  input [31:0]\interim_reg[31]_0 ;
  input [31:0]\interim_reg[31]_1 ;
  input ps_ready_0;

  wire [31:0]Q;
  wire [31:0]\interim_reg[31] ;
  wire [31:0]\interim_reg[31]_0 ;
  wire [31:0]\interim_reg[31]_1 ;
  wire [0:0]new_velocity_available_0;
  wire ps_ready_0;
  wire [0:0]sys_clk;

  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_velocity_calculation inst
       (.Q(Q),
        .\interim_reg[31]_0 (\interim_reg[31] ),
        .\interim_reg[31]_1 (\interim_reg[31]_0 ),
        .\interim_reg[31]_2 (\interim_reg[31]_1 ),
        .new_velocity_available_0(new_velocity_available_0),
        .ps_ready_0(ps_ready_0),
        .sys_clk(sys_clk));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_pid_reexpanded_wrapper
   (output_velocity_0,
    angle_out_0,
    new_velocity_available_0,
    new_target_angle_available_0,
    angle_0,
    sys_clk,
    target_angle_0,
    ki_in_0,
    kd_in_0,
    kp_in_0,
    ps_ready_0);
  output [31:0]output_velocity_0;
  output [31:0]angle_out_0;
  output [0:0]new_velocity_available_0;
  input [0:0]new_target_angle_available_0;
  input [31:0]angle_0;
  input [0:0]sys_clk;
  input [31:0]target_angle_0;
  input [7:0]ki_in_0;
  input [7:0]kd_in_0;
  input [7:0]kp_in_0;
  input ps_ready_0;

  wire [31:0]angle_0;
  wire [31:0]angle_out_0;
  wire [7:0]kd_in_0;
  wire [7:0]ki_in_0;
  wire [7:0]kp_in_0;
  wire [0:0]new_target_angle_available_0;
  wire [0:0]new_velocity_available_0;
  wire [31:0]output_velocity_0;
  wire ps_ready_0;
  wire [0:0]sys_clk;
  wire [31:0]target_angle_0;

  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_pid_reexpanded pid_reexpanded_i
       (.angle_0(angle_0),
        .angle_out_0(angle_out_0),
        .kd_in_0(kd_in_0),
        .ki_in_0(ki_in_0),
        .kp_in_0(kp_in_0),
        .new_target_angle_available_0(new_target_angle_available_0),
        .new_velocity_available_0(new_velocity_available_0),
        .output_velocity_0(output_velocity_0),
        .ps_ready_0(ps_ready_0),
        .sys_clk(sys_clk),
        .target_angle_0(target_angle_0));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_prev_value_flip_flop
   (\integral_reg[30]_0 ,
    \integral_reg[29]_0 ,
    S,
    DI,
    \integral_reg[7]_0 ,
    \integral_reg[7]_1 ,
    \integral_reg[11]_0 ,
    \integral_reg[11]_1 ,
    \integral_reg[15]_0 ,
    \integral_reg[15]_1 ,
    \integral_reg[19]_0 ,
    \integral_reg[19]_1 ,
    \integral_reg[23]_0 ,
    \integral_reg[23]_1 ,
    \integral_reg[25]_0 ,
    \integral_reg[25]_1 ,
    \integral_reg[26]_0 ,
    \error_reg[26]_0 ,
    Q,
    new_target_angle_available_0,
    \integral_reg[31]_0 ,
    sys_clk);
  output [3:0]\integral_reg[30]_0 ;
  output [2:0]\integral_reg[29]_0 ;
  output [3:0]S;
  output [3:0]DI;
  output [3:0]\integral_reg[7]_0 ;
  output [3:0]\integral_reg[7]_1 ;
  output [3:0]\integral_reg[11]_0 ;
  output [3:0]\integral_reg[11]_1 ;
  output [3:0]\integral_reg[15]_0 ;
  output [3:0]\integral_reg[15]_1 ;
  output [3:0]\integral_reg[19]_0 ;
  output [3:0]\integral_reg[19]_1 ;
  output [3:0]\integral_reg[23]_0 ;
  output [3:0]\integral_reg[23]_1 ;
  output [1:0]\integral_reg[25]_0 ;
  output [1:0]\integral_reg[25]_1 ;
  output \integral_reg[26]_0 ;
  output [26:0]\error_reg[26]_0 ;
  input [30:0]Q;
  input [0:0]new_target_angle_available_0;
  input [31:0]\integral_reg[31]_0 ;
  input [0:0]sys_clk;

  wire [3:0]DI;
  wire [30:0]Q;
  wire [3:0]S;
  wire [26:0]\error_reg[26]_0 ;
  wire [0:0]integral;
  wire \integral[0]_i_2_n_0 ;
  wire \integral[0]_i_3_n_0 ;
  wire \integral[0]_i_4_n_0 ;
  wire \integral[0]_i_5_n_0 ;
  wire \integral[0]_i_6_n_0 ;
  wire \integral[0]_i_7_n_0 ;
  wire [3:0]\integral_reg[11]_0 ;
  wire [3:0]\integral_reg[11]_1 ;
  wire [3:0]\integral_reg[15]_0 ;
  wire [3:0]\integral_reg[15]_1 ;
  wire [3:0]\integral_reg[19]_0 ;
  wire [3:0]\integral_reg[19]_1 ;
  wire [3:0]\integral_reg[23]_0 ;
  wire [3:0]\integral_reg[23]_1 ;
  wire [1:0]\integral_reg[25]_0 ;
  wire [1:0]\integral_reg[25]_1 ;
  wire \integral_reg[26]_0 ;
  wire [2:0]\integral_reg[29]_0 ;
  wire [3:0]\integral_reg[30]_0 ;
  wire [31:0]\integral_reg[31]_0 ;
  wire [3:0]\integral_reg[7]_0 ;
  wire [3:0]\integral_reg[7]_1 ;
  wire \integral_reg_n_0_[30] ;
  wire \integral_reg_n_0_[31] ;
  wire [0:0]new_target_angle_available_0;
  wire [0:0]sys_clk;

  FDRE #(
    .INIT(1'b0)) 
    \error_reg[0] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(Q[0]),
        .Q(\error_reg[26]_0 [0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[10] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(Q[10]),
        .Q(\error_reg[26]_0 [10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[11] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(Q[11]),
        .Q(\error_reg[26]_0 [11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[12] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(Q[12]),
        .Q(\error_reg[26]_0 [12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[13] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(Q[13]),
        .Q(\error_reg[26]_0 [13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[14] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(Q[14]),
        .Q(\error_reg[26]_0 [14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[15] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(Q[15]),
        .Q(\error_reg[26]_0 [15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[16] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(Q[16]),
        .Q(\error_reg[26]_0 [16]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[17] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(Q[17]),
        .Q(\error_reg[26]_0 [17]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[18] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(Q[18]),
        .Q(\error_reg[26]_0 [18]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[19] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(Q[19]),
        .Q(\error_reg[26]_0 [19]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[1] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(Q[1]),
        .Q(\error_reg[26]_0 [1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[20] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(Q[20]),
        .Q(\error_reg[26]_0 [20]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[21] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(Q[21]),
        .Q(\error_reg[26]_0 [21]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[22] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(Q[22]),
        .Q(\error_reg[26]_0 [22]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[23] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(Q[23]),
        .Q(\error_reg[26]_0 [23]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[24] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(Q[24]),
        .Q(\error_reg[26]_0 [24]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[25] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(Q[25]),
        .Q(\error_reg[26]_0 [25]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[26] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(Q[26]),
        .Q(\error_reg[26]_0 [26]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[2] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(Q[2]),
        .Q(\error_reg[26]_0 [2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[3] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(Q[3]),
        .Q(\error_reg[26]_0 [3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[4] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(Q[4]),
        .Q(\error_reg[26]_0 [4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[5] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(Q[5]),
        .Q(\error_reg[26]_0 [5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[6] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(Q[6]),
        .Q(\error_reg[26]_0 [6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[7] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(Q[7]),
        .Q(\error_reg[26]_0 [7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[8] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(Q[8]),
        .Q(\error_reg[26]_0 [8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[9] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(Q[9]),
        .Q(\error_reg[26]_0 [9]),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h6)) 
    integral0_carry__0_i_1
       (.I0(\integral_reg[7]_1 [3]),
        .I1(Q[12]),
        .O(\integral_reg[7]_0 [3]));
  LUT2 #(
    .INIT(4'h6)) 
    integral0_carry__0_i_2
       (.I0(\integral_reg[7]_1 [2]),
        .I1(Q[11]),
        .O(\integral_reg[7]_0 [2]));
  LUT2 #(
    .INIT(4'h6)) 
    integral0_carry__0_i_3
       (.I0(\integral_reg[7]_1 [1]),
        .I1(Q[10]),
        .O(\integral_reg[7]_0 [1]));
  LUT2 #(
    .INIT(4'h6)) 
    integral0_carry__0_i_4
       (.I0(\integral_reg[7]_1 [0]),
        .I1(Q[9]),
        .O(\integral_reg[7]_0 [0]));
  LUT2 #(
    .INIT(4'h6)) 
    integral0_carry__1_i_1
       (.I0(\integral_reg[11]_1 [3]),
        .I1(Q[16]),
        .O(\integral_reg[11]_0 [3]));
  LUT2 #(
    .INIT(4'h6)) 
    integral0_carry__1_i_2
       (.I0(\integral_reg[11]_1 [2]),
        .I1(Q[15]),
        .O(\integral_reg[11]_0 [2]));
  LUT2 #(
    .INIT(4'h6)) 
    integral0_carry__1_i_3
       (.I0(\integral_reg[11]_1 [1]),
        .I1(Q[14]),
        .O(\integral_reg[11]_0 [1]));
  LUT2 #(
    .INIT(4'h6)) 
    integral0_carry__1_i_4
       (.I0(\integral_reg[11]_1 [0]),
        .I1(Q[13]),
        .O(\integral_reg[11]_0 [0]));
  LUT2 #(
    .INIT(4'h6)) 
    integral0_carry__2_i_1
       (.I0(\integral_reg[15]_1 [3]),
        .I1(Q[20]),
        .O(\integral_reg[15]_0 [3]));
  LUT2 #(
    .INIT(4'h6)) 
    integral0_carry__2_i_2
       (.I0(\integral_reg[15]_1 [2]),
        .I1(Q[19]),
        .O(\integral_reg[15]_0 [2]));
  LUT2 #(
    .INIT(4'h6)) 
    integral0_carry__2_i_3
       (.I0(\integral_reg[15]_1 [1]),
        .I1(Q[18]),
        .O(\integral_reg[15]_0 [1]));
  LUT2 #(
    .INIT(4'h6)) 
    integral0_carry__2_i_4
       (.I0(\integral_reg[15]_1 [0]),
        .I1(Q[17]),
        .O(\integral_reg[15]_0 [0]));
  LUT2 #(
    .INIT(4'h6)) 
    integral0_carry__3_i_1
       (.I0(\integral_reg[19]_1 [3]),
        .I1(Q[24]),
        .O(\integral_reg[19]_0 [3]));
  LUT2 #(
    .INIT(4'h6)) 
    integral0_carry__3_i_2
       (.I0(\integral_reg[19]_1 [2]),
        .I1(Q[23]),
        .O(\integral_reg[19]_0 [2]));
  LUT2 #(
    .INIT(4'h6)) 
    integral0_carry__3_i_3
       (.I0(\integral_reg[19]_1 [1]),
        .I1(Q[22]),
        .O(\integral_reg[19]_0 [1]));
  LUT2 #(
    .INIT(4'h6)) 
    integral0_carry__3_i_4
       (.I0(\integral_reg[19]_1 [0]),
        .I1(Q[21]),
        .O(\integral_reg[19]_0 [0]));
  LUT2 #(
    .INIT(4'h6)) 
    integral0_carry__4_i_1
       (.I0(\integral_reg[23]_1 [3]),
        .I1(Q[28]),
        .O(\integral_reg[23]_0 [3]));
  LUT2 #(
    .INIT(4'h6)) 
    integral0_carry__4_i_2
       (.I0(\integral_reg[23]_1 [2]),
        .I1(Q[27]),
        .O(\integral_reg[23]_0 [2]));
  LUT2 #(
    .INIT(4'h6)) 
    integral0_carry__4_i_3
       (.I0(\integral_reg[23]_1 [1]),
        .I1(Q[26]),
        .O(\integral_reg[23]_0 [1]));
  LUT2 #(
    .INIT(4'h6)) 
    integral0_carry__4_i_4
       (.I0(\integral_reg[23]_1 [0]),
        .I1(Q[25]),
        .O(\integral_reg[23]_0 [0]));
  LUT2 #(
    .INIT(4'h6)) 
    integral0_carry__5_i_4
       (.I0(\integral_reg[25]_1 [1]),
        .I1(Q[30]),
        .O(\integral_reg[25]_0 [1]));
  LUT2 #(
    .INIT(4'h6)) 
    integral0_carry__5_i_5
       (.I0(\integral_reg[25]_1 [0]),
        .I1(Q[29]),
        .O(\integral_reg[25]_0 [0]));
  LUT2 #(
    .INIT(4'h9)) 
    integral0_carry__6_i_1
       (.I0(\integral_reg_n_0_[30] ),
        .I1(\integral_reg_n_0_[31] ),
        .O(\integral_reg[30]_0 [3]));
  LUT2 #(
    .INIT(4'h9)) 
    integral0_carry__6_i_2
       (.I0(\integral_reg[29]_0 [2]),
        .I1(\integral_reg_n_0_[30] ),
        .O(\integral_reg[30]_0 [2]));
  LUT2 #(
    .INIT(4'h9)) 
    integral0_carry__6_i_3
       (.I0(\integral_reg[29]_0 [1]),
        .I1(\integral_reg[29]_0 [2]),
        .O(\integral_reg[30]_0 [1]));
  LUT2 #(
    .INIT(4'h9)) 
    integral0_carry__6_i_4
       (.I0(\integral_reg[29]_0 [0]),
        .I1(\integral_reg[29]_0 [1]),
        .O(\integral_reg[30]_0 [0]));
  LUT2 #(
    .INIT(4'h6)) 
    integral0_carry_i_1
       (.I0(DI[3]),
        .I1(Q[8]),
        .O(S[3]));
  LUT2 #(
    .INIT(4'h6)) 
    integral0_carry_i_2
       (.I0(DI[2]),
        .I1(Q[7]),
        .O(S[2]));
  LUT2 #(
    .INIT(4'h6)) 
    integral0_carry_i_3
       (.I0(DI[1]),
        .I1(Q[6]),
        .O(S[1]));
  LUT2 #(
    .INIT(4'h6)) 
    integral0_carry_i_4
       (.I0(DI[0]),
        .I1(Q[5]),
        .O(S[0]));
  LUT2 #(
    .INIT(4'hE)) 
    \integral[0]_i_1 
       (.I0(\integral[0]_i_2_n_0 ),
        .I1(\integral_reg[31]_0 [0]),
        .O(integral));
  LUT6 #(
    .INIT(64'h0000800000000000)) 
    \integral[0]_i_2 
       (.I0(\integral[0]_i_3_n_0 ),
        .I1(\integral[0]_i_4_n_0 ),
        .I2(\integral[0]_i_5_n_0 ),
        .I3(\integral[0]_i_6_n_0 ),
        .I4(\integral_reg[31]_0 [1]),
        .I5(\integral[0]_i_7_n_0 ),
        .O(\integral[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    \integral[0]_i_3 
       (.I0(\integral_reg[31]_0 [28]),
        .I1(\integral_reg[31]_0 [29]),
        .I2(\integral_reg[31]_0 [26]),
        .I3(\integral_reg[31]_0 [27]),
        .I4(\integral_reg[31]_0 [31]),
        .I5(\integral_reg[31]_0 [30]),
        .O(\integral[0]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    \integral[0]_i_4 
       (.I0(\integral_reg[31]_0 [10]),
        .I1(\integral_reg[31]_0 [11]),
        .I2(\integral_reg[31]_0 [8]),
        .I3(\integral_reg[31]_0 [9]),
        .I4(\integral_reg[31]_0 [13]),
        .I5(\integral_reg[31]_0 [12]),
        .O(\integral[0]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    \integral[0]_i_5 
       (.I0(\integral_reg[31]_0 [4]),
        .I1(\integral_reg[31]_0 [5]),
        .I2(\integral_reg[31]_0 [2]),
        .I3(\integral_reg[31]_0 [3]),
        .I4(\integral_reg[31]_0 [7]),
        .I5(\integral_reg[31]_0 [6]),
        .O(\integral[0]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    \integral[0]_i_6 
       (.I0(\integral_reg[31]_0 [22]),
        .I1(\integral_reg[31]_0 [23]),
        .I2(\integral_reg[31]_0 [20]),
        .I3(\integral_reg[31]_0 [21]),
        .I4(\integral_reg[31]_0 [25]),
        .I5(\integral_reg[31]_0 [24]),
        .O(\integral[0]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    \integral[0]_i_7 
       (.I0(\integral_reg[31]_0 [16]),
        .I1(\integral_reg[31]_0 [17]),
        .I2(\integral_reg[31]_0 [14]),
        .I3(\integral_reg[31]_0 [15]),
        .I4(\integral_reg[31]_0 [19]),
        .I5(\integral_reg[31]_0 [18]),
        .O(\integral[0]_i_7_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[0] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(integral),
        .Q(DI[0]),
        .R(new_target_angle_available_0));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[10] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\integral_reg[31]_0 [10]),
        .Q(\integral_reg[11]_1 [2]),
        .R(new_target_angle_available_0));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[11] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\integral_reg[31]_0 [11]),
        .Q(\integral_reg[11]_1 [3]),
        .R(new_target_angle_available_0));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[12] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\integral_reg[31]_0 [12]),
        .Q(\integral_reg[15]_1 [0]),
        .R(new_target_angle_available_0));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[13] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\integral_reg[31]_0 [13]),
        .Q(\integral_reg[15]_1 [1]),
        .R(new_target_angle_available_0));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[14] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\integral_reg[31]_0 [14]),
        .Q(\integral_reg[15]_1 [2]),
        .R(new_target_angle_available_0));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[15] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\integral_reg[31]_0 [15]),
        .Q(\integral_reg[15]_1 [3]),
        .R(new_target_angle_available_0));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[16] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\integral_reg[31]_0 [16]),
        .Q(\integral_reg[19]_1 [0]),
        .R(new_target_angle_available_0));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[17] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\integral_reg[31]_0 [17]),
        .Q(\integral_reg[19]_1 [1]),
        .R(new_target_angle_available_0));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[18] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\integral_reg[31]_0 [18]),
        .Q(\integral_reg[19]_1 [2]),
        .R(new_target_angle_available_0));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[19] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\integral_reg[31]_0 [19]),
        .Q(\integral_reg[19]_1 [3]),
        .R(new_target_angle_available_0));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[1] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\integral_reg[31]_0 [1]),
        .Q(DI[1]),
        .R(new_target_angle_available_0));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[20] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\integral_reg[31]_0 [20]),
        .Q(\integral_reg[23]_1 [0]),
        .R(new_target_angle_available_0));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[21] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\integral_reg[31]_0 [21]),
        .Q(\integral_reg[23]_1 [1]),
        .R(new_target_angle_available_0));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[22] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\integral_reg[31]_0 [22]),
        .Q(\integral_reg[23]_1 [2]),
        .R(new_target_angle_available_0));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[23] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\integral_reg[31]_0 [23]),
        .Q(\integral_reg[23]_1 [3]),
        .R(new_target_angle_available_0));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[24] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\integral_reg[31]_0 [24]),
        .Q(\integral_reg[25]_1 [0]),
        .R(new_target_angle_available_0));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[25] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\integral_reg[31]_0 [25]),
        .Q(\integral_reg[25]_1 [1]),
        .R(new_target_angle_available_0));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[26] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\integral_reg[31]_0 [26]),
        .Q(\integral_reg[26]_0 ),
        .R(new_target_angle_available_0));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[27] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\integral_reg[31]_0 [27]),
        .Q(\integral_reg[29]_0 [0]),
        .R(new_target_angle_available_0));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[28] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\integral_reg[31]_0 [28]),
        .Q(\integral_reg[29]_0 [1]),
        .R(new_target_angle_available_0));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[29] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\integral_reg[31]_0 [29]),
        .Q(\integral_reg[29]_0 [2]),
        .R(new_target_angle_available_0));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[2] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\integral_reg[31]_0 [2]),
        .Q(DI[2]),
        .R(new_target_angle_available_0));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[30] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\integral_reg[31]_0 [30]),
        .Q(\integral_reg_n_0_[30] ),
        .R(new_target_angle_available_0));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[31] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\integral_reg[31]_0 [31]),
        .Q(\integral_reg_n_0_[31] ),
        .R(new_target_angle_available_0));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[3] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\integral_reg[31]_0 [3]),
        .Q(DI[3]),
        .R(new_target_angle_available_0));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[4] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\integral_reg[31]_0 [4]),
        .Q(\integral_reg[7]_1 [0]),
        .R(new_target_angle_available_0));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[5] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\integral_reg[31]_0 [5]),
        .Q(\integral_reg[7]_1 [1]),
        .R(new_target_angle_available_0));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[6] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\integral_reg[31]_0 [6]),
        .Q(\integral_reg[7]_1 [2]),
        .R(new_target_angle_available_0));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[7] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\integral_reg[31]_0 [7]),
        .Q(\integral_reg[7]_1 [3]),
        .R(new_target_angle_available_0));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[8] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\integral_reg[31]_0 [8]),
        .Q(\integral_reg[11]_1 [0]),
        .R(new_target_angle_available_0));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[9] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\integral_reg[31]_0 [9]),
        .Q(\integral_reg[11]_1 [1]),
        .R(new_target_angle_available_0));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_term_calculation
   (i_term_interim_reg_0,
    d_term_interim_reg_0,
    p_term_interim_reg_0,
    sys_clk,
    SR,
    ki_in_0,
    D,
    E,
    kd_in_0,
    p_0_in,
    kp_in_0,
    p_term_interim_reg_1);
  output [31:0]i_term_interim_reg_0;
  output [31:0]d_term_interim_reg_0;
  output [31:0]p_term_interim_reg_0;
  input [0:0]sys_clk;
  input [0:0]SR;
  input [7:0]ki_in_0;
  input [31:0]D;
  input [0:0]E;
  input [7:0]kd_in_0;
  input [26:0]p_0_in;
  input [7:0]kp_in_0;
  input [31:0]p_term_interim_reg_1;

  wire [31:0]D;
  wire [0:0]E;
  wire [0:0]SR;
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
  wire [31:0]d_term_interim_reg_0;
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
  wire [31:0]i_term_interim_reg_0;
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
  wire [7:0]kd_in_0;
  wire [7:0]ki_in_0;
  wire [7:0]kp_in_0;
  wire [26:0]p_0_in;
  wire p_term0_n_10;
  wire p_term0_n_100;
  wire p_term0_n_101;
  wire p_term0_n_102;
  wire p_term0_n_103;
  wire p_term0_n_104;
  wire p_term0_n_105;
  wire p_term0_n_106;
  wire p_term0_n_107;
  wire p_term0_n_108;
  wire p_term0_n_109;
  wire p_term0_n_11;
  wire p_term0_n_110;
  wire p_term0_n_111;
  wire p_term0_n_112;
  wire p_term0_n_113;
  wire p_term0_n_114;
  wire p_term0_n_115;
  wire p_term0_n_116;
  wire p_term0_n_117;
  wire p_term0_n_118;
  wire p_term0_n_119;
  wire p_term0_n_12;
  wire p_term0_n_120;
  wire p_term0_n_121;
  wire p_term0_n_122;
  wire p_term0_n_123;
  wire p_term0_n_124;
  wire p_term0_n_125;
  wire p_term0_n_126;
  wire p_term0_n_127;
  wire p_term0_n_128;
  wire p_term0_n_129;
  wire p_term0_n_13;
  wire p_term0_n_130;
  wire p_term0_n_131;
  wire p_term0_n_132;
  wire p_term0_n_133;
  wire p_term0_n_134;
  wire p_term0_n_135;
  wire p_term0_n_136;
  wire p_term0_n_137;
  wire p_term0_n_138;
  wire p_term0_n_139;
  wire p_term0_n_14;
  wire p_term0_n_140;
  wire p_term0_n_141;
  wire p_term0_n_142;
  wire p_term0_n_143;
  wire p_term0_n_144;
  wire p_term0_n_145;
  wire p_term0_n_146;
  wire p_term0_n_147;
  wire p_term0_n_148;
  wire p_term0_n_149;
  wire p_term0_n_15;
  wire p_term0_n_150;
  wire p_term0_n_151;
  wire p_term0_n_152;
  wire p_term0_n_153;
  wire p_term0_n_16;
  wire p_term0_n_17;
  wire p_term0_n_18;
  wire p_term0_n_19;
  wire p_term0_n_20;
  wire p_term0_n_21;
  wire p_term0_n_22;
  wire p_term0_n_23;
  wire p_term0_n_58;
  wire p_term0_n_59;
  wire p_term0_n_6;
  wire p_term0_n_60;
  wire p_term0_n_61;
  wire p_term0_n_62;
  wire p_term0_n_63;
  wire p_term0_n_64;
  wire p_term0_n_65;
  wire p_term0_n_66;
  wire p_term0_n_67;
  wire p_term0_n_68;
  wire p_term0_n_69;
  wire p_term0_n_7;
  wire p_term0_n_70;
  wire p_term0_n_71;
  wire p_term0_n_72;
  wire p_term0_n_73;
  wire p_term0_n_74;
  wire p_term0_n_75;
  wire p_term0_n_76;
  wire p_term0_n_77;
  wire p_term0_n_78;
  wire p_term0_n_79;
  wire p_term0_n_8;
  wire p_term0_n_80;
  wire p_term0_n_81;
  wire p_term0_n_82;
  wire p_term0_n_83;
  wire p_term0_n_84;
  wire p_term0_n_85;
  wire p_term0_n_86;
  wire p_term0_n_87;
  wire p_term0_n_88;
  wire p_term0_n_89;
  wire p_term0_n_9;
  wire p_term0_n_90;
  wire p_term0_n_91;
  wire p_term0_n_92;
  wire p_term0_n_93;
  wire p_term0_n_94;
  wire p_term0_n_95;
  wire p_term0_n_96;
  wire p_term0_n_97;
  wire p_term0_n_98;
  wire p_term0_n_99;
  wire [31:0]p_term_interim_reg_0;
  wire [31:0]p_term_interim_reg_1;
  wire p_term_interim_reg_n_58;
  wire p_term_interim_reg_n_59;
  wire p_term_interim_reg_n_60;
  wire p_term_interim_reg_n_61;
  wire p_term_interim_reg_n_62;
  wire p_term_interim_reg_n_63;
  wire p_term_interim_reg_n_64;
  wire p_term_interim_reg_n_65;
  wire p_term_interim_reg_n_66;
  wire p_term_interim_reg_n_67;
  wire p_term_interim_reg_n_68;
  wire p_term_interim_reg_n_69;
  wire p_term_interim_reg_n_70;
  wire p_term_interim_reg_n_71;
  wire p_term_interim_reg_n_72;
  wire p_term_interim_reg_n_73;
  wire p_term_interim_reg_n_74;
  wire p_term_interim_reg_n_75;
  wire p_term_interim_reg_n_76;
  wire p_term_interim_reg_n_77;
  wire p_term_interim_reg_n_78;
  wire p_term_interim_reg_n_79;
  wire p_term_interim_reg_n_80;
  wire p_term_interim_reg_n_81;
  wire p_term_interim_reg_n_82;
  wire p_term_interim_reg_n_83;
  wire p_term_interim_reg_n_84;
  wire p_term_interim_reg_n_85;
  wire p_term_interim_reg_n_86;
  wire p_term_interim_reg_n_87;
  wire p_term_interim_reg_n_88;
  wire p_term_interim_reg_n_89;
  wire p_term_interim_reg_n_90;
  wire [0:0]sys_clk;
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
  wire NLW_p_term0_CARRYCASCOUT_UNCONNECTED;
  wire NLW_p_term0_MULTSIGNOUT_UNCONNECTED;
  wire NLW_p_term0_OVERFLOW_UNCONNECTED;
  wire NLW_p_term0_PATTERNBDETECT_UNCONNECTED;
  wire NLW_p_term0_PATTERNDETECT_UNCONNECTED;
  wire NLW_p_term0_UNDERFLOW_UNCONNECTED;
  wire [29:0]NLW_p_term0_ACOUT_UNCONNECTED;
  wire [3:0]NLW_p_term0_CARRYOUT_UNCONNECTED;
  wire NLW_p_term_interim_reg_CARRYCASCOUT_UNCONNECTED;
  wire NLW_p_term_interim_reg_MULTSIGNOUT_UNCONNECTED;
  wire NLW_p_term_interim_reg_OVERFLOW_UNCONNECTED;
  wire NLW_p_term_interim_reg_PATTERNBDETECT_UNCONNECTED;
  wire NLW_p_term_interim_reg_PATTERNDETECT_UNCONNECTED;
  wire NLW_p_term_interim_reg_UNDERFLOW_UNCONNECTED;
  wire [29:0]NLW_p_term_interim_reg_ACOUT_UNCONNECTED;
  wire [17:0]NLW_p_term_interim_reg_BCOUT_UNCONNECTED;
  wire [3:0]NLW_p_term_interim_reg_CARRYOUT_UNCONNECTED;
  wire [47:0]NLW_p_term_interim_reg_PCOUT_UNCONNECTED;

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
       (.A({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,p_0_in[11:0],1'b0,1'b0,1'b0,1'b0,1'b0}),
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
        .CEA2(E),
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
       (.A({p_0_in[26],p_0_in[26],p_0_in[26],p_0_in[26],p_0_in[26],p_0_in[26],p_0_in[26],p_0_in[26],p_0_in[26],p_0_in[26],p_0_in[26],p_0_in[26],p_0_in[26],p_0_in[26],p_0_in[26],p_0_in[26:12]}),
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
        .CEA2(E),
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
        .CEP(1'b1),
        .CLK(sys_clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_d_term_interim_reg_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b1,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(NLW_d_term_interim_reg_OVERFLOW_UNCONNECTED),
        .P({d_term_interim_reg_n_58,d_term_interim_reg_n_59,d_term_interim_reg_n_60,d_term_interim_reg_n_61,d_term_interim_reg_n_62,d_term_interim_reg_n_63,d_term_interim_reg_n_64,d_term_interim_reg_n_65,d_term_interim_reg_n_66,d_term_interim_reg_n_67,d_term_interim_reg_n_68,d_term_interim_reg_n_69,d_term_interim_reg_n_70,d_term_interim_reg_n_71,d_term_interim_reg_n_72,d_term_interim_reg_n_73,d_term_interim_reg_n_74,d_term_interim_reg_n_75,d_term_interim_reg_n_76,d_term_interim_reg_n_77,d_term_interim_reg_n_78,d_term_interim_reg_n_79,d_term_interim_reg_n_80,d_term_interim_reg_n_81,d_term_interim_reg_n_82,d_term_interim_reg_n_83,d_term_interim_reg_n_84,d_term_interim_reg_n_85,d_term_interim_reg_n_86,d_term_interim_reg_n_87,d_term_interim_reg_n_88,d_term_interim_reg_n_89,d_term_interim_reg_n_90,d_term_interim_reg_0[31:17]}),
        .PATTERNBDETECT(NLW_d_term_interim_reg_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_d_term_interim_reg_PATTERNDETECT_UNCONNECTED),
        .PCIN({d_term0_n_106,d_term0_n_107,d_term0_n_108,d_term0_n_109,d_term0_n_110,d_term0_n_111,d_term0_n_112,d_term0_n_113,d_term0_n_114,d_term0_n_115,d_term0_n_116,d_term0_n_117,d_term0_n_118,d_term0_n_119,d_term0_n_120,d_term0_n_121,d_term0_n_122,d_term0_n_123,d_term0_n_124,d_term0_n_125,d_term0_n_126,d_term0_n_127,d_term0_n_128,d_term0_n_129,d_term0_n_130,d_term0_n_131,d_term0_n_132,d_term0_n_133,d_term0_n_134,d_term0_n_135,d_term0_n_136,d_term0_n_137,d_term0_n_138,d_term0_n_139,d_term0_n_140,d_term0_n_141,d_term0_n_142,d_term0_n_143,d_term0_n_144,d_term0_n_145,d_term0_n_146,d_term0_n_147,d_term0_n_148,d_term0_n_149,d_term0_n_150,d_term0_n_151,d_term0_n_152,d_term0_n_153}),
        .PCOUT(NLW_d_term_interim_reg_PCOUT_UNCONNECTED[47:0]),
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
        .UNDERFLOW(NLW_d_term_interim_reg_UNDERFLOW_UNCONNECTED));
  FDRE \d_term_interim_reg[0] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(d_term0_n_105),
        .Q(d_term_interim_reg_0[0]),
        .R(1'b0));
  FDRE \d_term_interim_reg[10] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(d_term0_n_95),
        .Q(d_term_interim_reg_0[10]),
        .R(1'b0));
  FDRE \d_term_interim_reg[11] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(d_term0_n_94),
        .Q(d_term_interim_reg_0[11]),
        .R(1'b0));
  FDRE \d_term_interim_reg[12] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(d_term0_n_93),
        .Q(d_term_interim_reg_0[12]),
        .R(1'b0));
  FDRE \d_term_interim_reg[13] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(d_term0_n_92),
        .Q(d_term_interim_reg_0[13]),
        .R(1'b0));
  FDRE \d_term_interim_reg[14] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(d_term0_n_91),
        .Q(d_term_interim_reg_0[14]),
        .R(1'b0));
  FDRE \d_term_interim_reg[15] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(d_term0_n_90),
        .Q(d_term_interim_reg_0[15]),
        .R(1'b0));
  FDRE \d_term_interim_reg[16] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(d_term0_n_89),
        .Q(d_term_interim_reg_0[16]),
        .R(1'b0));
  FDRE \d_term_interim_reg[1] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(d_term0_n_104),
        .Q(d_term_interim_reg_0[1]),
        .R(1'b0));
  FDRE \d_term_interim_reg[2] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(d_term0_n_103),
        .Q(d_term_interim_reg_0[2]),
        .R(1'b0));
  FDRE \d_term_interim_reg[3] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(d_term0_n_102),
        .Q(d_term_interim_reg_0[3]),
        .R(1'b0));
  FDRE \d_term_interim_reg[4] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(d_term0_n_101),
        .Q(d_term_interim_reg_0[4]),
        .R(1'b0));
  FDRE \d_term_interim_reg[5] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(d_term0_n_100),
        .Q(d_term_interim_reg_0[5]),
        .R(1'b0));
  FDRE \d_term_interim_reg[6] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(d_term0_n_99),
        .Q(d_term_interim_reg_0[6]),
        .R(1'b0));
  FDRE \d_term_interim_reg[7] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(d_term0_n_98),
        .Q(d_term_interim_reg_0[7]),
        .R(1'b0));
  FDRE \d_term_interim_reg[8] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(d_term0_n_97),
        .Q(d_term_interim_reg_0[8]),
        .R(1'b0));
  FDRE \d_term_interim_reg[9] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(d_term0_n_96),
        .Q(d_term_interim_reg_0[9]),
        .R(1'b0));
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
        .CEA2(1'b1),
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
        .CEA2(1'b1),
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
        .CEP(1'b1),
        .CLK(sys_clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_i_term_interim_reg_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b1,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(NLW_i_term_interim_reg_OVERFLOW_UNCONNECTED),
        .P({i_term_interim_reg_n_58,i_term_interim_reg_n_59,i_term_interim_reg_n_60,i_term_interim_reg_n_61,i_term_interim_reg_n_62,i_term_interim_reg_n_63,i_term_interim_reg_n_64,i_term_interim_reg_n_65,i_term_interim_reg_n_66,i_term_interim_reg_n_67,i_term_interim_reg_n_68,i_term_interim_reg_n_69,i_term_interim_reg_n_70,i_term_interim_reg_n_71,i_term_interim_reg_n_72,i_term_interim_reg_n_73,i_term_interim_reg_n_74,i_term_interim_reg_n_75,i_term_interim_reg_n_76,i_term_interim_reg_n_77,i_term_interim_reg_n_78,i_term_interim_reg_n_79,i_term_interim_reg_n_80,i_term_interim_reg_n_81,i_term_interim_reg_n_82,i_term_interim_reg_n_83,i_term_interim_reg_n_84,i_term_interim_reg_n_85,i_term_interim_reg_n_86,i_term_interim_reg_n_87,i_term_interim_reg_n_88,i_term_interim_reg_n_89,i_term_interim_reg_n_90,i_term_interim_reg_0[31:17]}),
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
        .CE(1'b1),
        .D(i_term0_n_105),
        .Q(i_term_interim_reg_0[0]),
        .R(1'b0));
  FDRE \i_term_interim_reg[10] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(i_term0_n_95),
        .Q(i_term_interim_reg_0[10]),
        .R(1'b0));
  FDRE \i_term_interim_reg[11] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(i_term0_n_94),
        .Q(i_term_interim_reg_0[11]),
        .R(1'b0));
  FDRE \i_term_interim_reg[12] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(i_term0_n_93),
        .Q(i_term_interim_reg_0[12]),
        .R(1'b0));
  FDRE \i_term_interim_reg[13] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(i_term0_n_92),
        .Q(i_term_interim_reg_0[13]),
        .R(1'b0));
  FDRE \i_term_interim_reg[14] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(i_term0_n_91),
        .Q(i_term_interim_reg_0[14]),
        .R(1'b0));
  FDRE \i_term_interim_reg[15] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(i_term0_n_90),
        .Q(i_term_interim_reg_0[15]),
        .R(1'b0));
  FDRE \i_term_interim_reg[16] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(i_term0_n_89),
        .Q(i_term_interim_reg_0[16]),
        .R(1'b0));
  FDRE \i_term_interim_reg[1] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(i_term0_n_104),
        .Q(i_term_interim_reg_0[1]),
        .R(1'b0));
  FDRE \i_term_interim_reg[2] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(i_term0_n_103),
        .Q(i_term_interim_reg_0[2]),
        .R(1'b0));
  FDRE \i_term_interim_reg[3] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(i_term0_n_102),
        .Q(i_term_interim_reg_0[3]),
        .R(1'b0));
  FDRE \i_term_interim_reg[4] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(i_term0_n_101),
        .Q(i_term_interim_reg_0[4]),
        .R(1'b0));
  FDRE \i_term_interim_reg[5] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(i_term0_n_100),
        .Q(i_term_interim_reg_0[5]),
        .R(1'b0));
  FDRE \i_term_interim_reg[6] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(i_term0_n_99),
        .Q(i_term_interim_reg_0[6]),
        .R(1'b0));
  FDRE \i_term_interim_reg[7] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(i_term0_n_98),
        .Q(i_term_interim_reg_0[7]),
        .R(1'b0));
  FDRE \i_term_interim_reg[8] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(i_term0_n_97),
        .Q(i_term_interim_reg_0[8]),
        .R(1'b0));
  FDRE \i_term_interim_reg[9] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(i_term0_n_96),
        .Q(i_term_interim_reg_0[9]),
        .R(1'b0));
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
    p_term0
       (.A({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,p_term_interim_reg_1[16:0]}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(NLW_p_term0_ACOUT_UNCONNECTED[29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,kp_in_0}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT({p_term0_n_6,p_term0_n_7,p_term0_n_8,p_term0_n_9,p_term0_n_10,p_term0_n_11,p_term0_n_12,p_term0_n_13,p_term0_n_14,p_term0_n_15,p_term0_n_16,p_term0_n_17,p_term0_n_18,p_term0_n_19,p_term0_n_20,p_term0_n_21,p_term0_n_22,p_term0_n_23}),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_p_term0_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(NLW_p_term0_CARRYOUT_UNCONNECTED[3:0]),
        .CEA1(1'b0),
        .CEA2(E),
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
        .MULTSIGNOUT(NLW_p_term0_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(NLW_p_term0_OVERFLOW_UNCONNECTED),
        .P({p_term0_n_58,p_term0_n_59,p_term0_n_60,p_term0_n_61,p_term0_n_62,p_term0_n_63,p_term0_n_64,p_term0_n_65,p_term0_n_66,p_term0_n_67,p_term0_n_68,p_term0_n_69,p_term0_n_70,p_term0_n_71,p_term0_n_72,p_term0_n_73,p_term0_n_74,p_term0_n_75,p_term0_n_76,p_term0_n_77,p_term0_n_78,p_term0_n_79,p_term0_n_80,p_term0_n_81,p_term0_n_82,p_term0_n_83,p_term0_n_84,p_term0_n_85,p_term0_n_86,p_term0_n_87,p_term0_n_88,p_term0_n_89,p_term0_n_90,p_term0_n_91,p_term0_n_92,p_term0_n_93,p_term0_n_94,p_term0_n_95,p_term0_n_96,p_term0_n_97,p_term0_n_98,p_term0_n_99,p_term0_n_100,p_term0_n_101,p_term0_n_102,p_term0_n_103,p_term0_n_104,p_term0_n_105}),
        .PATTERNBDETECT(NLW_p_term0_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_p_term0_PATTERNDETECT_UNCONNECTED),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT({p_term0_n_106,p_term0_n_107,p_term0_n_108,p_term0_n_109,p_term0_n_110,p_term0_n_111,p_term0_n_112,p_term0_n_113,p_term0_n_114,p_term0_n_115,p_term0_n_116,p_term0_n_117,p_term0_n_118,p_term0_n_119,p_term0_n_120,p_term0_n_121,p_term0_n_122,p_term0_n_123,p_term0_n_124,p_term0_n_125,p_term0_n_126,p_term0_n_127,p_term0_n_128,p_term0_n_129,p_term0_n_130,p_term0_n_131,p_term0_n_132,p_term0_n_133,p_term0_n_134,p_term0_n_135,p_term0_n_136,p_term0_n_137,p_term0_n_138,p_term0_n_139,p_term0_n_140,p_term0_n_141,p_term0_n_142,p_term0_n_143,p_term0_n_144,p_term0_n_145,p_term0_n_146,p_term0_n_147,p_term0_n_148,p_term0_n_149,p_term0_n_150,p_term0_n_151,p_term0_n_152,p_term0_n_153}),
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
        .UNDERFLOW(NLW_p_term0_UNDERFLOW_UNCONNECTED));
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
    p_term_interim_reg
       (.A({p_term_interim_reg_1[31],p_term_interim_reg_1[31],p_term_interim_reg_1[31],p_term_interim_reg_1[31],p_term_interim_reg_1[31],p_term_interim_reg_1[31],p_term_interim_reg_1[31],p_term_interim_reg_1[31],p_term_interim_reg_1[31],p_term_interim_reg_1[31],p_term_interim_reg_1[31],p_term_interim_reg_1[31],p_term_interim_reg_1[31],p_term_interim_reg_1[31],p_term_interim_reg_1[31],p_term_interim_reg_1[31:17]}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(NLW_p_term_interim_reg_ACOUT_UNCONNECTED[29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCIN({p_term0_n_6,p_term0_n_7,p_term0_n_8,p_term0_n_9,p_term0_n_10,p_term0_n_11,p_term0_n_12,p_term0_n_13,p_term0_n_14,p_term0_n_15,p_term0_n_16,p_term0_n_17,p_term0_n_18,p_term0_n_19,p_term0_n_20,p_term0_n_21,p_term0_n_22,p_term0_n_23}),
        .BCOUT(NLW_p_term_interim_reg_BCOUT_UNCONNECTED[17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_p_term_interim_reg_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(NLW_p_term_interim_reg_CARRYOUT_UNCONNECTED[3:0]),
        .CEA1(1'b0),
        .CEA2(E),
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
        .CEP(1'b1),
        .CLK(sys_clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_p_term_interim_reg_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b1,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(NLW_p_term_interim_reg_OVERFLOW_UNCONNECTED),
        .P({p_term_interim_reg_n_58,p_term_interim_reg_n_59,p_term_interim_reg_n_60,p_term_interim_reg_n_61,p_term_interim_reg_n_62,p_term_interim_reg_n_63,p_term_interim_reg_n_64,p_term_interim_reg_n_65,p_term_interim_reg_n_66,p_term_interim_reg_n_67,p_term_interim_reg_n_68,p_term_interim_reg_n_69,p_term_interim_reg_n_70,p_term_interim_reg_n_71,p_term_interim_reg_n_72,p_term_interim_reg_n_73,p_term_interim_reg_n_74,p_term_interim_reg_n_75,p_term_interim_reg_n_76,p_term_interim_reg_n_77,p_term_interim_reg_n_78,p_term_interim_reg_n_79,p_term_interim_reg_n_80,p_term_interim_reg_n_81,p_term_interim_reg_n_82,p_term_interim_reg_n_83,p_term_interim_reg_n_84,p_term_interim_reg_n_85,p_term_interim_reg_n_86,p_term_interim_reg_n_87,p_term_interim_reg_n_88,p_term_interim_reg_n_89,p_term_interim_reg_n_90,p_term_interim_reg_0[31:17]}),
        .PATTERNBDETECT(NLW_p_term_interim_reg_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_p_term_interim_reg_PATTERNDETECT_UNCONNECTED),
        .PCIN({p_term0_n_106,p_term0_n_107,p_term0_n_108,p_term0_n_109,p_term0_n_110,p_term0_n_111,p_term0_n_112,p_term0_n_113,p_term0_n_114,p_term0_n_115,p_term0_n_116,p_term0_n_117,p_term0_n_118,p_term0_n_119,p_term0_n_120,p_term0_n_121,p_term0_n_122,p_term0_n_123,p_term0_n_124,p_term0_n_125,p_term0_n_126,p_term0_n_127,p_term0_n_128,p_term0_n_129,p_term0_n_130,p_term0_n_131,p_term0_n_132,p_term0_n_133,p_term0_n_134,p_term0_n_135,p_term0_n_136,p_term0_n_137,p_term0_n_138,p_term0_n_139,p_term0_n_140,p_term0_n_141,p_term0_n_142,p_term0_n_143,p_term0_n_144,p_term0_n_145,p_term0_n_146,p_term0_n_147,p_term0_n_148,p_term0_n_149,p_term0_n_150,p_term0_n_151,p_term0_n_152,p_term0_n_153}),
        .PCOUT(NLW_p_term_interim_reg_PCOUT_UNCONNECTED[47:0]),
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
        .UNDERFLOW(NLW_p_term_interim_reg_UNDERFLOW_UNCONNECTED));
  FDRE \p_term_interim_reg[0] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(p_term0_n_105),
        .Q(p_term_interim_reg_0[0]),
        .R(1'b0));
  FDRE \p_term_interim_reg[10] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(p_term0_n_95),
        .Q(p_term_interim_reg_0[10]),
        .R(1'b0));
  FDRE \p_term_interim_reg[11] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(p_term0_n_94),
        .Q(p_term_interim_reg_0[11]),
        .R(1'b0));
  FDRE \p_term_interim_reg[12] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(p_term0_n_93),
        .Q(p_term_interim_reg_0[12]),
        .R(1'b0));
  FDRE \p_term_interim_reg[13] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(p_term0_n_92),
        .Q(p_term_interim_reg_0[13]),
        .R(1'b0));
  FDRE \p_term_interim_reg[14] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(p_term0_n_91),
        .Q(p_term_interim_reg_0[14]),
        .R(1'b0));
  FDRE \p_term_interim_reg[15] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(p_term0_n_90),
        .Q(p_term_interim_reg_0[15]),
        .R(1'b0));
  FDRE \p_term_interim_reg[16] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(p_term0_n_89),
        .Q(p_term_interim_reg_0[16]),
        .R(1'b0));
  FDRE \p_term_interim_reg[1] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(p_term0_n_104),
        .Q(p_term_interim_reg_0[1]),
        .R(1'b0));
  FDRE \p_term_interim_reg[2] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(p_term0_n_103),
        .Q(p_term_interim_reg_0[2]),
        .R(1'b0));
  FDRE \p_term_interim_reg[3] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(p_term0_n_102),
        .Q(p_term_interim_reg_0[3]),
        .R(1'b0));
  FDRE \p_term_interim_reg[4] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(p_term0_n_101),
        .Q(p_term_interim_reg_0[4]),
        .R(1'b0));
  FDRE \p_term_interim_reg[5] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(p_term0_n_100),
        .Q(p_term_interim_reg_0[5]),
        .R(1'b0));
  FDRE \p_term_interim_reg[6] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(p_term0_n_99),
        .Q(p_term_interim_reg_0[6]),
        .R(1'b0));
  FDRE \p_term_interim_reg[7] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(p_term0_n_98),
        .Q(p_term_interim_reg_0[7]),
        .R(1'b0));
  FDRE \p_term_interim_reg[8] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(p_term0_n_97),
        .Q(p_term_interim_reg_0[8]),
        .R(1'b0));
  FDRE \p_term_interim_reg[9] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(p_term0_n_96),
        .Q(p_term_interim_reg_0[9]),
        .R(1'b0));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_velocity_calculation
   (new_velocity_available_0,
    Q,
    sys_clk,
    \interim_reg[31]_0 ,
    \interim_reg[31]_1 ,
    \interim_reg[31]_2 ,
    ps_ready_0);
  output [0:0]new_velocity_available_0;
  output [31:0]Q;
  input [0:0]sys_clk;
  input [31:0]\interim_reg[31]_0 ;
  input [31:0]\interim_reg[31]_1 ;
  input [31:0]\interim_reg[31]_2 ;
  input ps_ready_0;

  wire [31:0]Q;
  wire i__carry__0_i_1__0_n_0;
  wire i__carry__0_i_1_n_0;
  wire i__carry__0_i_2__0_n_0;
  wire i__carry__0_i_2_n_0;
  wire i__carry__0_i_3__0_n_0;
  wire i__carry__0_i_3_n_0;
  wire i__carry__0_i_4__0_n_0;
  wire i__carry__0_i_4_n_0;
  wire i__carry__0_i_5_n_0;
  wire i__carry__0_i_6_n_0;
  wire i__carry__0_i_7_n_0;
  wire i__carry__0_i_8_n_0;
  wire i__carry__1_i_1__0_n_0;
  wire i__carry__1_i_1_n_0;
  wire i__carry__1_i_2__0_n_0;
  wire i__carry__1_i_2_n_0;
  wire i__carry__1_i_3__0_n_0;
  wire i__carry__1_i_3_n_0;
  wire i__carry__1_i_4__0_n_0;
  wire i__carry__1_i_4_n_0;
  wire i__carry__1_i_5_n_0;
  wire i__carry__1_i_6_n_0;
  wire i__carry__1_i_7_n_0;
  wire i__carry__1_i_8_n_0;
  wire i__carry__2_i_1__0_n_0;
  wire i__carry__2_i_1_n_0;
  wire i__carry__2_i_2__0_n_0;
  wire i__carry__2_i_2_n_0;
  wire i__carry__2_i_3__0_n_0;
  wire i__carry__2_i_3_n_0;
  wire i__carry__2_i_4__0_n_0;
  wire i__carry__2_i_4_n_0;
  wire i__carry__2_i_5_n_0;
  wire i__carry__2_i_6_n_0;
  wire i__carry__2_i_7_n_0;
  wire i__carry__2_i_8_n_0;
  wire i__carry__3_i_1_n_0;
  wire i__carry__3_i_2_n_0;
  wire i__carry__3_i_3_n_0;
  wire i__carry__3_i_4_n_0;
  wire i__carry__4_i_1_n_0;
  wire i__carry__4_i_2_n_0;
  wire i__carry__4_i_3_n_0;
  wire i__carry__4_i_4_n_0;
  wire i__carry__5_i_1_n_0;
  wire i__carry__5_i_2_n_0;
  wire i__carry__5_i_3_n_0;
  wire i__carry__5_i_4_n_0;
  wire i__carry__6_i_1_n_0;
  wire i__carry__6_i_2_n_0;
  wire i__carry__6_i_3_n_0;
  wire i__carry__6_i_4_n_0;
  wire i__carry_i_1__0_n_0;
  wire i__carry_i_1_n_0;
  wire i__carry_i_2__0_n_0;
  wire i__carry_i_2_n_0;
  wire i__carry_i_3__0_n_0;
  wire i__carry_i_3_n_0;
  wire i__carry_i_4__0_n_0;
  wire i__carry_i_4_n_0;
  wire i__carry_i_5_n_0;
  wire i__carry_i_6_n_0;
  wire i__carry_i_7_n_0;
  wire [31:0]interim;
  wire \interim[11]_i_2_n_0 ;
  wire \interim[11]_i_3_n_0 ;
  wire \interim[11]_i_4_n_0 ;
  wire \interim[11]_i_5_n_0 ;
  wire \interim[11]_i_6_n_0 ;
  wire \interim[11]_i_7_n_0 ;
  wire \interim[11]_i_8_n_0 ;
  wire \interim[11]_i_9_n_0 ;
  wire \interim[15]_i_2_n_0 ;
  wire \interim[15]_i_3_n_0 ;
  wire \interim[15]_i_4_n_0 ;
  wire \interim[15]_i_5_n_0 ;
  wire \interim[15]_i_6_n_0 ;
  wire \interim[15]_i_7_n_0 ;
  wire \interim[15]_i_8_n_0 ;
  wire \interim[15]_i_9_n_0 ;
  wire \interim[19]_i_2_n_0 ;
  wire \interim[19]_i_3_n_0 ;
  wire \interim[19]_i_4_n_0 ;
  wire \interim[19]_i_5_n_0 ;
  wire \interim[19]_i_6_n_0 ;
  wire \interim[19]_i_7_n_0 ;
  wire \interim[19]_i_8_n_0 ;
  wire \interim[19]_i_9_n_0 ;
  wire \interim[23]_i_2_n_0 ;
  wire \interim[23]_i_3_n_0 ;
  wire \interim[23]_i_4_n_0 ;
  wire \interim[23]_i_5_n_0 ;
  wire \interim[23]_i_6_n_0 ;
  wire \interim[23]_i_7_n_0 ;
  wire \interim[23]_i_8_n_0 ;
  wire \interim[23]_i_9_n_0 ;
  wire \interim[27]_i_2_n_0 ;
  wire \interim[27]_i_3_n_0 ;
  wire \interim[27]_i_4_n_0 ;
  wire \interim[27]_i_5_n_0 ;
  wire \interim[27]_i_6_n_0 ;
  wire \interim[27]_i_7_n_0 ;
  wire \interim[27]_i_8_n_0 ;
  wire \interim[27]_i_9_n_0 ;
  wire \interim[31]_i_2_n_0 ;
  wire \interim[31]_i_3_n_0 ;
  wire \interim[31]_i_4_n_0 ;
  wire \interim[31]_i_5_n_0 ;
  wire \interim[31]_i_6_n_0 ;
  wire \interim[31]_i_7_n_0 ;
  wire \interim[31]_i_8_n_0 ;
  wire \interim[3]_i_2_n_0 ;
  wire \interim[3]_i_3_n_0 ;
  wire \interim[3]_i_4_n_0 ;
  wire \interim[3]_i_5_n_0 ;
  wire \interim[3]_i_6_n_0 ;
  wire \interim[3]_i_7_n_0 ;
  wire \interim[3]_i_8_n_0 ;
  wire \interim[7]_i_2_n_0 ;
  wire \interim[7]_i_3_n_0 ;
  wire \interim[7]_i_4_n_0 ;
  wire \interim[7]_i_5_n_0 ;
  wire \interim[7]_i_6_n_0 ;
  wire \interim[7]_i_7_n_0 ;
  wire \interim[7]_i_8_n_0 ;
  wire \interim[7]_i_9_n_0 ;
  wire \interim_reg[11]_i_1_n_0 ;
  wire \interim_reg[11]_i_1_n_1 ;
  wire \interim_reg[11]_i_1_n_2 ;
  wire \interim_reg[11]_i_1_n_3 ;
  wire \interim_reg[11]_i_1_n_4 ;
  wire \interim_reg[11]_i_1_n_5 ;
  wire \interim_reg[11]_i_1_n_6 ;
  wire \interim_reg[11]_i_1_n_7 ;
  wire \interim_reg[15]_i_1_n_0 ;
  wire \interim_reg[15]_i_1_n_1 ;
  wire \interim_reg[15]_i_1_n_2 ;
  wire \interim_reg[15]_i_1_n_3 ;
  wire \interim_reg[15]_i_1_n_4 ;
  wire \interim_reg[15]_i_1_n_5 ;
  wire \interim_reg[15]_i_1_n_6 ;
  wire \interim_reg[15]_i_1_n_7 ;
  wire \interim_reg[19]_i_1_n_0 ;
  wire \interim_reg[19]_i_1_n_1 ;
  wire \interim_reg[19]_i_1_n_2 ;
  wire \interim_reg[19]_i_1_n_3 ;
  wire \interim_reg[19]_i_1_n_4 ;
  wire \interim_reg[19]_i_1_n_5 ;
  wire \interim_reg[19]_i_1_n_6 ;
  wire \interim_reg[19]_i_1_n_7 ;
  wire \interim_reg[23]_i_1_n_0 ;
  wire \interim_reg[23]_i_1_n_1 ;
  wire \interim_reg[23]_i_1_n_2 ;
  wire \interim_reg[23]_i_1_n_3 ;
  wire \interim_reg[23]_i_1_n_4 ;
  wire \interim_reg[23]_i_1_n_5 ;
  wire \interim_reg[23]_i_1_n_6 ;
  wire \interim_reg[23]_i_1_n_7 ;
  wire \interim_reg[27]_i_1_n_0 ;
  wire \interim_reg[27]_i_1_n_1 ;
  wire \interim_reg[27]_i_1_n_2 ;
  wire \interim_reg[27]_i_1_n_3 ;
  wire \interim_reg[27]_i_1_n_4 ;
  wire \interim_reg[27]_i_1_n_5 ;
  wire \interim_reg[27]_i_1_n_6 ;
  wire \interim_reg[27]_i_1_n_7 ;
  wire [31:0]\interim_reg[31]_0 ;
  wire [31:0]\interim_reg[31]_1 ;
  wire [31:0]\interim_reg[31]_2 ;
  wire \interim_reg[31]_i_1_n_1 ;
  wire \interim_reg[31]_i_1_n_2 ;
  wire \interim_reg[31]_i_1_n_3 ;
  wire \interim_reg[31]_i_1_n_4 ;
  wire \interim_reg[31]_i_1_n_5 ;
  wire \interim_reg[31]_i_1_n_6 ;
  wire \interim_reg[31]_i_1_n_7 ;
  wire \interim_reg[3]_i_1_n_0 ;
  wire \interim_reg[3]_i_1_n_1 ;
  wire \interim_reg[3]_i_1_n_2 ;
  wire \interim_reg[3]_i_1_n_3 ;
  wire \interim_reg[3]_i_1_n_4 ;
  wire \interim_reg[3]_i_1_n_5 ;
  wire \interim_reg[3]_i_1_n_6 ;
  wire \interim_reg[3]_i_1_n_7 ;
  wire \interim_reg[7]_i_1_n_0 ;
  wire \interim_reg[7]_i_1_n_1 ;
  wire \interim_reg[7]_i_1_n_2 ;
  wire \interim_reg[7]_i_1_n_3 ;
  wire \interim_reg[7]_i_1_n_4 ;
  wire \interim_reg[7]_i_1_n_5 ;
  wire \interim_reg[7]_i_1_n_6 ;
  wire \interim_reg[7]_i_1_n_7 ;
  wire [0:0]new_velocity_available_0;
  wire nv_flag_i_1_n_0;
  wire ps_ready_0;
  wire [0:0]sys_clk;
  wire velocity0;
  wire velocity1_carry__0_i_1_n_0;
  wire velocity1_carry__0_i_2_n_0;
  wire velocity1_carry__0_i_3_n_0;
  wire velocity1_carry__0_i_4_n_0;
  wire velocity1_carry__0_i_5_n_0;
  wire velocity1_carry__0_i_6_n_0;
  wire velocity1_carry__0_i_7_n_0;
  wire velocity1_carry__0_i_8_n_0;
  wire velocity1_carry__0_n_0;
  wire velocity1_carry__0_n_1;
  wire velocity1_carry__0_n_2;
  wire velocity1_carry__0_n_3;
  wire velocity1_carry__1_i_1_n_0;
  wire velocity1_carry__1_i_2_n_0;
  wire velocity1_carry__1_i_3_n_0;
  wire velocity1_carry__1_i_4_n_0;
  wire velocity1_carry__1_i_5_n_0;
  wire velocity1_carry__1_i_6_n_0;
  wire velocity1_carry__1_i_7_n_0;
  wire velocity1_carry__1_i_8_n_0;
  wire velocity1_carry__1_n_0;
  wire velocity1_carry__1_n_1;
  wire velocity1_carry__1_n_2;
  wire velocity1_carry__1_n_3;
  wire velocity1_carry__2_i_1_n_0;
  wire velocity1_carry__2_i_2_n_0;
  wire velocity1_carry__2_i_3_n_0;
  wire velocity1_carry__2_i_4_n_0;
  wire velocity1_carry__2_i_5_n_0;
  wire velocity1_carry__2_i_6_n_0;
  wire velocity1_carry__2_i_7_n_0;
  wire velocity1_carry__2_i_8_n_0;
  wire velocity1_carry__2_n_0;
  wire velocity1_carry__2_n_1;
  wire velocity1_carry__2_n_2;
  wire velocity1_carry__2_n_3;
  wire velocity1_carry_i_1_n_0;
  wire velocity1_carry_i_2_n_0;
  wire velocity1_carry_i_3_n_0;
  wire velocity1_carry_i_4_n_0;
  wire velocity1_carry_i_5_n_0;
  wire velocity1_carry_i_6_n_0;
  wire velocity1_carry_i_7_n_0;
  wire velocity1_carry_n_0;
  wire velocity1_carry_n_1;
  wire velocity1_carry_n_2;
  wire velocity1_carry_n_3;
  wire \velocity1_inferred__0/i__carry__0_n_0 ;
  wire \velocity1_inferred__0/i__carry__0_n_1 ;
  wire \velocity1_inferred__0/i__carry__0_n_2 ;
  wire \velocity1_inferred__0/i__carry__0_n_3 ;
  wire \velocity1_inferred__0/i__carry__1_n_0 ;
  wire \velocity1_inferred__0/i__carry__1_n_1 ;
  wire \velocity1_inferred__0/i__carry__1_n_2 ;
  wire \velocity1_inferred__0/i__carry__1_n_3 ;
  wire \velocity1_inferred__0/i__carry__2_n_0 ;
  wire \velocity1_inferred__0/i__carry__2_n_1 ;
  wire \velocity1_inferred__0/i__carry__2_n_2 ;
  wire \velocity1_inferred__0/i__carry__2_n_3 ;
  wire \velocity1_inferred__0/i__carry_n_0 ;
  wire \velocity1_inferred__0/i__carry_n_1 ;
  wire \velocity1_inferred__0/i__carry_n_2 ;
  wire \velocity1_inferred__0/i__carry_n_3 ;
  wire [31:0]velocity2;
  wire velocity2_carry__0_i_1_n_0;
  wire velocity2_carry__0_i_2_n_0;
  wire velocity2_carry__0_i_3_n_0;
  wire velocity2_carry__0_i_4_n_0;
  wire velocity2_carry__0_n_0;
  wire velocity2_carry__0_n_1;
  wire velocity2_carry__0_n_2;
  wire velocity2_carry__0_n_3;
  wire velocity2_carry__1_i_1_n_0;
  wire velocity2_carry__1_i_2_n_0;
  wire velocity2_carry__1_i_3_n_0;
  wire velocity2_carry__1_i_4_n_0;
  wire velocity2_carry__1_n_0;
  wire velocity2_carry__1_n_1;
  wire velocity2_carry__1_n_2;
  wire velocity2_carry__1_n_3;
  wire velocity2_carry__2_i_1_n_0;
  wire velocity2_carry__2_i_2_n_0;
  wire velocity2_carry__2_i_3_n_0;
  wire velocity2_carry__2_i_4_n_0;
  wire velocity2_carry__2_n_0;
  wire velocity2_carry__2_n_1;
  wire velocity2_carry__2_n_2;
  wire velocity2_carry__2_n_3;
  wire velocity2_carry__3_i_1_n_0;
  wire velocity2_carry__3_i_2_n_0;
  wire velocity2_carry__3_i_3_n_0;
  wire velocity2_carry__3_i_4_n_0;
  wire velocity2_carry__3_n_0;
  wire velocity2_carry__3_n_1;
  wire velocity2_carry__3_n_2;
  wire velocity2_carry__3_n_3;
  wire velocity2_carry__4_i_1_n_0;
  wire velocity2_carry__4_i_2_n_0;
  wire velocity2_carry__4_i_3_n_0;
  wire velocity2_carry__4_i_4_n_0;
  wire velocity2_carry__4_n_0;
  wire velocity2_carry__4_n_1;
  wire velocity2_carry__4_n_2;
  wire velocity2_carry__4_n_3;
  wire velocity2_carry__5_i_1_n_0;
  wire velocity2_carry__5_i_2_n_0;
  wire velocity2_carry__5_i_3_n_0;
  wire velocity2_carry__5_i_4_n_0;
  wire velocity2_carry__5_n_0;
  wire velocity2_carry__5_n_1;
  wire velocity2_carry__5_n_2;
  wire velocity2_carry__5_n_3;
  wire velocity2_carry__6_i_1_n_0;
  wire velocity2_carry__6_i_2_n_0;
  wire velocity2_carry__6_i_3_n_0;
  wire velocity2_carry__6_i_4_n_0;
  wire velocity2_carry__6_n_1;
  wire velocity2_carry__6_n_2;
  wire velocity2_carry__6_n_3;
  wire velocity2_carry_i_1_n_0;
  wire velocity2_carry_i_2_n_0;
  wire velocity2_carry_i_3_n_0;
  wire velocity2_carry_i_4_n_0;
  wire velocity2_carry_n_0;
  wire velocity2_carry_n_1;
  wire velocity2_carry_n_2;
  wire velocity2_carry_n_3;
  wire \velocity2_inferred__0/i__carry__0_n_0 ;
  wire \velocity2_inferred__0/i__carry__0_n_1 ;
  wire \velocity2_inferred__0/i__carry__0_n_2 ;
  wire \velocity2_inferred__0/i__carry__0_n_3 ;
  wire \velocity2_inferred__0/i__carry__0_n_4 ;
  wire \velocity2_inferred__0/i__carry__0_n_5 ;
  wire \velocity2_inferred__0/i__carry__0_n_6 ;
  wire \velocity2_inferred__0/i__carry__0_n_7 ;
  wire \velocity2_inferred__0/i__carry__1_n_0 ;
  wire \velocity2_inferred__0/i__carry__1_n_1 ;
  wire \velocity2_inferred__0/i__carry__1_n_2 ;
  wire \velocity2_inferred__0/i__carry__1_n_3 ;
  wire \velocity2_inferred__0/i__carry__1_n_4 ;
  wire \velocity2_inferred__0/i__carry__1_n_5 ;
  wire \velocity2_inferred__0/i__carry__1_n_6 ;
  wire \velocity2_inferred__0/i__carry__1_n_7 ;
  wire \velocity2_inferred__0/i__carry__2_n_0 ;
  wire \velocity2_inferred__0/i__carry__2_n_1 ;
  wire \velocity2_inferred__0/i__carry__2_n_2 ;
  wire \velocity2_inferred__0/i__carry__2_n_3 ;
  wire \velocity2_inferred__0/i__carry__2_n_4 ;
  wire \velocity2_inferred__0/i__carry__2_n_5 ;
  wire \velocity2_inferred__0/i__carry__2_n_6 ;
  wire \velocity2_inferred__0/i__carry__2_n_7 ;
  wire \velocity2_inferred__0/i__carry__3_n_0 ;
  wire \velocity2_inferred__0/i__carry__3_n_1 ;
  wire \velocity2_inferred__0/i__carry__3_n_2 ;
  wire \velocity2_inferred__0/i__carry__3_n_3 ;
  wire \velocity2_inferred__0/i__carry__3_n_4 ;
  wire \velocity2_inferred__0/i__carry__3_n_5 ;
  wire \velocity2_inferred__0/i__carry__3_n_6 ;
  wire \velocity2_inferred__0/i__carry__3_n_7 ;
  wire \velocity2_inferred__0/i__carry__4_n_0 ;
  wire \velocity2_inferred__0/i__carry__4_n_1 ;
  wire \velocity2_inferred__0/i__carry__4_n_2 ;
  wire \velocity2_inferred__0/i__carry__4_n_3 ;
  wire \velocity2_inferred__0/i__carry__4_n_4 ;
  wire \velocity2_inferred__0/i__carry__4_n_5 ;
  wire \velocity2_inferred__0/i__carry__4_n_6 ;
  wire \velocity2_inferred__0/i__carry__4_n_7 ;
  wire \velocity2_inferred__0/i__carry__5_n_0 ;
  wire \velocity2_inferred__0/i__carry__5_n_1 ;
  wire \velocity2_inferred__0/i__carry__5_n_2 ;
  wire \velocity2_inferred__0/i__carry__5_n_3 ;
  wire \velocity2_inferred__0/i__carry__5_n_4 ;
  wire \velocity2_inferred__0/i__carry__5_n_5 ;
  wire \velocity2_inferred__0/i__carry__5_n_6 ;
  wire \velocity2_inferred__0/i__carry__5_n_7 ;
  wire \velocity2_inferred__0/i__carry__6_n_1 ;
  wire \velocity2_inferred__0/i__carry__6_n_2 ;
  wire \velocity2_inferred__0/i__carry__6_n_3 ;
  wire \velocity2_inferred__0/i__carry__6_n_4 ;
  wire \velocity2_inferred__0/i__carry__6_n_5 ;
  wire \velocity2_inferred__0/i__carry__6_n_6 ;
  wire \velocity2_inferred__0/i__carry__6_n_7 ;
  wire \velocity2_inferred__0/i__carry_n_0 ;
  wire \velocity2_inferred__0/i__carry_n_1 ;
  wire \velocity2_inferred__0/i__carry_n_2 ;
  wire \velocity2_inferred__0/i__carry_n_3 ;
  wire \velocity2_inferred__0/i__carry_n_4 ;
  wire \velocity2_inferred__0/i__carry_n_5 ;
  wire \velocity2_inferred__0/i__carry_n_6 ;
  wire \velocity2_inferred__0/i__carry_n_7 ;
  wire [3:3]\NLW_interim_reg[31]_i_1_CO_UNCONNECTED ;
  wire [3:0]NLW_velocity1_carry_O_UNCONNECTED;
  wire [3:0]NLW_velocity1_carry__0_O_UNCONNECTED;
  wire [3:0]NLW_velocity1_carry__1_O_UNCONNECTED;
  wire [3:0]NLW_velocity1_carry__2_O_UNCONNECTED;
  wire [3:0]\NLW_velocity1_inferred__0/i__carry_O_UNCONNECTED ;
  wire [3:0]\NLW_velocity1_inferred__0/i__carry__0_O_UNCONNECTED ;
  wire [3:0]\NLW_velocity1_inferred__0/i__carry__1_O_UNCONNECTED ;
  wire [3:0]\NLW_velocity1_inferred__0/i__carry__2_O_UNCONNECTED ;
  wire [3:3]NLW_velocity2_carry__6_CO_UNCONNECTED;
  wire [3:3]\NLW_velocity2_inferred__0/i__carry__6_CO_UNCONNECTED ;

  LUT2 #(
    .INIT(4'hE)) 
    i__carry__0_i_1
       (.I0(\velocity2_inferred__0/i__carry__2_n_5 ),
        .I1(\velocity2_inferred__0/i__carry__2_n_4 ),
        .O(i__carry__0_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__0_i_1__0
       (.I0(Q[7]),
        .I1(interim[7]),
        .O(i__carry__0_i_1__0_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    i__carry__0_i_2
       (.I0(\velocity2_inferred__0/i__carry__2_n_7 ),
        .I1(\velocity2_inferred__0/i__carry__2_n_6 ),
        .O(i__carry__0_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__0_i_2__0
       (.I0(Q[6]),
        .I1(interim[6]),
        .O(i__carry__0_i_2__0_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    i__carry__0_i_3
       (.I0(\velocity2_inferred__0/i__carry__1_n_5 ),
        .I1(\velocity2_inferred__0/i__carry__1_n_4 ),
        .O(i__carry__0_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__0_i_3__0
       (.I0(Q[5]),
        .I1(interim[5]),
        .O(i__carry__0_i_3__0_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    i__carry__0_i_4
       (.I0(\velocity2_inferred__0/i__carry__1_n_7 ),
        .I1(\velocity2_inferred__0/i__carry__1_n_6 ),
        .O(i__carry__0_i_4_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__0_i_4__0
       (.I0(Q[4]),
        .I1(interim[4]),
        .O(i__carry__0_i_4__0_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__0_i_5
       (.I0(\velocity2_inferred__0/i__carry__2_n_5 ),
        .I1(\velocity2_inferred__0/i__carry__2_n_4 ),
        .O(i__carry__0_i_5_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__0_i_6
       (.I0(\velocity2_inferred__0/i__carry__2_n_7 ),
        .I1(\velocity2_inferred__0/i__carry__2_n_6 ),
        .O(i__carry__0_i_6_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__0_i_7
       (.I0(\velocity2_inferred__0/i__carry__1_n_5 ),
        .I1(\velocity2_inferred__0/i__carry__1_n_4 ),
        .O(i__carry__0_i_7_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__0_i_8
       (.I0(\velocity2_inferred__0/i__carry__1_n_7 ),
        .I1(\velocity2_inferred__0/i__carry__1_n_6 ),
        .O(i__carry__0_i_8_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    i__carry__1_i_1
       (.I0(\velocity2_inferred__0/i__carry__4_n_5 ),
        .I1(\velocity2_inferred__0/i__carry__4_n_4 ),
        .O(i__carry__1_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__1_i_1__0
       (.I0(Q[11]),
        .I1(interim[11]),
        .O(i__carry__1_i_1__0_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    i__carry__1_i_2
       (.I0(\velocity2_inferred__0/i__carry__4_n_7 ),
        .I1(\velocity2_inferred__0/i__carry__4_n_6 ),
        .O(i__carry__1_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__1_i_2__0
       (.I0(Q[10]),
        .I1(interim[10]),
        .O(i__carry__1_i_2__0_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    i__carry__1_i_3
       (.I0(\velocity2_inferred__0/i__carry__3_n_5 ),
        .I1(\velocity2_inferred__0/i__carry__3_n_4 ),
        .O(i__carry__1_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__1_i_3__0
       (.I0(Q[9]),
        .I1(interim[9]),
        .O(i__carry__1_i_3__0_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    i__carry__1_i_4
       (.I0(\velocity2_inferred__0/i__carry__3_n_7 ),
        .I1(\velocity2_inferred__0/i__carry__3_n_6 ),
        .O(i__carry__1_i_4_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__1_i_4__0
       (.I0(Q[8]),
        .I1(interim[8]),
        .O(i__carry__1_i_4__0_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__1_i_5
       (.I0(\velocity2_inferred__0/i__carry__4_n_5 ),
        .I1(\velocity2_inferred__0/i__carry__4_n_4 ),
        .O(i__carry__1_i_5_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__1_i_6
       (.I0(\velocity2_inferred__0/i__carry__4_n_7 ),
        .I1(\velocity2_inferred__0/i__carry__4_n_6 ),
        .O(i__carry__1_i_6_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__1_i_7
       (.I0(\velocity2_inferred__0/i__carry__3_n_5 ),
        .I1(\velocity2_inferred__0/i__carry__3_n_4 ),
        .O(i__carry__1_i_7_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__1_i_8
       (.I0(\velocity2_inferred__0/i__carry__3_n_7 ),
        .I1(\velocity2_inferred__0/i__carry__3_n_6 ),
        .O(i__carry__1_i_8_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    i__carry__2_i_1
       (.I0(\velocity2_inferred__0/i__carry__6_n_5 ),
        .I1(\velocity2_inferred__0/i__carry__6_n_4 ),
        .O(i__carry__2_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__2_i_1__0
       (.I0(Q[15]),
        .I1(interim[15]),
        .O(i__carry__2_i_1__0_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    i__carry__2_i_2
       (.I0(\velocity2_inferred__0/i__carry__6_n_7 ),
        .I1(\velocity2_inferred__0/i__carry__6_n_6 ),
        .O(i__carry__2_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__2_i_2__0
       (.I0(Q[14]),
        .I1(interim[14]),
        .O(i__carry__2_i_2__0_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    i__carry__2_i_3
       (.I0(\velocity2_inferred__0/i__carry__5_n_5 ),
        .I1(\velocity2_inferred__0/i__carry__5_n_4 ),
        .O(i__carry__2_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__2_i_3__0
       (.I0(Q[13]),
        .I1(interim[13]),
        .O(i__carry__2_i_3__0_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    i__carry__2_i_4
       (.I0(\velocity2_inferred__0/i__carry__5_n_7 ),
        .I1(\velocity2_inferred__0/i__carry__5_n_6 ),
        .O(i__carry__2_i_4_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__2_i_4__0
       (.I0(Q[12]),
        .I1(interim[12]),
        .O(i__carry__2_i_4__0_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__2_i_5
       (.I0(\velocity2_inferred__0/i__carry__6_n_5 ),
        .I1(\velocity2_inferred__0/i__carry__6_n_4 ),
        .O(i__carry__2_i_5_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__2_i_6
       (.I0(\velocity2_inferred__0/i__carry__6_n_7 ),
        .I1(\velocity2_inferred__0/i__carry__6_n_6 ),
        .O(i__carry__2_i_6_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__2_i_7
       (.I0(\velocity2_inferred__0/i__carry__5_n_5 ),
        .I1(\velocity2_inferred__0/i__carry__5_n_4 ),
        .O(i__carry__2_i_7_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__2_i_8
       (.I0(\velocity2_inferred__0/i__carry__5_n_7 ),
        .I1(\velocity2_inferred__0/i__carry__5_n_6 ),
        .O(i__carry__2_i_8_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__3_i_1
       (.I0(Q[19]),
        .I1(interim[19]),
        .O(i__carry__3_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__3_i_2
       (.I0(Q[18]),
        .I1(interim[18]),
        .O(i__carry__3_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__3_i_3
       (.I0(Q[17]),
        .I1(interim[17]),
        .O(i__carry__3_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__3_i_4
       (.I0(Q[16]),
        .I1(interim[16]),
        .O(i__carry__3_i_4_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__4_i_1
       (.I0(Q[23]),
        .I1(interim[23]),
        .O(i__carry__4_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__4_i_2
       (.I0(Q[22]),
        .I1(interim[22]),
        .O(i__carry__4_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__4_i_3
       (.I0(Q[21]),
        .I1(interim[21]),
        .O(i__carry__4_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__4_i_4
       (.I0(Q[20]),
        .I1(interim[20]),
        .O(i__carry__4_i_4_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__5_i_1
       (.I0(Q[27]),
        .I1(interim[27]),
        .O(i__carry__5_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__5_i_2
       (.I0(Q[26]),
        .I1(interim[26]),
        .O(i__carry__5_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__5_i_3
       (.I0(Q[25]),
        .I1(interim[25]),
        .O(i__carry__5_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__5_i_4
       (.I0(Q[24]),
        .I1(interim[24]),
        .O(i__carry__5_i_4_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__6_i_1
       (.I0(Q[31]),
        .I1(interim[31]),
        .O(i__carry__6_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__6_i_2
       (.I0(Q[30]),
        .I1(interim[30]),
        .O(i__carry__6_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__6_i_3
       (.I0(Q[29]),
        .I1(interim[29]),
        .O(i__carry__6_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__6_i_4
       (.I0(Q[28]),
        .I1(interim[28]),
        .O(i__carry__6_i_4_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    i__carry_i_1
       (.I0(\velocity2_inferred__0/i__carry__0_n_5 ),
        .I1(\velocity2_inferred__0/i__carry__0_n_4 ),
        .O(i__carry_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry_i_1__0
       (.I0(Q[3]),
        .I1(interim[3]),
        .O(i__carry_i_1__0_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    i__carry_i_2
       (.I0(\velocity2_inferred__0/i__carry_n_5 ),
        .I1(\velocity2_inferred__0/i__carry_n_4 ),
        .O(i__carry_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry_i_2__0
       (.I0(Q[2]),
        .I1(interim[2]),
        .O(i__carry_i_2__0_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    i__carry_i_3
       (.I0(\velocity2_inferred__0/i__carry_n_7 ),
        .I1(\velocity2_inferred__0/i__carry_n_6 ),
        .O(i__carry_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry_i_3__0
       (.I0(Q[1]),
        .I1(interim[1]),
        .O(i__carry_i_3__0_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry_i_4
       (.I0(\velocity2_inferred__0/i__carry__0_n_5 ),
        .I1(\velocity2_inferred__0/i__carry__0_n_4 ),
        .O(i__carry_i_4_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry_i_4__0
       (.I0(Q[0]),
        .I1(interim[0]),
        .O(i__carry_i_4__0_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    i__carry_i_5
       (.I0(\velocity2_inferred__0/i__carry__0_n_7 ),
        .I1(\velocity2_inferred__0/i__carry__0_n_6 ),
        .O(i__carry_i_5_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry_i_6
       (.I0(\velocity2_inferred__0/i__carry_n_5 ),
        .I1(\velocity2_inferred__0/i__carry_n_4 ),
        .O(i__carry_i_6_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry_i_7
       (.I0(\velocity2_inferred__0/i__carry_n_7 ),
        .I1(\velocity2_inferred__0/i__carry_n_6 ),
        .O(i__carry_i_7_n_0));
  (* HLUTNM = "lutpair10" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \interim[11]_i_2 
       (.I0(\interim_reg[31]_1 [10]),
        .I1(\interim_reg[31]_0 [10]),
        .I2(\interim_reg[31]_2 [10]),
        .O(\interim[11]_i_2_n_0 ));
  (* HLUTNM = "lutpair9" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \interim[11]_i_3 
       (.I0(\interim_reg[31]_1 [9]),
        .I1(\interim_reg[31]_0 [9]),
        .I2(\interim_reg[31]_2 [9]),
        .O(\interim[11]_i_3_n_0 ));
  (* HLUTNM = "lutpair8" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \interim[11]_i_4 
       (.I0(\interim_reg[31]_1 [8]),
        .I1(\interim_reg[31]_0 [8]),
        .I2(\interim_reg[31]_2 [8]),
        .O(\interim[11]_i_4_n_0 ));
  (* HLUTNM = "lutpair7" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \interim[11]_i_5 
       (.I0(\interim_reg[31]_1 [7]),
        .I1(\interim_reg[31]_0 [7]),
        .I2(\interim_reg[31]_2 [7]),
        .O(\interim[11]_i_5_n_0 ));
  (* HLUTNM = "lutpair11" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \interim[11]_i_6 
       (.I0(\interim_reg[31]_1 [11]),
        .I1(\interim_reg[31]_0 [11]),
        .I2(\interim_reg[31]_2 [11]),
        .I3(\interim[11]_i_2_n_0 ),
        .O(\interim[11]_i_6_n_0 ));
  (* HLUTNM = "lutpair10" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \interim[11]_i_7 
       (.I0(\interim_reg[31]_1 [10]),
        .I1(\interim_reg[31]_0 [10]),
        .I2(\interim_reg[31]_2 [10]),
        .I3(\interim[11]_i_3_n_0 ),
        .O(\interim[11]_i_7_n_0 ));
  (* HLUTNM = "lutpair9" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \interim[11]_i_8 
       (.I0(\interim_reg[31]_1 [9]),
        .I1(\interim_reg[31]_0 [9]),
        .I2(\interim_reg[31]_2 [9]),
        .I3(\interim[11]_i_4_n_0 ),
        .O(\interim[11]_i_8_n_0 ));
  (* HLUTNM = "lutpair8" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \interim[11]_i_9 
       (.I0(\interim_reg[31]_1 [8]),
        .I1(\interim_reg[31]_0 [8]),
        .I2(\interim_reg[31]_2 [8]),
        .I3(\interim[11]_i_5_n_0 ),
        .O(\interim[11]_i_9_n_0 ));
  (* HLUTNM = "lutpair14" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \interim[15]_i_2 
       (.I0(\interim_reg[31]_1 [14]),
        .I1(\interim_reg[31]_0 [14]),
        .I2(\interim_reg[31]_2 [14]),
        .O(\interim[15]_i_2_n_0 ));
  (* HLUTNM = "lutpair13" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \interim[15]_i_3 
       (.I0(\interim_reg[31]_1 [13]),
        .I1(\interim_reg[31]_0 [13]),
        .I2(\interim_reg[31]_2 [13]),
        .O(\interim[15]_i_3_n_0 ));
  (* HLUTNM = "lutpair12" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \interim[15]_i_4 
       (.I0(\interim_reg[31]_1 [12]),
        .I1(\interim_reg[31]_0 [12]),
        .I2(\interim_reg[31]_2 [12]),
        .O(\interim[15]_i_4_n_0 ));
  (* HLUTNM = "lutpair11" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \interim[15]_i_5 
       (.I0(\interim_reg[31]_1 [11]),
        .I1(\interim_reg[31]_0 [11]),
        .I2(\interim_reg[31]_2 [11]),
        .O(\interim[15]_i_5_n_0 ));
  (* HLUTNM = "lutpair15" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \interim[15]_i_6 
       (.I0(\interim_reg[31]_1 [15]),
        .I1(\interim_reg[31]_0 [15]),
        .I2(\interim_reg[31]_2 [15]),
        .I3(\interim[15]_i_2_n_0 ),
        .O(\interim[15]_i_6_n_0 ));
  (* HLUTNM = "lutpair14" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \interim[15]_i_7 
       (.I0(\interim_reg[31]_1 [14]),
        .I1(\interim_reg[31]_0 [14]),
        .I2(\interim_reg[31]_2 [14]),
        .I3(\interim[15]_i_3_n_0 ),
        .O(\interim[15]_i_7_n_0 ));
  (* HLUTNM = "lutpair13" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \interim[15]_i_8 
       (.I0(\interim_reg[31]_1 [13]),
        .I1(\interim_reg[31]_0 [13]),
        .I2(\interim_reg[31]_2 [13]),
        .I3(\interim[15]_i_4_n_0 ),
        .O(\interim[15]_i_8_n_0 ));
  (* HLUTNM = "lutpair12" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \interim[15]_i_9 
       (.I0(\interim_reg[31]_1 [12]),
        .I1(\interim_reg[31]_0 [12]),
        .I2(\interim_reg[31]_2 [12]),
        .I3(\interim[15]_i_5_n_0 ),
        .O(\interim[15]_i_9_n_0 ));
  (* HLUTNM = "lutpair18" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \interim[19]_i_2 
       (.I0(\interim_reg[31]_1 [18]),
        .I1(\interim_reg[31]_0 [18]),
        .I2(\interim_reg[31]_2 [18]),
        .O(\interim[19]_i_2_n_0 ));
  (* HLUTNM = "lutpair17" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \interim[19]_i_3 
       (.I0(\interim_reg[31]_1 [17]),
        .I1(\interim_reg[31]_0 [17]),
        .I2(\interim_reg[31]_2 [17]),
        .O(\interim[19]_i_3_n_0 ));
  (* HLUTNM = "lutpair16" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \interim[19]_i_4 
       (.I0(\interim_reg[31]_1 [16]),
        .I1(\interim_reg[31]_0 [16]),
        .I2(\interim_reg[31]_2 [16]),
        .O(\interim[19]_i_4_n_0 ));
  (* HLUTNM = "lutpair15" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \interim[19]_i_5 
       (.I0(\interim_reg[31]_1 [15]),
        .I1(\interim_reg[31]_0 [15]),
        .I2(\interim_reg[31]_2 [15]),
        .O(\interim[19]_i_5_n_0 ));
  (* HLUTNM = "lutpair19" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \interim[19]_i_6 
       (.I0(\interim_reg[31]_1 [19]),
        .I1(\interim_reg[31]_0 [19]),
        .I2(\interim_reg[31]_2 [19]),
        .I3(\interim[19]_i_2_n_0 ),
        .O(\interim[19]_i_6_n_0 ));
  (* HLUTNM = "lutpair18" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \interim[19]_i_7 
       (.I0(\interim_reg[31]_1 [18]),
        .I1(\interim_reg[31]_0 [18]),
        .I2(\interim_reg[31]_2 [18]),
        .I3(\interim[19]_i_3_n_0 ),
        .O(\interim[19]_i_7_n_0 ));
  (* HLUTNM = "lutpair17" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \interim[19]_i_8 
       (.I0(\interim_reg[31]_1 [17]),
        .I1(\interim_reg[31]_0 [17]),
        .I2(\interim_reg[31]_2 [17]),
        .I3(\interim[19]_i_4_n_0 ),
        .O(\interim[19]_i_8_n_0 ));
  (* HLUTNM = "lutpair16" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \interim[19]_i_9 
       (.I0(\interim_reg[31]_1 [16]),
        .I1(\interim_reg[31]_0 [16]),
        .I2(\interim_reg[31]_2 [16]),
        .I3(\interim[19]_i_5_n_0 ),
        .O(\interim[19]_i_9_n_0 ));
  (* HLUTNM = "lutpair22" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \interim[23]_i_2 
       (.I0(\interim_reg[31]_1 [22]),
        .I1(\interim_reg[31]_0 [22]),
        .I2(\interim_reg[31]_2 [22]),
        .O(\interim[23]_i_2_n_0 ));
  (* HLUTNM = "lutpair21" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \interim[23]_i_3 
       (.I0(\interim_reg[31]_1 [21]),
        .I1(\interim_reg[31]_0 [21]),
        .I2(\interim_reg[31]_2 [21]),
        .O(\interim[23]_i_3_n_0 ));
  (* HLUTNM = "lutpair20" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \interim[23]_i_4 
       (.I0(\interim_reg[31]_1 [20]),
        .I1(\interim_reg[31]_0 [20]),
        .I2(\interim_reg[31]_2 [20]),
        .O(\interim[23]_i_4_n_0 ));
  (* HLUTNM = "lutpair19" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \interim[23]_i_5 
       (.I0(\interim_reg[31]_1 [19]),
        .I1(\interim_reg[31]_0 [19]),
        .I2(\interim_reg[31]_2 [19]),
        .O(\interim[23]_i_5_n_0 ));
  (* HLUTNM = "lutpair23" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \interim[23]_i_6 
       (.I0(\interim_reg[31]_1 [23]),
        .I1(\interim_reg[31]_0 [23]),
        .I2(\interim_reg[31]_2 [23]),
        .I3(\interim[23]_i_2_n_0 ),
        .O(\interim[23]_i_6_n_0 ));
  (* HLUTNM = "lutpair22" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \interim[23]_i_7 
       (.I0(\interim_reg[31]_1 [22]),
        .I1(\interim_reg[31]_0 [22]),
        .I2(\interim_reg[31]_2 [22]),
        .I3(\interim[23]_i_3_n_0 ),
        .O(\interim[23]_i_7_n_0 ));
  (* HLUTNM = "lutpair21" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \interim[23]_i_8 
       (.I0(\interim_reg[31]_1 [21]),
        .I1(\interim_reg[31]_0 [21]),
        .I2(\interim_reg[31]_2 [21]),
        .I3(\interim[23]_i_4_n_0 ),
        .O(\interim[23]_i_8_n_0 ));
  (* HLUTNM = "lutpair20" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \interim[23]_i_9 
       (.I0(\interim_reg[31]_1 [20]),
        .I1(\interim_reg[31]_0 [20]),
        .I2(\interim_reg[31]_2 [20]),
        .I3(\interim[23]_i_5_n_0 ),
        .O(\interim[23]_i_9_n_0 ));
  (* HLUTNM = "lutpair26" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \interim[27]_i_2 
       (.I0(\interim_reg[31]_1 [26]),
        .I1(\interim_reg[31]_0 [26]),
        .I2(\interim_reg[31]_2 [26]),
        .O(\interim[27]_i_2_n_0 ));
  (* HLUTNM = "lutpair25" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \interim[27]_i_3 
       (.I0(\interim_reg[31]_1 [25]),
        .I1(\interim_reg[31]_0 [25]),
        .I2(\interim_reg[31]_2 [25]),
        .O(\interim[27]_i_3_n_0 ));
  (* HLUTNM = "lutpair24" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \interim[27]_i_4 
       (.I0(\interim_reg[31]_1 [24]),
        .I1(\interim_reg[31]_0 [24]),
        .I2(\interim_reg[31]_2 [24]),
        .O(\interim[27]_i_4_n_0 ));
  (* HLUTNM = "lutpair23" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \interim[27]_i_5 
       (.I0(\interim_reg[31]_1 [23]),
        .I1(\interim_reg[31]_0 [23]),
        .I2(\interim_reg[31]_2 [23]),
        .O(\interim[27]_i_5_n_0 ));
  (* HLUTNM = "lutpair27" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \interim[27]_i_6 
       (.I0(\interim_reg[31]_1 [27]),
        .I1(\interim_reg[31]_0 [27]),
        .I2(\interim_reg[31]_2 [27]),
        .I3(\interim[27]_i_2_n_0 ),
        .O(\interim[27]_i_6_n_0 ));
  (* HLUTNM = "lutpair26" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \interim[27]_i_7 
       (.I0(\interim_reg[31]_1 [26]),
        .I1(\interim_reg[31]_0 [26]),
        .I2(\interim_reg[31]_2 [26]),
        .I3(\interim[27]_i_3_n_0 ),
        .O(\interim[27]_i_7_n_0 ));
  (* HLUTNM = "lutpair25" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \interim[27]_i_8 
       (.I0(\interim_reg[31]_1 [25]),
        .I1(\interim_reg[31]_0 [25]),
        .I2(\interim_reg[31]_2 [25]),
        .I3(\interim[27]_i_4_n_0 ),
        .O(\interim[27]_i_8_n_0 ));
  (* HLUTNM = "lutpair24" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \interim[27]_i_9 
       (.I0(\interim_reg[31]_1 [24]),
        .I1(\interim_reg[31]_0 [24]),
        .I2(\interim_reg[31]_2 [24]),
        .I3(\interim[27]_i_5_n_0 ),
        .O(\interim[27]_i_9_n_0 ));
  (* HLUTNM = "lutpair29" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \interim[31]_i_2 
       (.I0(\interim_reg[31]_1 [29]),
        .I1(\interim_reg[31]_0 [29]),
        .I2(\interim_reg[31]_2 [29]),
        .O(\interim[31]_i_2_n_0 ));
  (* HLUTNM = "lutpair28" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \interim[31]_i_3 
       (.I0(\interim_reg[31]_1 [28]),
        .I1(\interim_reg[31]_0 [28]),
        .I2(\interim_reg[31]_2 [28]),
        .O(\interim[31]_i_3_n_0 ));
  (* HLUTNM = "lutpair27" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \interim[31]_i_4 
       (.I0(\interim_reg[31]_1 [27]),
        .I1(\interim_reg[31]_0 [27]),
        .I2(\interim_reg[31]_2 [27]),
        .O(\interim[31]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \interim[31]_i_5 
       (.I0(\interim_reg[31]_2 [30]),
        .I1(\interim_reg[31]_0 [30]),
        .I2(\interim_reg[31]_1 [30]),
        .I3(\interim_reg[31]_0 [31]),
        .I4(\interim_reg[31]_1 [31]),
        .I5(\interim_reg[31]_2 [31]),
        .O(\interim[31]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \interim[31]_i_6 
       (.I0(\interim[31]_i_2_n_0 ),
        .I1(\interim_reg[31]_0 [30]),
        .I2(\interim_reg[31]_1 [30]),
        .I3(\interim_reg[31]_2 [30]),
        .O(\interim[31]_i_6_n_0 ));
  (* HLUTNM = "lutpair29" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \interim[31]_i_7 
       (.I0(\interim_reg[31]_1 [29]),
        .I1(\interim_reg[31]_0 [29]),
        .I2(\interim_reg[31]_2 [29]),
        .I3(\interim[31]_i_3_n_0 ),
        .O(\interim[31]_i_7_n_0 ));
  (* HLUTNM = "lutpair28" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \interim[31]_i_8 
       (.I0(\interim_reg[31]_1 [28]),
        .I1(\interim_reg[31]_0 [28]),
        .I2(\interim_reg[31]_2 [28]),
        .I3(\interim[31]_i_4_n_0 ),
        .O(\interim[31]_i_8_n_0 ));
  (* HLUTNM = "lutpair2" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \interim[3]_i_2 
       (.I0(\interim_reg[31]_1 [2]),
        .I1(\interim_reg[31]_0 [2]),
        .I2(\interim_reg[31]_2 [2]),
        .O(\interim[3]_i_2_n_0 ));
  (* HLUTNM = "lutpair1" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \interim[3]_i_3 
       (.I0(\interim_reg[31]_1 [1]),
        .I1(\interim_reg[31]_0 [1]),
        .I2(\interim_reg[31]_2 [1]),
        .O(\interim[3]_i_3_n_0 ));
  (* HLUTNM = "lutpair0" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \interim[3]_i_4 
       (.I0(\interim_reg[31]_1 [0]),
        .I1(\interim_reg[31]_0 [0]),
        .I2(\interim_reg[31]_2 [0]),
        .O(\interim[3]_i_4_n_0 ));
  (* HLUTNM = "lutpair3" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \interim[3]_i_5 
       (.I0(\interim_reg[31]_1 [3]),
        .I1(\interim_reg[31]_0 [3]),
        .I2(\interim_reg[31]_2 [3]),
        .I3(\interim[3]_i_2_n_0 ),
        .O(\interim[3]_i_5_n_0 ));
  (* HLUTNM = "lutpair2" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \interim[3]_i_6 
       (.I0(\interim_reg[31]_1 [2]),
        .I1(\interim_reg[31]_0 [2]),
        .I2(\interim_reg[31]_2 [2]),
        .I3(\interim[3]_i_3_n_0 ),
        .O(\interim[3]_i_6_n_0 ));
  (* HLUTNM = "lutpair1" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \interim[3]_i_7 
       (.I0(\interim_reg[31]_1 [1]),
        .I1(\interim_reg[31]_0 [1]),
        .I2(\interim_reg[31]_2 [1]),
        .I3(\interim[3]_i_4_n_0 ),
        .O(\interim[3]_i_7_n_0 ));
  (* HLUTNM = "lutpair0" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \interim[3]_i_8 
       (.I0(\interim_reg[31]_1 [0]),
        .I1(\interim_reg[31]_0 [0]),
        .I2(\interim_reg[31]_2 [0]),
        .O(\interim[3]_i_8_n_0 ));
  (* HLUTNM = "lutpair6" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \interim[7]_i_2 
       (.I0(\interim_reg[31]_1 [6]),
        .I1(\interim_reg[31]_0 [6]),
        .I2(\interim_reg[31]_2 [6]),
        .O(\interim[7]_i_2_n_0 ));
  (* HLUTNM = "lutpair5" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \interim[7]_i_3 
       (.I0(\interim_reg[31]_1 [5]),
        .I1(\interim_reg[31]_0 [5]),
        .I2(\interim_reg[31]_2 [5]),
        .O(\interim[7]_i_3_n_0 ));
  (* HLUTNM = "lutpair4" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \interim[7]_i_4 
       (.I0(\interim_reg[31]_1 [4]),
        .I1(\interim_reg[31]_0 [4]),
        .I2(\interim_reg[31]_2 [4]),
        .O(\interim[7]_i_4_n_0 ));
  (* HLUTNM = "lutpair3" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \interim[7]_i_5 
       (.I0(\interim_reg[31]_1 [3]),
        .I1(\interim_reg[31]_0 [3]),
        .I2(\interim_reg[31]_2 [3]),
        .O(\interim[7]_i_5_n_0 ));
  (* HLUTNM = "lutpair7" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \interim[7]_i_6 
       (.I0(\interim_reg[31]_1 [7]),
        .I1(\interim_reg[31]_0 [7]),
        .I2(\interim_reg[31]_2 [7]),
        .I3(\interim[7]_i_2_n_0 ),
        .O(\interim[7]_i_6_n_0 ));
  (* HLUTNM = "lutpair6" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \interim[7]_i_7 
       (.I0(\interim_reg[31]_1 [6]),
        .I1(\interim_reg[31]_0 [6]),
        .I2(\interim_reg[31]_2 [6]),
        .I3(\interim[7]_i_3_n_0 ),
        .O(\interim[7]_i_7_n_0 ));
  (* HLUTNM = "lutpair5" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \interim[7]_i_8 
       (.I0(\interim_reg[31]_1 [5]),
        .I1(\interim_reg[31]_0 [5]),
        .I2(\interim_reg[31]_2 [5]),
        .I3(\interim[7]_i_4_n_0 ),
        .O(\interim[7]_i_8_n_0 ));
  (* HLUTNM = "lutpair4" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \interim[7]_i_9 
       (.I0(\interim_reg[31]_1 [4]),
        .I1(\interim_reg[31]_0 [4]),
        .I2(\interim_reg[31]_2 [4]),
        .I3(\interim[7]_i_5_n_0 ),
        .O(\interim[7]_i_9_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \interim_reg[0] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\interim_reg[3]_i_1_n_7 ),
        .Q(interim[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \interim_reg[10] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\interim_reg[11]_i_1_n_5 ),
        .Q(interim[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \interim_reg[11] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\interim_reg[11]_i_1_n_4 ),
        .Q(interim[11]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \interim_reg[11]_i_1 
       (.CI(\interim_reg[7]_i_1_n_0 ),
        .CO({\interim_reg[11]_i_1_n_0 ,\interim_reg[11]_i_1_n_1 ,\interim_reg[11]_i_1_n_2 ,\interim_reg[11]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\interim[11]_i_2_n_0 ,\interim[11]_i_3_n_0 ,\interim[11]_i_4_n_0 ,\interim[11]_i_5_n_0 }),
        .O({\interim_reg[11]_i_1_n_4 ,\interim_reg[11]_i_1_n_5 ,\interim_reg[11]_i_1_n_6 ,\interim_reg[11]_i_1_n_7 }),
        .S({\interim[11]_i_6_n_0 ,\interim[11]_i_7_n_0 ,\interim[11]_i_8_n_0 ,\interim[11]_i_9_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \interim_reg[12] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\interim_reg[15]_i_1_n_7 ),
        .Q(interim[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \interim_reg[13] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\interim_reg[15]_i_1_n_6 ),
        .Q(interim[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \interim_reg[14] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\interim_reg[15]_i_1_n_5 ),
        .Q(interim[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \interim_reg[15] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\interim_reg[15]_i_1_n_4 ),
        .Q(interim[15]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \interim_reg[15]_i_1 
       (.CI(\interim_reg[11]_i_1_n_0 ),
        .CO({\interim_reg[15]_i_1_n_0 ,\interim_reg[15]_i_1_n_1 ,\interim_reg[15]_i_1_n_2 ,\interim_reg[15]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\interim[15]_i_2_n_0 ,\interim[15]_i_3_n_0 ,\interim[15]_i_4_n_0 ,\interim[15]_i_5_n_0 }),
        .O({\interim_reg[15]_i_1_n_4 ,\interim_reg[15]_i_1_n_5 ,\interim_reg[15]_i_1_n_6 ,\interim_reg[15]_i_1_n_7 }),
        .S({\interim[15]_i_6_n_0 ,\interim[15]_i_7_n_0 ,\interim[15]_i_8_n_0 ,\interim[15]_i_9_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \interim_reg[16] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\interim_reg[19]_i_1_n_7 ),
        .Q(interim[16]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \interim_reg[17] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\interim_reg[19]_i_1_n_6 ),
        .Q(interim[17]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \interim_reg[18] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\interim_reg[19]_i_1_n_5 ),
        .Q(interim[18]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \interim_reg[19] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\interim_reg[19]_i_1_n_4 ),
        .Q(interim[19]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \interim_reg[19]_i_1 
       (.CI(\interim_reg[15]_i_1_n_0 ),
        .CO({\interim_reg[19]_i_1_n_0 ,\interim_reg[19]_i_1_n_1 ,\interim_reg[19]_i_1_n_2 ,\interim_reg[19]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\interim[19]_i_2_n_0 ,\interim[19]_i_3_n_0 ,\interim[19]_i_4_n_0 ,\interim[19]_i_5_n_0 }),
        .O({\interim_reg[19]_i_1_n_4 ,\interim_reg[19]_i_1_n_5 ,\interim_reg[19]_i_1_n_6 ,\interim_reg[19]_i_1_n_7 }),
        .S({\interim[19]_i_6_n_0 ,\interim[19]_i_7_n_0 ,\interim[19]_i_8_n_0 ,\interim[19]_i_9_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \interim_reg[1] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\interim_reg[3]_i_1_n_6 ),
        .Q(interim[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \interim_reg[20] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\interim_reg[23]_i_1_n_7 ),
        .Q(interim[20]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \interim_reg[21] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\interim_reg[23]_i_1_n_6 ),
        .Q(interim[21]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \interim_reg[22] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\interim_reg[23]_i_1_n_5 ),
        .Q(interim[22]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \interim_reg[23] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\interim_reg[23]_i_1_n_4 ),
        .Q(interim[23]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \interim_reg[23]_i_1 
       (.CI(\interim_reg[19]_i_1_n_0 ),
        .CO({\interim_reg[23]_i_1_n_0 ,\interim_reg[23]_i_1_n_1 ,\interim_reg[23]_i_1_n_2 ,\interim_reg[23]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\interim[23]_i_2_n_0 ,\interim[23]_i_3_n_0 ,\interim[23]_i_4_n_0 ,\interim[23]_i_5_n_0 }),
        .O({\interim_reg[23]_i_1_n_4 ,\interim_reg[23]_i_1_n_5 ,\interim_reg[23]_i_1_n_6 ,\interim_reg[23]_i_1_n_7 }),
        .S({\interim[23]_i_6_n_0 ,\interim[23]_i_7_n_0 ,\interim[23]_i_8_n_0 ,\interim[23]_i_9_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \interim_reg[24] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\interim_reg[27]_i_1_n_7 ),
        .Q(interim[24]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \interim_reg[25] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\interim_reg[27]_i_1_n_6 ),
        .Q(interim[25]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \interim_reg[26] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\interim_reg[27]_i_1_n_5 ),
        .Q(interim[26]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \interim_reg[27] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\interim_reg[27]_i_1_n_4 ),
        .Q(interim[27]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \interim_reg[27]_i_1 
       (.CI(\interim_reg[23]_i_1_n_0 ),
        .CO({\interim_reg[27]_i_1_n_0 ,\interim_reg[27]_i_1_n_1 ,\interim_reg[27]_i_1_n_2 ,\interim_reg[27]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\interim[27]_i_2_n_0 ,\interim[27]_i_3_n_0 ,\interim[27]_i_4_n_0 ,\interim[27]_i_5_n_0 }),
        .O({\interim_reg[27]_i_1_n_4 ,\interim_reg[27]_i_1_n_5 ,\interim_reg[27]_i_1_n_6 ,\interim_reg[27]_i_1_n_7 }),
        .S({\interim[27]_i_6_n_0 ,\interim[27]_i_7_n_0 ,\interim[27]_i_8_n_0 ,\interim[27]_i_9_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \interim_reg[28] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\interim_reg[31]_i_1_n_7 ),
        .Q(interim[28]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \interim_reg[29] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\interim_reg[31]_i_1_n_6 ),
        .Q(interim[29]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \interim_reg[2] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\interim_reg[3]_i_1_n_5 ),
        .Q(interim[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \interim_reg[30] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\interim_reg[31]_i_1_n_5 ),
        .Q(interim[30]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \interim_reg[31] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\interim_reg[31]_i_1_n_4 ),
        .Q(interim[31]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \interim_reg[31]_i_1 
       (.CI(\interim_reg[27]_i_1_n_0 ),
        .CO({\NLW_interim_reg[31]_i_1_CO_UNCONNECTED [3],\interim_reg[31]_i_1_n_1 ,\interim_reg[31]_i_1_n_2 ,\interim_reg[31]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,\interim[31]_i_2_n_0 ,\interim[31]_i_3_n_0 ,\interim[31]_i_4_n_0 }),
        .O({\interim_reg[31]_i_1_n_4 ,\interim_reg[31]_i_1_n_5 ,\interim_reg[31]_i_1_n_6 ,\interim_reg[31]_i_1_n_7 }),
        .S({\interim[31]_i_5_n_0 ,\interim[31]_i_6_n_0 ,\interim[31]_i_7_n_0 ,\interim[31]_i_8_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \interim_reg[3] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\interim_reg[3]_i_1_n_4 ),
        .Q(interim[3]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \interim_reg[3]_i_1 
       (.CI(1'b0),
        .CO({\interim_reg[3]_i_1_n_0 ,\interim_reg[3]_i_1_n_1 ,\interim_reg[3]_i_1_n_2 ,\interim_reg[3]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\interim[3]_i_2_n_0 ,\interim[3]_i_3_n_0 ,\interim[3]_i_4_n_0 ,1'b0}),
        .O({\interim_reg[3]_i_1_n_4 ,\interim_reg[3]_i_1_n_5 ,\interim_reg[3]_i_1_n_6 ,\interim_reg[3]_i_1_n_7 }),
        .S({\interim[3]_i_5_n_0 ,\interim[3]_i_6_n_0 ,\interim[3]_i_7_n_0 ,\interim[3]_i_8_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \interim_reg[4] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\interim_reg[7]_i_1_n_7 ),
        .Q(interim[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \interim_reg[5] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\interim_reg[7]_i_1_n_6 ),
        .Q(interim[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \interim_reg[6] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\interim_reg[7]_i_1_n_5 ),
        .Q(interim[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \interim_reg[7] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\interim_reg[7]_i_1_n_4 ),
        .Q(interim[7]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \interim_reg[7]_i_1 
       (.CI(\interim_reg[3]_i_1_n_0 ),
        .CO({\interim_reg[7]_i_1_n_0 ,\interim_reg[7]_i_1_n_1 ,\interim_reg[7]_i_1_n_2 ,\interim_reg[7]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\interim[7]_i_2_n_0 ,\interim[7]_i_3_n_0 ,\interim[7]_i_4_n_0 ,\interim[7]_i_5_n_0 }),
        .O({\interim_reg[7]_i_1_n_4 ,\interim_reg[7]_i_1_n_5 ,\interim_reg[7]_i_1_n_6 ,\interim_reg[7]_i_1_n_7 }),
        .S({\interim[7]_i_6_n_0 ,\interim[7]_i_7_n_0 ,\interim[7]_i_8_n_0 ,\interim[7]_i_9_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \interim_reg[8] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\interim_reg[11]_i_1_n_7 ),
        .Q(interim[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \interim_reg[9] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\interim_reg[11]_i_1_n_6 ),
        .Q(interim[9]),
        .R(1'b0));
  LUT4 #(
    .INIT(16'hEEE8)) 
    nv_flag_i_1
       (.I0(new_velocity_available_0),
        .I1(ps_ready_0),
        .I2(\velocity1_inferred__0/i__carry__2_n_0 ),
        .I3(velocity1_carry__2_n_0),
        .O(nv_flag_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    nv_flag_reg
       (.C(sys_clk),
        .CE(1'b1),
        .D(nv_flag_i_1_n_0),
        .Q(new_velocity_available_0),
        .R(1'b0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 velocity1_carry
       (.CI(1'b0),
        .CO({velocity1_carry_n_0,velocity1_carry_n_1,velocity1_carry_n_2,velocity1_carry_n_3}),
        .CYINIT(1'b0),
        .DI({velocity1_carry_i_1_n_0,velocity2[5],velocity1_carry_i_2_n_0,velocity1_carry_i_3_n_0}),
        .O(NLW_velocity1_carry_O_UNCONNECTED[3:0]),
        .S({velocity1_carry_i_4_n_0,velocity1_carry_i_5_n_0,velocity1_carry_i_6_n_0,velocity1_carry_i_7_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 velocity1_carry__0
       (.CI(velocity1_carry_n_0),
        .CO({velocity1_carry__0_n_0,velocity1_carry__0_n_1,velocity1_carry__0_n_2,velocity1_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({velocity1_carry__0_i_1_n_0,velocity1_carry__0_i_2_n_0,velocity1_carry__0_i_3_n_0,velocity1_carry__0_i_4_n_0}),
        .O(NLW_velocity1_carry__0_O_UNCONNECTED[3:0]),
        .S({velocity1_carry__0_i_5_n_0,velocity1_carry__0_i_6_n_0,velocity1_carry__0_i_7_n_0,velocity1_carry__0_i_8_n_0}));
  LUT2 #(
    .INIT(4'hE)) 
    velocity1_carry__0_i_1
       (.I0(velocity2[14]),
        .I1(velocity2[15]),
        .O(velocity1_carry__0_i_1_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    velocity1_carry__0_i_2
       (.I0(velocity2[12]),
        .I1(velocity2[13]),
        .O(velocity1_carry__0_i_2_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    velocity1_carry__0_i_3
       (.I0(velocity2[10]),
        .I1(velocity2[11]),
        .O(velocity1_carry__0_i_3_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    velocity1_carry__0_i_4
       (.I0(velocity2[8]),
        .I1(velocity2[9]),
        .O(velocity1_carry__0_i_4_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    velocity1_carry__0_i_5
       (.I0(velocity2[14]),
        .I1(velocity2[15]),
        .O(velocity1_carry__0_i_5_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    velocity1_carry__0_i_6
       (.I0(velocity2[12]),
        .I1(velocity2[13]),
        .O(velocity1_carry__0_i_6_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    velocity1_carry__0_i_7
       (.I0(velocity2[10]),
        .I1(velocity2[11]),
        .O(velocity1_carry__0_i_7_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    velocity1_carry__0_i_8
       (.I0(velocity2[8]),
        .I1(velocity2[9]),
        .O(velocity1_carry__0_i_8_n_0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 velocity1_carry__1
       (.CI(velocity1_carry__0_n_0),
        .CO({velocity1_carry__1_n_0,velocity1_carry__1_n_1,velocity1_carry__1_n_2,velocity1_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({velocity1_carry__1_i_1_n_0,velocity1_carry__1_i_2_n_0,velocity1_carry__1_i_3_n_0,velocity1_carry__1_i_4_n_0}),
        .O(NLW_velocity1_carry__1_O_UNCONNECTED[3:0]),
        .S({velocity1_carry__1_i_5_n_0,velocity1_carry__1_i_6_n_0,velocity1_carry__1_i_7_n_0,velocity1_carry__1_i_8_n_0}));
  LUT2 #(
    .INIT(4'hE)) 
    velocity1_carry__1_i_1
       (.I0(velocity2[22]),
        .I1(velocity2[23]),
        .O(velocity1_carry__1_i_1_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    velocity1_carry__1_i_2
       (.I0(velocity2[20]),
        .I1(velocity2[21]),
        .O(velocity1_carry__1_i_2_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    velocity1_carry__1_i_3
       (.I0(velocity2[18]),
        .I1(velocity2[19]),
        .O(velocity1_carry__1_i_3_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    velocity1_carry__1_i_4
       (.I0(velocity2[16]),
        .I1(velocity2[17]),
        .O(velocity1_carry__1_i_4_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    velocity1_carry__1_i_5
       (.I0(velocity2[22]),
        .I1(velocity2[23]),
        .O(velocity1_carry__1_i_5_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    velocity1_carry__1_i_6
       (.I0(velocity2[20]),
        .I1(velocity2[21]),
        .O(velocity1_carry__1_i_6_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    velocity1_carry__1_i_7
       (.I0(velocity2[18]),
        .I1(velocity2[19]),
        .O(velocity1_carry__1_i_7_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    velocity1_carry__1_i_8
       (.I0(velocity2[16]),
        .I1(velocity2[17]),
        .O(velocity1_carry__1_i_8_n_0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 velocity1_carry__2
       (.CI(velocity1_carry__1_n_0),
        .CO({velocity1_carry__2_n_0,velocity1_carry__2_n_1,velocity1_carry__2_n_2,velocity1_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({velocity1_carry__2_i_1_n_0,velocity1_carry__2_i_2_n_0,velocity1_carry__2_i_3_n_0,velocity1_carry__2_i_4_n_0}),
        .O(NLW_velocity1_carry__2_O_UNCONNECTED[3:0]),
        .S({velocity1_carry__2_i_5_n_0,velocity1_carry__2_i_6_n_0,velocity1_carry__2_i_7_n_0,velocity1_carry__2_i_8_n_0}));
  LUT2 #(
    .INIT(4'h2)) 
    velocity1_carry__2_i_1
       (.I0(velocity2[30]),
        .I1(velocity2[31]),
        .O(velocity1_carry__2_i_1_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    velocity1_carry__2_i_2
       (.I0(velocity2[28]),
        .I1(velocity2[29]),
        .O(velocity1_carry__2_i_2_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    velocity1_carry__2_i_3
       (.I0(velocity2[26]),
        .I1(velocity2[27]),
        .O(velocity1_carry__2_i_3_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    velocity1_carry__2_i_4
       (.I0(velocity2[24]),
        .I1(velocity2[25]),
        .O(velocity1_carry__2_i_4_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    velocity1_carry__2_i_5
       (.I0(velocity2[30]),
        .I1(velocity2[31]),
        .O(velocity1_carry__2_i_5_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    velocity1_carry__2_i_6
       (.I0(velocity2[28]),
        .I1(velocity2[29]),
        .O(velocity1_carry__2_i_6_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    velocity1_carry__2_i_7
       (.I0(velocity2[26]),
        .I1(velocity2[27]),
        .O(velocity1_carry__2_i_7_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    velocity1_carry__2_i_8
       (.I0(velocity2[24]),
        .I1(velocity2[25]),
        .O(velocity1_carry__2_i_8_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    velocity1_carry_i_1
       (.I0(velocity2[6]),
        .I1(velocity2[7]),
        .O(velocity1_carry_i_1_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    velocity1_carry_i_2
       (.I0(velocity2[2]),
        .I1(velocity2[3]),
        .O(velocity1_carry_i_2_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    velocity1_carry_i_3
       (.I0(velocity2[0]),
        .I1(velocity2[1]),
        .O(velocity1_carry_i_3_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    velocity1_carry_i_4
       (.I0(velocity2[6]),
        .I1(velocity2[7]),
        .O(velocity1_carry_i_4_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    velocity1_carry_i_5
       (.I0(velocity2[4]),
        .I1(velocity2[5]),
        .O(velocity1_carry_i_5_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    velocity1_carry_i_6
       (.I0(velocity2[2]),
        .I1(velocity2[3]),
        .O(velocity1_carry_i_6_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    velocity1_carry_i_7
       (.I0(velocity2[0]),
        .I1(velocity2[1]),
        .O(velocity1_carry_i_7_n_0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \velocity1_inferred__0/i__carry 
       (.CI(1'b0),
        .CO({\velocity1_inferred__0/i__carry_n_0 ,\velocity1_inferred__0/i__carry_n_1 ,\velocity1_inferred__0/i__carry_n_2 ,\velocity1_inferred__0/i__carry_n_3 }),
        .CYINIT(1'b0),
        .DI({i__carry_i_1_n_0,\velocity2_inferred__0/i__carry__0_n_6 ,i__carry_i_2_n_0,i__carry_i_3_n_0}),
        .O(\NLW_velocity1_inferred__0/i__carry_O_UNCONNECTED [3:0]),
        .S({i__carry_i_4_n_0,i__carry_i_5_n_0,i__carry_i_6_n_0,i__carry_i_7_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \velocity1_inferred__0/i__carry__0 
       (.CI(\velocity1_inferred__0/i__carry_n_0 ),
        .CO({\velocity1_inferred__0/i__carry__0_n_0 ,\velocity1_inferred__0/i__carry__0_n_1 ,\velocity1_inferred__0/i__carry__0_n_2 ,\velocity1_inferred__0/i__carry__0_n_3 }),
        .CYINIT(1'b0),
        .DI({i__carry__0_i_1_n_0,i__carry__0_i_2_n_0,i__carry__0_i_3_n_0,i__carry__0_i_4_n_0}),
        .O(\NLW_velocity1_inferred__0/i__carry__0_O_UNCONNECTED [3:0]),
        .S({i__carry__0_i_5_n_0,i__carry__0_i_6_n_0,i__carry__0_i_7_n_0,i__carry__0_i_8_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \velocity1_inferred__0/i__carry__1 
       (.CI(\velocity1_inferred__0/i__carry__0_n_0 ),
        .CO({\velocity1_inferred__0/i__carry__1_n_0 ,\velocity1_inferred__0/i__carry__1_n_1 ,\velocity1_inferred__0/i__carry__1_n_2 ,\velocity1_inferred__0/i__carry__1_n_3 }),
        .CYINIT(1'b0),
        .DI({i__carry__1_i_1_n_0,i__carry__1_i_2_n_0,i__carry__1_i_3_n_0,i__carry__1_i_4_n_0}),
        .O(\NLW_velocity1_inferred__0/i__carry__1_O_UNCONNECTED [3:0]),
        .S({i__carry__1_i_5_n_0,i__carry__1_i_6_n_0,i__carry__1_i_7_n_0,i__carry__1_i_8_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \velocity1_inferred__0/i__carry__2 
       (.CI(\velocity1_inferred__0/i__carry__1_n_0 ),
        .CO({\velocity1_inferred__0/i__carry__2_n_0 ,\velocity1_inferred__0/i__carry__2_n_1 ,\velocity1_inferred__0/i__carry__2_n_2 ,\velocity1_inferred__0/i__carry__2_n_3 }),
        .CYINIT(1'b0),
        .DI({i__carry__2_i_1_n_0,i__carry__2_i_2_n_0,i__carry__2_i_3_n_0,i__carry__2_i_4_n_0}),
        .O(\NLW_velocity1_inferred__0/i__carry__2_O_UNCONNECTED [3:0]),
        .S({i__carry__2_i_5_n_0,i__carry__2_i_6_n_0,i__carry__2_i_7_n_0,i__carry__2_i_8_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 velocity2_carry
       (.CI(1'b0),
        .CO({velocity2_carry_n_0,velocity2_carry_n_1,velocity2_carry_n_2,velocity2_carry_n_3}),
        .CYINIT(1'b1),
        .DI(interim[3:0]),
        .O(velocity2[3:0]),
        .S({velocity2_carry_i_1_n_0,velocity2_carry_i_2_n_0,velocity2_carry_i_3_n_0,velocity2_carry_i_4_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 velocity2_carry__0
       (.CI(velocity2_carry_n_0),
        .CO({velocity2_carry__0_n_0,velocity2_carry__0_n_1,velocity2_carry__0_n_2,velocity2_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI(interim[7:4]),
        .O(velocity2[7:4]),
        .S({velocity2_carry__0_i_1_n_0,velocity2_carry__0_i_2_n_0,velocity2_carry__0_i_3_n_0,velocity2_carry__0_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    velocity2_carry__0_i_1
       (.I0(interim[7]),
        .I1(Q[7]),
        .O(velocity2_carry__0_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    velocity2_carry__0_i_2
       (.I0(interim[6]),
        .I1(Q[6]),
        .O(velocity2_carry__0_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    velocity2_carry__0_i_3
       (.I0(interim[5]),
        .I1(Q[5]),
        .O(velocity2_carry__0_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    velocity2_carry__0_i_4
       (.I0(interim[4]),
        .I1(Q[4]),
        .O(velocity2_carry__0_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 velocity2_carry__1
       (.CI(velocity2_carry__0_n_0),
        .CO({velocity2_carry__1_n_0,velocity2_carry__1_n_1,velocity2_carry__1_n_2,velocity2_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI(interim[11:8]),
        .O(velocity2[11:8]),
        .S({velocity2_carry__1_i_1_n_0,velocity2_carry__1_i_2_n_0,velocity2_carry__1_i_3_n_0,velocity2_carry__1_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    velocity2_carry__1_i_1
       (.I0(interim[11]),
        .I1(Q[11]),
        .O(velocity2_carry__1_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    velocity2_carry__1_i_2
       (.I0(interim[10]),
        .I1(Q[10]),
        .O(velocity2_carry__1_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    velocity2_carry__1_i_3
       (.I0(interim[9]),
        .I1(Q[9]),
        .O(velocity2_carry__1_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    velocity2_carry__1_i_4
       (.I0(interim[8]),
        .I1(Q[8]),
        .O(velocity2_carry__1_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 velocity2_carry__2
       (.CI(velocity2_carry__1_n_0),
        .CO({velocity2_carry__2_n_0,velocity2_carry__2_n_1,velocity2_carry__2_n_2,velocity2_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI(interim[15:12]),
        .O(velocity2[15:12]),
        .S({velocity2_carry__2_i_1_n_0,velocity2_carry__2_i_2_n_0,velocity2_carry__2_i_3_n_0,velocity2_carry__2_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    velocity2_carry__2_i_1
       (.I0(interim[15]),
        .I1(Q[15]),
        .O(velocity2_carry__2_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    velocity2_carry__2_i_2
       (.I0(interim[14]),
        .I1(Q[14]),
        .O(velocity2_carry__2_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    velocity2_carry__2_i_3
       (.I0(interim[13]),
        .I1(Q[13]),
        .O(velocity2_carry__2_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    velocity2_carry__2_i_4
       (.I0(interim[12]),
        .I1(Q[12]),
        .O(velocity2_carry__2_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 velocity2_carry__3
       (.CI(velocity2_carry__2_n_0),
        .CO({velocity2_carry__3_n_0,velocity2_carry__3_n_1,velocity2_carry__3_n_2,velocity2_carry__3_n_3}),
        .CYINIT(1'b0),
        .DI(interim[19:16]),
        .O(velocity2[19:16]),
        .S({velocity2_carry__3_i_1_n_0,velocity2_carry__3_i_2_n_0,velocity2_carry__3_i_3_n_0,velocity2_carry__3_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    velocity2_carry__3_i_1
       (.I0(interim[19]),
        .I1(Q[19]),
        .O(velocity2_carry__3_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    velocity2_carry__3_i_2
       (.I0(interim[18]),
        .I1(Q[18]),
        .O(velocity2_carry__3_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    velocity2_carry__3_i_3
       (.I0(interim[17]),
        .I1(Q[17]),
        .O(velocity2_carry__3_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    velocity2_carry__3_i_4
       (.I0(interim[16]),
        .I1(Q[16]),
        .O(velocity2_carry__3_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 velocity2_carry__4
       (.CI(velocity2_carry__3_n_0),
        .CO({velocity2_carry__4_n_0,velocity2_carry__4_n_1,velocity2_carry__4_n_2,velocity2_carry__4_n_3}),
        .CYINIT(1'b0),
        .DI(interim[23:20]),
        .O(velocity2[23:20]),
        .S({velocity2_carry__4_i_1_n_0,velocity2_carry__4_i_2_n_0,velocity2_carry__4_i_3_n_0,velocity2_carry__4_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    velocity2_carry__4_i_1
       (.I0(interim[23]),
        .I1(Q[23]),
        .O(velocity2_carry__4_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    velocity2_carry__4_i_2
       (.I0(interim[22]),
        .I1(Q[22]),
        .O(velocity2_carry__4_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    velocity2_carry__4_i_3
       (.I0(interim[21]),
        .I1(Q[21]),
        .O(velocity2_carry__4_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    velocity2_carry__4_i_4
       (.I0(interim[20]),
        .I1(Q[20]),
        .O(velocity2_carry__4_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 velocity2_carry__5
       (.CI(velocity2_carry__4_n_0),
        .CO({velocity2_carry__5_n_0,velocity2_carry__5_n_1,velocity2_carry__5_n_2,velocity2_carry__5_n_3}),
        .CYINIT(1'b0),
        .DI(interim[27:24]),
        .O(velocity2[27:24]),
        .S({velocity2_carry__5_i_1_n_0,velocity2_carry__5_i_2_n_0,velocity2_carry__5_i_3_n_0,velocity2_carry__5_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    velocity2_carry__5_i_1
       (.I0(interim[27]),
        .I1(Q[27]),
        .O(velocity2_carry__5_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    velocity2_carry__5_i_2
       (.I0(interim[26]),
        .I1(Q[26]),
        .O(velocity2_carry__5_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    velocity2_carry__5_i_3
       (.I0(interim[25]),
        .I1(Q[25]),
        .O(velocity2_carry__5_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    velocity2_carry__5_i_4
       (.I0(interim[24]),
        .I1(Q[24]),
        .O(velocity2_carry__5_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 velocity2_carry__6
       (.CI(velocity2_carry__5_n_0),
        .CO({NLW_velocity2_carry__6_CO_UNCONNECTED[3],velocity2_carry__6_n_1,velocity2_carry__6_n_2,velocity2_carry__6_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,interim[30:28]}),
        .O(velocity2[31:28]),
        .S({velocity2_carry__6_i_1_n_0,velocity2_carry__6_i_2_n_0,velocity2_carry__6_i_3_n_0,velocity2_carry__6_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    velocity2_carry__6_i_1
       (.I0(interim[31]),
        .I1(Q[31]),
        .O(velocity2_carry__6_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    velocity2_carry__6_i_2
       (.I0(interim[30]),
        .I1(Q[30]),
        .O(velocity2_carry__6_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    velocity2_carry__6_i_3
       (.I0(interim[29]),
        .I1(Q[29]),
        .O(velocity2_carry__6_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    velocity2_carry__6_i_4
       (.I0(interim[28]),
        .I1(Q[28]),
        .O(velocity2_carry__6_i_4_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    velocity2_carry_i_1
       (.I0(interim[3]),
        .I1(Q[3]),
        .O(velocity2_carry_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    velocity2_carry_i_2
       (.I0(interim[2]),
        .I1(Q[2]),
        .O(velocity2_carry_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    velocity2_carry_i_3
       (.I0(interim[1]),
        .I1(Q[1]),
        .O(velocity2_carry_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    velocity2_carry_i_4
       (.I0(interim[0]),
        .I1(Q[0]),
        .O(velocity2_carry_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \velocity2_inferred__0/i__carry 
       (.CI(1'b0),
        .CO({\velocity2_inferred__0/i__carry_n_0 ,\velocity2_inferred__0/i__carry_n_1 ,\velocity2_inferred__0/i__carry_n_2 ,\velocity2_inferred__0/i__carry_n_3 }),
        .CYINIT(1'b1),
        .DI(Q[3:0]),
        .O({\velocity2_inferred__0/i__carry_n_4 ,\velocity2_inferred__0/i__carry_n_5 ,\velocity2_inferred__0/i__carry_n_6 ,\velocity2_inferred__0/i__carry_n_7 }),
        .S({i__carry_i_1__0_n_0,i__carry_i_2__0_n_0,i__carry_i_3__0_n_0,i__carry_i_4__0_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \velocity2_inferred__0/i__carry__0 
       (.CI(\velocity2_inferred__0/i__carry_n_0 ),
        .CO({\velocity2_inferred__0/i__carry__0_n_0 ,\velocity2_inferred__0/i__carry__0_n_1 ,\velocity2_inferred__0/i__carry__0_n_2 ,\velocity2_inferred__0/i__carry__0_n_3 }),
        .CYINIT(1'b0),
        .DI(Q[7:4]),
        .O({\velocity2_inferred__0/i__carry__0_n_4 ,\velocity2_inferred__0/i__carry__0_n_5 ,\velocity2_inferred__0/i__carry__0_n_6 ,\velocity2_inferred__0/i__carry__0_n_7 }),
        .S({i__carry__0_i_1__0_n_0,i__carry__0_i_2__0_n_0,i__carry__0_i_3__0_n_0,i__carry__0_i_4__0_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \velocity2_inferred__0/i__carry__1 
       (.CI(\velocity2_inferred__0/i__carry__0_n_0 ),
        .CO({\velocity2_inferred__0/i__carry__1_n_0 ,\velocity2_inferred__0/i__carry__1_n_1 ,\velocity2_inferred__0/i__carry__1_n_2 ,\velocity2_inferred__0/i__carry__1_n_3 }),
        .CYINIT(1'b0),
        .DI(Q[11:8]),
        .O({\velocity2_inferred__0/i__carry__1_n_4 ,\velocity2_inferred__0/i__carry__1_n_5 ,\velocity2_inferred__0/i__carry__1_n_6 ,\velocity2_inferred__0/i__carry__1_n_7 }),
        .S({i__carry__1_i_1__0_n_0,i__carry__1_i_2__0_n_0,i__carry__1_i_3__0_n_0,i__carry__1_i_4__0_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \velocity2_inferred__0/i__carry__2 
       (.CI(\velocity2_inferred__0/i__carry__1_n_0 ),
        .CO({\velocity2_inferred__0/i__carry__2_n_0 ,\velocity2_inferred__0/i__carry__2_n_1 ,\velocity2_inferred__0/i__carry__2_n_2 ,\velocity2_inferred__0/i__carry__2_n_3 }),
        .CYINIT(1'b0),
        .DI(Q[15:12]),
        .O({\velocity2_inferred__0/i__carry__2_n_4 ,\velocity2_inferred__0/i__carry__2_n_5 ,\velocity2_inferred__0/i__carry__2_n_6 ,\velocity2_inferred__0/i__carry__2_n_7 }),
        .S({i__carry__2_i_1__0_n_0,i__carry__2_i_2__0_n_0,i__carry__2_i_3__0_n_0,i__carry__2_i_4__0_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \velocity2_inferred__0/i__carry__3 
       (.CI(\velocity2_inferred__0/i__carry__2_n_0 ),
        .CO({\velocity2_inferred__0/i__carry__3_n_0 ,\velocity2_inferred__0/i__carry__3_n_1 ,\velocity2_inferred__0/i__carry__3_n_2 ,\velocity2_inferred__0/i__carry__3_n_3 }),
        .CYINIT(1'b0),
        .DI(Q[19:16]),
        .O({\velocity2_inferred__0/i__carry__3_n_4 ,\velocity2_inferred__0/i__carry__3_n_5 ,\velocity2_inferred__0/i__carry__3_n_6 ,\velocity2_inferred__0/i__carry__3_n_7 }),
        .S({i__carry__3_i_1_n_0,i__carry__3_i_2_n_0,i__carry__3_i_3_n_0,i__carry__3_i_4_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \velocity2_inferred__0/i__carry__4 
       (.CI(\velocity2_inferred__0/i__carry__3_n_0 ),
        .CO({\velocity2_inferred__0/i__carry__4_n_0 ,\velocity2_inferred__0/i__carry__4_n_1 ,\velocity2_inferred__0/i__carry__4_n_2 ,\velocity2_inferred__0/i__carry__4_n_3 }),
        .CYINIT(1'b0),
        .DI(Q[23:20]),
        .O({\velocity2_inferred__0/i__carry__4_n_4 ,\velocity2_inferred__0/i__carry__4_n_5 ,\velocity2_inferred__0/i__carry__4_n_6 ,\velocity2_inferred__0/i__carry__4_n_7 }),
        .S({i__carry__4_i_1_n_0,i__carry__4_i_2_n_0,i__carry__4_i_3_n_0,i__carry__4_i_4_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \velocity2_inferred__0/i__carry__5 
       (.CI(\velocity2_inferred__0/i__carry__4_n_0 ),
        .CO({\velocity2_inferred__0/i__carry__5_n_0 ,\velocity2_inferred__0/i__carry__5_n_1 ,\velocity2_inferred__0/i__carry__5_n_2 ,\velocity2_inferred__0/i__carry__5_n_3 }),
        .CYINIT(1'b0),
        .DI(Q[27:24]),
        .O({\velocity2_inferred__0/i__carry__5_n_4 ,\velocity2_inferred__0/i__carry__5_n_5 ,\velocity2_inferred__0/i__carry__5_n_6 ,\velocity2_inferred__0/i__carry__5_n_7 }),
        .S({i__carry__5_i_1_n_0,i__carry__5_i_2_n_0,i__carry__5_i_3_n_0,i__carry__5_i_4_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \velocity2_inferred__0/i__carry__6 
       (.CI(\velocity2_inferred__0/i__carry__5_n_0 ),
        .CO({\NLW_velocity2_inferred__0/i__carry__6_CO_UNCONNECTED [3],\velocity2_inferred__0/i__carry__6_n_1 ,\velocity2_inferred__0/i__carry__6_n_2 ,\velocity2_inferred__0/i__carry__6_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,Q[30:28]}),
        .O({\velocity2_inferred__0/i__carry__6_n_4 ,\velocity2_inferred__0/i__carry__6_n_5 ,\velocity2_inferred__0/i__carry__6_n_6 ,\velocity2_inferred__0/i__carry__6_n_7 }),
        .S({i__carry__6_i_1_n_0,i__carry__6_i_2_n_0,i__carry__6_i_3_n_0,i__carry__6_i_4_n_0}));
  LUT2 #(
    .INIT(4'hE)) 
    \velocity[31]_i_1 
       (.I0(\velocity1_inferred__0/i__carry__2_n_0 ),
        .I1(velocity1_carry__2_n_0),
        .O(velocity0));
  FDRE #(
    .INIT(1'b0)) 
    \velocity_reg[0] 
       (.C(sys_clk),
        .CE(velocity0),
        .D(interim[0]),
        .Q(Q[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \velocity_reg[10] 
       (.C(sys_clk),
        .CE(velocity0),
        .D(interim[10]),
        .Q(Q[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \velocity_reg[11] 
       (.C(sys_clk),
        .CE(velocity0),
        .D(interim[11]),
        .Q(Q[11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \velocity_reg[12] 
       (.C(sys_clk),
        .CE(velocity0),
        .D(interim[12]),
        .Q(Q[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \velocity_reg[13] 
       (.C(sys_clk),
        .CE(velocity0),
        .D(interim[13]),
        .Q(Q[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \velocity_reg[14] 
       (.C(sys_clk),
        .CE(velocity0),
        .D(interim[14]),
        .Q(Q[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \velocity_reg[15] 
       (.C(sys_clk),
        .CE(velocity0),
        .D(interim[15]),
        .Q(Q[15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \velocity_reg[16] 
       (.C(sys_clk),
        .CE(velocity0),
        .D(interim[16]),
        .Q(Q[16]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \velocity_reg[17] 
       (.C(sys_clk),
        .CE(velocity0),
        .D(interim[17]),
        .Q(Q[17]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \velocity_reg[18] 
       (.C(sys_clk),
        .CE(velocity0),
        .D(interim[18]),
        .Q(Q[18]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \velocity_reg[19] 
       (.C(sys_clk),
        .CE(velocity0),
        .D(interim[19]),
        .Q(Q[19]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \velocity_reg[1] 
       (.C(sys_clk),
        .CE(velocity0),
        .D(interim[1]),
        .Q(Q[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \velocity_reg[20] 
       (.C(sys_clk),
        .CE(velocity0),
        .D(interim[20]),
        .Q(Q[20]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \velocity_reg[21] 
       (.C(sys_clk),
        .CE(velocity0),
        .D(interim[21]),
        .Q(Q[21]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \velocity_reg[22] 
       (.C(sys_clk),
        .CE(velocity0),
        .D(interim[22]),
        .Q(Q[22]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \velocity_reg[23] 
       (.C(sys_clk),
        .CE(velocity0),
        .D(interim[23]),
        .Q(Q[23]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \velocity_reg[24] 
       (.C(sys_clk),
        .CE(velocity0),
        .D(interim[24]),
        .Q(Q[24]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \velocity_reg[25] 
       (.C(sys_clk),
        .CE(velocity0),
        .D(interim[25]),
        .Q(Q[25]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \velocity_reg[26] 
       (.C(sys_clk),
        .CE(velocity0),
        .D(interim[26]),
        .Q(Q[26]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \velocity_reg[27] 
       (.C(sys_clk),
        .CE(velocity0),
        .D(interim[27]),
        .Q(Q[27]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \velocity_reg[28] 
       (.C(sys_clk),
        .CE(velocity0),
        .D(interim[28]),
        .Q(Q[28]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \velocity_reg[29] 
       (.C(sys_clk),
        .CE(velocity0),
        .D(interim[29]),
        .Q(Q[29]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \velocity_reg[2] 
       (.C(sys_clk),
        .CE(velocity0),
        .D(interim[2]),
        .Q(Q[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \velocity_reg[30] 
       (.C(sys_clk),
        .CE(velocity0),
        .D(interim[30]),
        .Q(Q[30]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \velocity_reg[31] 
       (.C(sys_clk),
        .CE(velocity0),
        .D(interim[31]),
        .Q(Q[31]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \velocity_reg[3] 
       (.C(sys_clk),
        .CE(velocity0),
        .D(interim[3]),
        .Q(Q[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \velocity_reg[4] 
       (.C(sys_clk),
        .CE(velocity0),
        .D(interim[4]),
        .Q(Q[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \velocity_reg[5] 
       (.C(sys_clk),
        .CE(velocity0),
        .D(interim[5]),
        .Q(Q[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \velocity_reg[6] 
       (.C(sys_clk),
        .CE(velocity0),
        .D(interim[6]),
        .Q(Q[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \velocity_reg[7] 
       (.C(sys_clk),
        .CE(velocity0),
        .D(interim[7]),
        .Q(Q[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \velocity_reg[8] 
       (.C(sys_clk),
        .CE(velocity0),
        .D(interim[8]),
        .Q(Q[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \velocity_reg[9] 
       (.C(sys_clk),
        .CE(velocity0),
        .D(interim[9]),
        .Q(Q[9]),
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
