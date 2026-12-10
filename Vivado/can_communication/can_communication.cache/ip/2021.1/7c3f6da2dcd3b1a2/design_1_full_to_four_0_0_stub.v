// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.1 (lin64) Build 3247384 Thu Jun 10 19:36:07 MDT 2021
// Date        : Sun Nov  8 15:45:38 2026
// Host        : kenny-ThinkPad-T480s running 64-bit Linux Mint 22.1
// Command     : write_verilog -force -mode synth_stub -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ design_1_full_to_four_0_0_stub.v
// Design      : design_1_full_to_four_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "full_to_four,Vivado 2021.1" *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix(clock, sw, ps_ready, pl_ready, pterm, iterm, dterm, 
  velocity, led)
/* synthesis syn_black_box black_box_pad_pin="clock,sw[3:0],ps_ready,pl_ready,pterm[31:0],iterm[31:0],dterm[31:0],velocity[31:0],led[3:0]" */;
  input clock;
  input [3:0]sw;
  input ps_ready;
  input pl_ready;
  input [31:0]pterm;
  input [31:0]iterm;
  input [31:0]dterm;
  input [31:0]velocity;
  output [3:0]led;
endmodule
