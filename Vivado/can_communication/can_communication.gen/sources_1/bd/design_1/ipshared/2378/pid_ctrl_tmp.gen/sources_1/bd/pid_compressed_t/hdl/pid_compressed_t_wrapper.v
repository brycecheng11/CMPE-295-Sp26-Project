//Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2021.1 (lin64) Build 3247384 Thu Jun 10 19:36:07 MDT 2021
//Date        : Thu Oct  1 13:06:39 2026
//Host        : kenny-ThinkPad-T480s running 64-bit Linux Mint 22.1
//Command     : generate_target pid_compressed_t_wrapper.bd
//Design      : pid_compressed_t_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module pid_compressed_t_wrapper
   (angle_0,
    kd_0,
    ki_0,
    kp_0,
    new_target_angle_available_0,
    new_velocity_available_0,
    output_velocity_0,
    sys_clk,
    target_angle_0);
  input [31:0]angle_0;
  input [11:0]kd_0;
  input [11:0]ki_0;
  input [11:0]kp_0;
  input [0:0]new_target_angle_available_0;
  output [0:0]new_velocity_available_0;
  output [31:0]output_velocity_0;
  input [0:0]sys_clk;
  input [31:0]target_angle_0;

  wire [31:0]angle_0;
  wire [11:0]kd_0;
  wire [11:0]ki_0;
  wire [11:0]kp_0;
  wire [0:0]new_target_angle_available_0;
  wire [0:0]new_velocity_available_0;
  wire [31:0]output_velocity_0;
  wire [0:0]sys_clk;
  wire [31:0]target_angle_0;

  pid_compressed_t pid_compressed_t_i
       (.angle_0(angle_0),
        .kd_0(kd_0),
        .ki_0(ki_0),
        .kp_0(kp_0),
        .new_target_angle_available_0(new_target_angle_available_0),
        .new_velocity_available_0(new_velocity_available_0),
        .output_velocity_0(output_velocity_0),
        .sys_clk(sys_clk),
        .target_angle_0(target_angle_0));
endmodule
