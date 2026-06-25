// ##############################################################
//   You can modify by your own
//   You can modify by your own
//   You can modify by your own
// ##############################################################

module CHIP(
    //Input Port
    clk,
    rst_n,

    in_data_valid,
    in_data,
    cmd_valid,
    cmd,

    //Output Port
    out_valid,
    r_out,
    g_out,
    b_out
);

input             clk;
input             rst_n;
		  
input             in_data_valid;
input     [11:0]  in_data;
input             cmd_valid;
input     [5:0]   cmd;
		  
output            out_valid;
output    [7:0]   r_out;
output    [7:0]   g_out;
output    [7:0]   b_out;

//==================================================================
// reg & wire
//==================================================================
wire             C_clk;
wire             C_rst_n;

wire             C_in_data_valid;
wire    [11:0]   C_in_data;
wire             C_cmd_valid;
wire    [5:0]    C_cmd;
		  
wire             C_out_valid;
wire    [7:0]    C_r_out;
wire    [7:0]    C_g_out;
wire    [7:0]    C_b_out;

//==================================================================
// CORE
//==================================================================
ISP CORE(
	// input signals
	.clk(C_clk),
	.rst_n(C_rst_n),

    .in_data_valid(C_in_data_valid),
    .in_data(C_in_data),
    .cmd_valid(C_cmd_valid),
    .cmd(C_cmd),
    .out_valid(C_out_valid),

    .r_out(C_r_out),
    .g_out(C_g_out),
    .b_out(C_b_out)
);

//==================================================================
// INPUT PAD: XMD
// Syntax: XMD PAD_NAME ( .O(CORE_PORT_NAME), .I(CHIP_PORT_NAME), .PU(1'b0), .PD(1'b0), .SMT(1'b0));
//     Ex: XMD    I_CLK ( .O(C_clk),          .I(clk),            .PU(1'b0), .PD(1'b0), .SMT(1'b0));
//==================================================================
// You need to finish this part

//==================================================================
// OUTPUT PAD: YA2GSD
// Syntax: YA2GSD PAD_NAME (.I(CORE_PIN_NAME), .O(PAD_PIN_NAME), .E(1'b1), .E2(1'b1), .E4(1'b1), .E8(1'b0), .SR(1'b0));
//     Ex: YA2GSD  O_VALID (.I(C_out_valid),   .O(out_valid),    .E(1'b1), .E2(1'b1), .E4(1'b1), .E8(1'b0), .SR(1'b0));
//==================================================================
// You need to finish this part

//==================================================================
// I/O power 3.3V pads: VCC3IOD/GNDIOD 
// Syntax: VCC3IOD/GNDIOD PAD_NAME ();
//    Ex1: VCC3IOD        VDDP0 ();
//    Ex2: GNDIOD         GNDP0 ();
//==================================================================
// You need to finish this part

//==================================================================
// Core power 1.8V pads: VCCKD/GNDKD
// Syntax: VCCKD/GNDKD PAD_NAME ();
//    Ex1: VCCKD       VDDC0 ();
//    Ex2: GNDKD       GNDC0 ();
//==================================================================
// You need to finish this part

endmodule

