/*
module TestKeyboard(
	input CLOCK_50,
	input [1:0] KEY,
	
	inout PS2_CLK,
	inout PS2_DAT,
	
	
	input AUD_ADCDAT,
	
	inout AUD_BCLK,
	inout AUD_ADCLRCK,
	inout AUD_DACLRCK,
	inout FPGA_I2C_SDAT,
	
	output AUD_XCK,
	output AUD_DACDAT,
	output FPGA_I2C_SCLK,
	
	
	output [9:0] LEDR
	);
	
	wire [5:0] w;
	
	PS2_Top u0(
		.iClock(CLOCK_50),
		.iReset(~KEY[0]),
		.iPS2_Clock(PS2_CLK),
		.iPS2_Dat(PS2_DAT),
		.oPS2_State(w)
	);
	
	assign LEDR[0] = w[0];
	assign LEDR[1] = w[1];
	assign LEDR[2] = w[2];
	assign LEDR[3] = w[3];
	assign LEDR[4] = w[4];
	assign LEDR[5] = w[5];
	
	DE1_SoC_Audio_Example u1(
	// Inputs
	.CLOCK_50(CLOCK_50),
	.KEY(KEY[1:0]),

	.AUD_ADCDAT(AUD_ADCDAT),

	// Bidirectionals
	.AUD_BCLK(AUD_BCLK),
	.AUD_ADCLRCK(AUD_ADCLRCK),
	.AUD_DACLRCK(AUD_DACLRCK),

	.FPGA_I2C_SDAT(FPGA_I2C_SDAT),

	// Outputs
	.AUD_XCK(AUD_XCK),
	.AUD_DACDAT(AUD_DACDAT),

	.FPGA_I2C_SCLK(FPGA_I2C_SCLK),
	.iState(w)
);
	

endmodule
*/

module PS2_Top(
    input iClock,
    input iReset,

    inout iPS2_Clock,
    inout iPS2_Dat,

    output [5:0] oPS2_State
);

wire [7:0] PS2_Data;
wire ps2_key_pressed;
reg [7:0] last_data_received;

always@(posedge iClock) begin
    if(iReset) begin
        last_data_received <= 8'h00;
    end
    else if(ps2_key_pressed)
        last_data_received <= PS2_Data;
end

keyboard u2(
    .iPS2_Clock(iClock),
	 .data2(last_data_received),
	 .keyPressed(ps2_key_pressed),
    .oState(oPS2_State)
);

PS2_Controller u1(
    .CLOCK_50(iClock),
    .reset(iReset),

    .PS2_CLK(iPS2_Clock),
    .PS2_DAT(iPS2_Dat),

    .received_data(PS2_Data),
    .received_data_en(ps2_key_pressed)
);


endmodule