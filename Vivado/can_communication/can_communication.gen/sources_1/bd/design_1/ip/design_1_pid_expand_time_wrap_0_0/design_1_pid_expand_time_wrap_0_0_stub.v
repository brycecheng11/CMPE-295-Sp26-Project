// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.1 (lin64) Build 3247384 Thu Jun 10 19:36:07 MDT 2021
// Date        : Tue Nov 10 11:39:17 2026
// Host        : kenny-ThinkPad-T480s running 64-bit Linux Mint 22.1
// Command     : write_verilog -force -mode synth_stub
//               /home/kenny/Downloads/can_communication/can_communication.gen/sources_1/bd/design_1/ip/design_1_pid_expand_time_wrap_0_0/design_1_pid_expand_time_wrap_0_0_stub.v
// Design      : design_1_pid_expand_time_wrap_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "pid_expand_time_wrapper,Vivado 2021.1" *)
module design_1_pid_expand_time_wrap_0_0(angle_0, d_term_0, i_term_0, kd_in_0, ki_in_0, 
  kp_in_0, new_target_angle_available_0, new_velocity_available_0, output_velocity_0, 
  p_term_0, ps_ready_0, sys_clk, target_angle_0, timestamp_new_0)
/* synthesis syn_black_box black_box_pad_pin="angle_0[31:0],d_term_0[31:0],i_term_0[31:0],kd_in_0[11:0],ki_in_0[11:0],kp_in_0[11:0],new_target_angle_available_0,new_velocity_available_0,output_velocity_0[31:0],p_term_0[31:0],ps_ready_0,sys_clk,target_angle_0[31:0],timestamp_new_0[31:0]" */;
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
  input sys_clk;
  input [31:0]target_angle_0;
  input [31:0]timestamp_new_0;
endmodule
