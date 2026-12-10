// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.1 (lin64) Build 3247384 Thu Jun 10 19:36:07 MDT 2021
// Date        : Thu Nov  5 13:51:50 2026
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

  wire \<const0> ;
  wire [31:0]angle_0;
  wire [31:0]angle_out_0;
  wire [0:0]sys_clk;

  assign new_velocity_available_0[0] = \<const0> ;
  assign output_velocity_0[31] = \<const0> ;
  assign output_velocity_0[30] = \<const0> ;
  assign output_velocity_0[29] = \<const0> ;
  assign output_velocity_0[28] = \<const0> ;
  assign output_velocity_0[27] = \<const0> ;
  assign output_velocity_0[26] = \<const0> ;
  assign output_velocity_0[25] = \<const0> ;
  assign output_velocity_0[24] = \<const0> ;
  assign output_velocity_0[23] = \<const0> ;
  assign output_velocity_0[22] = \<const0> ;
  assign output_velocity_0[21] = \<const0> ;
  assign output_velocity_0[20] = \<const0> ;
  assign output_velocity_0[19] = \<const0> ;
  assign output_velocity_0[18] = \<const0> ;
  assign output_velocity_0[17] = \<const0> ;
  assign output_velocity_0[16] = \<const0> ;
  assign output_velocity_0[15] = \<const0> ;
  assign output_velocity_0[14] = \<const0> ;
  assign output_velocity_0[13] = \<const0> ;
  assign output_velocity_0[12] = \<const0> ;
  assign output_velocity_0[11] = \<const0> ;
  assign output_velocity_0[10] = \<const0> ;
  assign output_velocity_0[9] = \<const0> ;
  assign output_velocity_0[8] = \<const0> ;
  assign output_velocity_0[7] = \<const0> ;
  assign output_velocity_0[6] = \<const0> ;
  assign output_velocity_0[5] = \<const0> ;
  assign output_velocity_0[4] = \<const0> ;
  assign output_velocity_0[3] = \<const0> ;
  assign output_velocity_0[2] = \<const0> ;
  assign output_velocity_0[1] = \<const0> ;
  assign output_velocity_0[0] = \<const0> ;
  GND GND
       (.G(\<const0> ));
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_pid_reexpanded_wrapper inst
       (.angle_0(angle_0),
        .angle_out_0(angle_out_0),
        .sys_clk(sys_clk));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_initial_math
   (angle_out_0,
    angle_0,
    sys_clk);
  output [31:0]angle_out_0;
  input [31:0]angle_0;
  input [0:0]sys_clk;

  wire [31:0]angle_0;
  wire [31:0]angle_out_0;
  wire [0:0]sys_clk;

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
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_pid_reexpanded
   (angle_out_0,
    angle_0,
    sys_clk);
  output [31:0]angle_out_0;
  input [31:0]angle_0;
  input [0:0]sys_clk;

  wire [31:0]angle_0;
  wire [31:0]angle_out_0;
  wire [0:0]sys_clk;

  (* X_CORE_INFO = "initial_math,Vivado 2021.1" *) 
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_pid_reexpanded_initial_math_0_0 initial_math_0
       (.angle_0(angle_0),
        .angle_out_0(angle_out_0),
        .sys_clk(sys_clk));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_pid_reexpanded_initial_math_0_0
   (angle_out_0,
    angle_0,
    sys_clk);
  output [31:0]angle_out_0;
  input [31:0]angle_0;
  input [0:0]sys_clk;

  wire [31:0]angle_0;
  wire [31:0]angle_out_0;
  wire [0:0]sys_clk;

  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_initial_math inst
       (.angle_0(angle_0),
        .angle_out_0(angle_out_0),
        .sys_clk(sys_clk));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_pid_reexpanded_wrapper
   (angle_out_0,
    angle_0,
    sys_clk);
  output [31:0]angle_out_0;
  input [31:0]angle_0;
  input [0:0]sys_clk;

  wire [31:0]angle_0;
  wire [31:0]angle_out_0;
  wire [0:0]sys_clk;

  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_pid_reexpanded pid_reexpanded_i
       (.angle_0(angle_0),
        .angle_out_0(angle_out_0),
        .sys_clk(sys_clk));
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
