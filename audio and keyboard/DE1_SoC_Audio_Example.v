module Keyboard_Audio(
	// Inputs
	CLOCK_50,
	KEY,

	AUD_ADCDAT,

	// Bidirectionals
	AUD_BCLK,
	AUD_ADCLRCK,
	AUD_DACLRCK,

	FPGA_I2C_SDAT,
	
	PS2_CLK,
	PS2_DAT,

	// Outputs
	AUD_XCK,
	AUD_DACDAT,

	FPGA_I2C_SCLK,
	
	iState,
);

/*****************************************************************************
 *                           Parameter Declarations                          *
 *****************************************************************************/


/*****************************************************************************
 *                             Port Declarations                             *
 *****************************************************************************/
// Inputs
input				CLOCK_50;
input		[1:0]	KEY;

input				AUD_ADCDAT;

// Bidirectionals
inout				AUD_BCLK;
inout				AUD_ADCLRCK;
inout				AUD_DACLRCK;

inout				FPGA_I2C_SDAT;

inout 			PS2_CLK;
inout 			PS2_DAT;

// Outputs
output				AUD_XCK;
output				AUD_DACDAT;

output				FPGA_I2C_SCLK;
output		[5:0]	iState;


/*****************************************************************************
 *                 Internal Wires and Registers Declarations                 *
 *****************************************************************************/
// Internal Wires
wire				audio_in_available;
wire		[31:0]	left_channel_audio_in;
wire		[31:0]	right_channel_audio_in;
wire				read_audio_in;

wire				audio_out_allowed;
wire		[31:0]	left_channel_audio_out;
wire		[31:0]	right_channel_audio_out;
wire				write_audio_out;

// Internal Registers

reg [18:0] delay_cnt;
wire [18:0] delay;

wire Clock_6k;

wire [16:0] BGM_Count;

reg snd;

wire [15:0] BGM;


// State Machine Registers

/*****************************************************************************
 *                         Finite State Machine(s)                           *
 *****************************************************************************/


/*****************************************************************************
 *                             Sequential Logic                              *
 *****************************************************************************/

always @(posedge CLOCK_50)
	if(delay_cnt == delay) begin
		delay_cnt <= 0;
		snd <= !snd;
	end else delay_cnt <= delay_cnt + 1;

/*****************************************************************************
 *                            Combinational Logic                            *
 *****************************************************************************/

assign delay = {iState[5:0], 13'd3000};

music u4(
	.address(BGM_Count),
	.clock(Clock_6k),
	.q(BGM)
);

wire [31:0] sound = (iState == 0) ? 0 : snd ? 32'd10000000 : -32'd10000000;

assign read_audio_in			= audio_in_available & audio_out_allowed;

assign left_channel_audio_out	= left_channel_audio_in+sound;
assign right_channel_audio_out	= {4'd00, BGM[15:0], 12'd3000};
assign write_audio_out			= audio_in_available & audio_out_allowed;

/*****************************************************************************
 *                              Internal Modules                             *
 *****************************************************************************/

Audio_Controller Audio_Controller (
	// Inputs
	.CLOCK_50						(CLOCK_50),
	.reset						(~KEY[0]),

	.clear_audio_in_memory		(),
	.read_audio_in				(read_audio_in),
	
	.clear_audio_out_memory		(),
	.left_channel_audio_out		(left_channel_audio_out),
	.right_channel_audio_out	(right_channel_audio_out),
	.write_audio_out			(write_audio_out),

	.AUD_ADCDAT					(AUD_ADCDAT),

	// Bidirectionals
	.AUD_BCLK					(AUD_BCLK),
	.AUD_ADCLRCK				(AUD_ADCLRCK),
	.AUD_DACLRCK				(AUD_DACLRCK),


	// Outputs
	.audio_in_available			(audio_in_available),
	.left_channel_audio_in		(left_channel_audio_in),
	.right_channel_audio_in		(right_channel_audio_in),

	.audio_out_allowed			(audio_out_allowed),

	.AUD_XCK					(AUD_XCK),
	.AUD_DACDAT					(AUD_DACDAT)

);

avconf #(.USE_MIC_INPUT(1)) avc (
	.FPGA_I2C_SCLK					(FPGA_I2C_SCLK),
	.FPGA_I2C_SDAT					(FPGA_I2C_SDAT),
	.CLOCK_50					(CLOCK_50),
	.reset						(~KEY[0])
);

	PS2_Top u0(
		.iClock(CLOCK_50),
		.iReset(~KEY[0]),
		.iPS2_Clock(PS2_CLK),
		.iPS2_Dat(PS2_DAT),
		.oPS2_State(iState)
	);
	
	FrequencyConvert u1(
		.iClock_50(CLOCK_50),
		.oClock_6k(Clock_6k)
	);
	
	MusicCounter u2(
		.iClock(Clock_6k),
		.count(BGM_Count)
	);
	

endmodule


module FrequencyConvert(
    input iClock_50,
    output oClock_6k
);

reg [23:0] count_50M;
reg oClock_6k_reg;

always @(posedge iClock_50) begin
    if (count_50M == 24'd8333) begin
        count_50M <= 0;
        oClock_6k_reg <= 1'b1;
    end else begin
        count_50M <= count_50M + 1;
		  oClock_6k_reg <= 1'b0;
    end
end

assign oClock_6k = oClock_6k_reg;

endmodule


module MusicCounter(
    input iClock,
    output reg[16:0] count
);

always @(posedge iClock) begin
    if (count == 17'd113403) begin
        count <= 0;
    end else begin
        count <= count + 1;
    end
end

endmodule

