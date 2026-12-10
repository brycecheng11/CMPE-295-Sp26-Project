// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.1 (win64) Build 3247384 Thu Jun 10 19:36:33 MDT 2021
// Date        : Mon Nov  9 23:21:49 2026
// Host        : Dell-XPS running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ pid_expand_time_prev_value_flip_flop_0_0_sim_netlist.v
// Design      : pid_expand_time_prev_value_flip_flop_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "pid_expand_time_prev_value_flip_flop_0_0,prev_value_flip_flop,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "prev_value_flip_flop,Vivado 2021.1" *) 
(* NotValidForBitStream *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix
   (clock,
    new_target_angle_available,
    error_in,
    integral_in,
    timestamp_in,
    error_out,
    integral_out,
    timestamp_out);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clock CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME clock, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN pid_expand_time_clock_0, INSERT_VIP 0" *) input clock;
  input new_target_angle_available;
  input [31:0]error_in;
  input [31:0]integral_in;
  input [31:0]timestamp_in;
  output [31:0]error_out;
  output [31:0]integral_out;
  output [31:0]timestamp_out;

  wire clock;
  wire [31:0]error_in;
  wire [31:0]error_out;
  wire [31:0]integral_in;
  wire [31:0]integral_out;
  wire new_target_angle_available;
  wire [31:0]timestamp_in;
  wire [31:0]timestamp_out;

  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_prev_value_flip_flop inst
       (.clock(clock),
        .error_in(error_in),
        .error_out(error_out),
        .integral_in(integral_in),
        .integral_out(integral_out),
        .new_target_angle_available(new_target_angle_available),
        .timestamp_in(timestamp_in),
        .timestamp_out(timestamp_out));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_prev_value_flip_flop
   (error_out,
    integral_out,
    timestamp_out,
    error_in,
    clock,
    integral_in,
    new_target_angle_available,
    timestamp_in);
  output [31:0]error_out;
  output [31:0]integral_out;
  output [31:0]timestamp_out;
  input [31:0]error_in;
  input clock;
  input [31:0]integral_in;
  input new_target_angle_available;
  input [31:0]timestamp_in;

  wire clock;
  wire [31:0]error_in;
  wire [31:0]error_out;
  wire [0:0]integral;
  wire \integral[0]_i_2_n_0 ;
  wire \integral[0]_i_3_n_0 ;
  wire \integral[0]_i_4_n_0 ;
  wire \integral[0]_i_5_n_0 ;
  wire \integral[0]_i_6_n_0 ;
  wire \integral[0]_i_7_n_0 ;
  wire [31:0]integral_in;
  wire [31:0]integral_out;
  wire new_target_angle_available;
  wire [31:0]timestamp_in;
  wire [31:0]timestamp_out;

  FDRE #(
    .INIT(1'b0)) 
    \error_reg[0] 
       (.C(clock),
        .CE(1'b1),
        .D(error_in[0]),
        .Q(error_out[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[10] 
       (.C(clock),
        .CE(1'b1),
        .D(error_in[10]),
        .Q(error_out[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[11] 
       (.C(clock),
        .CE(1'b1),
        .D(error_in[11]),
        .Q(error_out[11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[12] 
       (.C(clock),
        .CE(1'b1),
        .D(error_in[12]),
        .Q(error_out[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[13] 
       (.C(clock),
        .CE(1'b1),
        .D(error_in[13]),
        .Q(error_out[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[14] 
       (.C(clock),
        .CE(1'b1),
        .D(error_in[14]),
        .Q(error_out[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[15] 
       (.C(clock),
        .CE(1'b1),
        .D(error_in[15]),
        .Q(error_out[15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[16] 
       (.C(clock),
        .CE(1'b1),
        .D(error_in[16]),
        .Q(error_out[16]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[17] 
       (.C(clock),
        .CE(1'b1),
        .D(error_in[17]),
        .Q(error_out[17]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[18] 
       (.C(clock),
        .CE(1'b1),
        .D(error_in[18]),
        .Q(error_out[18]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[19] 
       (.C(clock),
        .CE(1'b1),
        .D(error_in[19]),
        .Q(error_out[19]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[1] 
       (.C(clock),
        .CE(1'b1),
        .D(error_in[1]),
        .Q(error_out[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[20] 
       (.C(clock),
        .CE(1'b1),
        .D(error_in[20]),
        .Q(error_out[20]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[21] 
       (.C(clock),
        .CE(1'b1),
        .D(error_in[21]),
        .Q(error_out[21]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[22] 
       (.C(clock),
        .CE(1'b1),
        .D(error_in[22]),
        .Q(error_out[22]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[23] 
       (.C(clock),
        .CE(1'b1),
        .D(error_in[23]),
        .Q(error_out[23]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[24] 
       (.C(clock),
        .CE(1'b1),
        .D(error_in[24]),
        .Q(error_out[24]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[25] 
       (.C(clock),
        .CE(1'b1),
        .D(error_in[25]),
        .Q(error_out[25]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[26] 
       (.C(clock),
        .CE(1'b1),
        .D(error_in[26]),
        .Q(error_out[26]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[27] 
       (.C(clock),
        .CE(1'b1),
        .D(error_in[27]),
        .Q(error_out[27]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[28] 
       (.C(clock),
        .CE(1'b1),
        .D(error_in[28]),
        .Q(error_out[28]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[29] 
       (.C(clock),
        .CE(1'b1),
        .D(error_in[29]),
        .Q(error_out[29]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[2] 
       (.C(clock),
        .CE(1'b1),
        .D(error_in[2]),
        .Q(error_out[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[30] 
       (.C(clock),
        .CE(1'b1),
        .D(error_in[30]),
        .Q(error_out[30]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[31] 
       (.C(clock),
        .CE(1'b1),
        .D(error_in[31]),
        .Q(error_out[31]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[3] 
       (.C(clock),
        .CE(1'b1),
        .D(error_in[3]),
        .Q(error_out[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[4] 
       (.C(clock),
        .CE(1'b1),
        .D(error_in[4]),
        .Q(error_out[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[5] 
       (.C(clock),
        .CE(1'b1),
        .D(error_in[5]),
        .Q(error_out[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[6] 
       (.C(clock),
        .CE(1'b1),
        .D(error_in[6]),
        .Q(error_out[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[7] 
       (.C(clock),
        .CE(1'b1),
        .D(error_in[7]),
        .Q(error_out[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[8] 
       (.C(clock),
        .CE(1'b1),
        .D(error_in[8]),
        .Q(error_out[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[9] 
       (.C(clock),
        .CE(1'b1),
        .D(error_in[9]),
        .Q(error_out[9]),
        .R(1'b0));
  LUT2 #(
    .INIT(4'hE)) 
    \integral[0]_i_1 
       (.I0(\integral[0]_i_2_n_0 ),
        .I1(integral_in[0]),
        .O(integral));
  LUT6 #(
    .INIT(64'h0000800000000000)) 
    \integral[0]_i_2 
       (.I0(\integral[0]_i_3_n_0 ),
        .I1(\integral[0]_i_4_n_0 ),
        .I2(\integral[0]_i_5_n_0 ),
        .I3(\integral[0]_i_6_n_0 ),
        .I4(integral_in[1]),
        .I5(\integral[0]_i_7_n_0 ),
        .O(\integral[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    \integral[0]_i_3 
       (.I0(integral_in[28]),
        .I1(integral_in[29]),
        .I2(integral_in[26]),
        .I3(integral_in[27]),
        .I4(integral_in[31]),
        .I5(integral_in[30]),
        .O(\integral[0]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    \integral[0]_i_4 
       (.I0(integral_in[10]),
        .I1(integral_in[11]),
        .I2(integral_in[8]),
        .I3(integral_in[9]),
        .I4(integral_in[13]),
        .I5(integral_in[12]),
        .O(\integral[0]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    \integral[0]_i_5 
       (.I0(integral_in[4]),
        .I1(integral_in[5]),
        .I2(integral_in[2]),
        .I3(integral_in[3]),
        .I4(integral_in[7]),
        .I5(integral_in[6]),
        .O(\integral[0]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    \integral[0]_i_6 
       (.I0(integral_in[22]),
        .I1(integral_in[23]),
        .I2(integral_in[20]),
        .I3(integral_in[21]),
        .I4(integral_in[25]),
        .I5(integral_in[24]),
        .O(\integral[0]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    \integral[0]_i_7 
       (.I0(integral_in[16]),
        .I1(integral_in[17]),
        .I2(integral_in[14]),
        .I3(integral_in[15]),
        .I4(integral_in[19]),
        .I5(integral_in[18]),
        .O(\integral[0]_i_7_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[0] 
       (.C(clock),
        .CE(1'b1),
        .D(integral),
        .Q(integral_out[0]),
        .R(new_target_angle_available));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[10] 
       (.C(clock),
        .CE(1'b1),
        .D(integral_in[10]),
        .Q(integral_out[10]),
        .R(new_target_angle_available));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[11] 
       (.C(clock),
        .CE(1'b1),
        .D(integral_in[11]),
        .Q(integral_out[11]),
        .R(new_target_angle_available));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[12] 
       (.C(clock),
        .CE(1'b1),
        .D(integral_in[12]),
        .Q(integral_out[12]),
        .R(new_target_angle_available));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[13] 
       (.C(clock),
        .CE(1'b1),
        .D(integral_in[13]),
        .Q(integral_out[13]),
        .R(new_target_angle_available));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[14] 
       (.C(clock),
        .CE(1'b1),
        .D(integral_in[14]),
        .Q(integral_out[14]),
        .R(new_target_angle_available));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[15] 
       (.C(clock),
        .CE(1'b1),
        .D(integral_in[15]),
        .Q(integral_out[15]),
        .R(new_target_angle_available));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[16] 
       (.C(clock),
        .CE(1'b1),
        .D(integral_in[16]),
        .Q(integral_out[16]),
        .R(new_target_angle_available));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[17] 
       (.C(clock),
        .CE(1'b1),
        .D(integral_in[17]),
        .Q(integral_out[17]),
        .R(new_target_angle_available));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[18] 
       (.C(clock),
        .CE(1'b1),
        .D(integral_in[18]),
        .Q(integral_out[18]),
        .R(new_target_angle_available));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[19] 
       (.C(clock),
        .CE(1'b1),
        .D(integral_in[19]),
        .Q(integral_out[19]),
        .R(new_target_angle_available));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[1] 
       (.C(clock),
        .CE(1'b1),
        .D(integral_in[1]),
        .Q(integral_out[1]),
        .R(new_target_angle_available));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[20] 
       (.C(clock),
        .CE(1'b1),
        .D(integral_in[20]),
        .Q(integral_out[20]),
        .R(new_target_angle_available));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[21] 
       (.C(clock),
        .CE(1'b1),
        .D(integral_in[21]),
        .Q(integral_out[21]),
        .R(new_target_angle_available));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[22] 
       (.C(clock),
        .CE(1'b1),
        .D(integral_in[22]),
        .Q(integral_out[22]),
        .R(new_target_angle_available));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[23] 
       (.C(clock),
        .CE(1'b1),
        .D(integral_in[23]),
        .Q(integral_out[23]),
        .R(new_target_angle_available));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[24] 
       (.C(clock),
        .CE(1'b1),
        .D(integral_in[24]),
        .Q(integral_out[24]),
        .R(new_target_angle_available));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[25] 
       (.C(clock),
        .CE(1'b1),
        .D(integral_in[25]),
        .Q(integral_out[25]),
        .R(new_target_angle_available));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[26] 
       (.C(clock),
        .CE(1'b1),
        .D(integral_in[26]),
        .Q(integral_out[26]),
        .R(new_target_angle_available));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[27] 
       (.C(clock),
        .CE(1'b1),
        .D(integral_in[27]),
        .Q(integral_out[27]),
        .R(new_target_angle_available));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[28] 
       (.C(clock),
        .CE(1'b1),
        .D(integral_in[28]),
        .Q(integral_out[28]),
        .R(new_target_angle_available));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[29] 
       (.C(clock),
        .CE(1'b1),
        .D(integral_in[29]),
        .Q(integral_out[29]),
        .R(new_target_angle_available));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[2] 
       (.C(clock),
        .CE(1'b1),
        .D(integral_in[2]),
        .Q(integral_out[2]),
        .R(new_target_angle_available));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[30] 
       (.C(clock),
        .CE(1'b1),
        .D(integral_in[30]),
        .Q(integral_out[30]),
        .R(new_target_angle_available));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[31] 
       (.C(clock),
        .CE(1'b1),
        .D(integral_in[31]),
        .Q(integral_out[31]),
        .R(new_target_angle_available));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[3] 
       (.C(clock),
        .CE(1'b1),
        .D(integral_in[3]),
        .Q(integral_out[3]),
        .R(new_target_angle_available));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[4] 
       (.C(clock),
        .CE(1'b1),
        .D(integral_in[4]),
        .Q(integral_out[4]),
        .R(new_target_angle_available));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[5] 
       (.C(clock),
        .CE(1'b1),
        .D(integral_in[5]),
        .Q(integral_out[5]),
        .R(new_target_angle_available));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[6] 
       (.C(clock),
        .CE(1'b1),
        .D(integral_in[6]),
        .Q(integral_out[6]),
        .R(new_target_angle_available));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[7] 
       (.C(clock),
        .CE(1'b1),
        .D(integral_in[7]),
        .Q(integral_out[7]),
        .R(new_target_angle_available));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[8] 
       (.C(clock),
        .CE(1'b1),
        .D(integral_in[8]),
        .Q(integral_out[8]),
        .R(new_target_angle_available));
  FDRE #(
    .INIT(1'b0)) 
    \integral_reg[9] 
       (.C(clock),
        .CE(1'b1),
        .D(integral_in[9]),
        .Q(integral_out[9]),
        .R(new_target_angle_available));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_reg[0] 
       (.C(clock),
        .CE(1'b1),
        .D(timestamp_in[0]),
        .Q(timestamp_out[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_reg[10] 
       (.C(clock),
        .CE(1'b1),
        .D(timestamp_in[10]),
        .Q(timestamp_out[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_reg[11] 
       (.C(clock),
        .CE(1'b1),
        .D(timestamp_in[11]),
        .Q(timestamp_out[11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_reg[12] 
       (.C(clock),
        .CE(1'b1),
        .D(timestamp_in[12]),
        .Q(timestamp_out[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_reg[13] 
       (.C(clock),
        .CE(1'b1),
        .D(timestamp_in[13]),
        .Q(timestamp_out[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_reg[14] 
       (.C(clock),
        .CE(1'b1),
        .D(timestamp_in[14]),
        .Q(timestamp_out[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_reg[15] 
       (.C(clock),
        .CE(1'b1),
        .D(timestamp_in[15]),
        .Q(timestamp_out[15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_reg[16] 
       (.C(clock),
        .CE(1'b1),
        .D(timestamp_in[16]),
        .Q(timestamp_out[16]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_reg[17] 
       (.C(clock),
        .CE(1'b1),
        .D(timestamp_in[17]),
        .Q(timestamp_out[17]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_reg[18] 
       (.C(clock),
        .CE(1'b1),
        .D(timestamp_in[18]),
        .Q(timestamp_out[18]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_reg[19] 
       (.C(clock),
        .CE(1'b1),
        .D(timestamp_in[19]),
        .Q(timestamp_out[19]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_reg[1] 
       (.C(clock),
        .CE(1'b1),
        .D(timestamp_in[1]),
        .Q(timestamp_out[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_reg[20] 
       (.C(clock),
        .CE(1'b1),
        .D(timestamp_in[20]),
        .Q(timestamp_out[20]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_reg[21] 
       (.C(clock),
        .CE(1'b1),
        .D(timestamp_in[21]),
        .Q(timestamp_out[21]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_reg[22] 
       (.C(clock),
        .CE(1'b1),
        .D(timestamp_in[22]),
        .Q(timestamp_out[22]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_reg[23] 
       (.C(clock),
        .CE(1'b1),
        .D(timestamp_in[23]),
        .Q(timestamp_out[23]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_reg[24] 
       (.C(clock),
        .CE(1'b1),
        .D(timestamp_in[24]),
        .Q(timestamp_out[24]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_reg[25] 
       (.C(clock),
        .CE(1'b1),
        .D(timestamp_in[25]),
        .Q(timestamp_out[25]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_reg[26] 
       (.C(clock),
        .CE(1'b1),
        .D(timestamp_in[26]),
        .Q(timestamp_out[26]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_reg[27] 
       (.C(clock),
        .CE(1'b1),
        .D(timestamp_in[27]),
        .Q(timestamp_out[27]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_reg[28] 
       (.C(clock),
        .CE(1'b1),
        .D(timestamp_in[28]),
        .Q(timestamp_out[28]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_reg[29] 
       (.C(clock),
        .CE(1'b1),
        .D(timestamp_in[29]),
        .Q(timestamp_out[29]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_reg[2] 
       (.C(clock),
        .CE(1'b1),
        .D(timestamp_in[2]),
        .Q(timestamp_out[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_reg[30] 
       (.C(clock),
        .CE(1'b1),
        .D(timestamp_in[30]),
        .Q(timestamp_out[30]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_reg[31] 
       (.C(clock),
        .CE(1'b1),
        .D(timestamp_in[31]),
        .Q(timestamp_out[31]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_reg[3] 
       (.C(clock),
        .CE(1'b1),
        .D(timestamp_in[3]),
        .Q(timestamp_out[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_reg[4] 
       (.C(clock),
        .CE(1'b1),
        .D(timestamp_in[4]),
        .Q(timestamp_out[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_reg[5] 
       (.C(clock),
        .CE(1'b1),
        .D(timestamp_in[5]),
        .Q(timestamp_out[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_reg[6] 
       (.C(clock),
        .CE(1'b1),
        .D(timestamp_in[6]),
        .Q(timestamp_out[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_reg[7] 
       (.C(clock),
        .CE(1'b1),
        .D(timestamp_in[7]),
        .Q(timestamp_out[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_reg[8] 
       (.C(clock),
        .CE(1'b1),
        .D(timestamp_in[8]),
        .Q(timestamp_out[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timestamp_reg[9] 
       (.C(clock),
        .CE(1'b1),
        .D(timestamp_in[9]),
        .Q(timestamp_out[9]),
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
