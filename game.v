module game
	(
		CLOCK_50,						//	On Board 50 MHz
		KEY,							// Reset
		
		HEX0,
		HEX1,
		HEX2,
		HEX3,
		HEX4,
		VGA_CLK,   						//	VGA Clock
		VGA_HS,							//	VGA H_SYNC
		VGA_VS,							//	VGA V_SYNC
		VGA_BLANK_N,						//	VGA BLANK
		VGA_SYNC_N,						//	VGA SYNC
		VGA_R,   						//	VGA Red[9:0]
		VGA_G,	 						//	VGA Green[9:0]
		VGA_B,   						//	VGA Blue[9:0]
		
		AUD_ADCDAT,
		AUD_BCLK,
		AUD_ADCLRCK,
		AUD_DACLRCK,
		FPGA_I2C_SDAT,
		PS2_CLK,
		PS2_DAT,
		
		AUD_XCK,
		AUD_DACDAT,
		FPGA_I2C_SCLK
	);

	input			CLOCK_50;				//	50 MHz
	input       [3:0] KEY;
				
	output			VGA_CLK;   				//	VGA Clock
	output			VGA_HS;					//	VGA H_SYNC
	output			VGA_VS;					//	VGA V_SYNC
	output			VGA_BLANK_N;				//	VGA BLANK
	output			VGA_SYNC_N;				//	VGA SYNC
	output	[7:0]	VGA_R;   				//	VGA Red[7:0] Changed from 10 to 8-bit DAC
	output	[7:0]	VGA_G;	 				//	VGA Green[7:0]
	output	[7:0]	VGA_B;   				//	VGA Blue[7:0]
	
	input	AUD_ADCDAT;
	inout	AUD_BCLK;
	inout	AUD_ADCLRCK;
	inout	AUD_DACLRCK;
	inout	FPGA_I2C_SDAT;
	inout PS2_CLK;
	inout PS2_DAT;
	
	output AUD_XCK;							// Audio
	output AUD_DACDAT;
	output FPGA_I2C_SCLK;
	
	output [6:0] HEX0;
	output [6:0] HEX1;
	output [6:0] HEX2;
	output [6:0] HEX3;
	output [6:0] HEX4;

	reg [2:0] colour;
	reg [8:0] x;
	reg [7:0] y;
	reg [3:0] counterplayerx;				// Plot player
	reg [3:0] counterplayery;	
	reg [2:0] counterobject1x;				// Plot object
	reg [2:0] counterobject1y;	
	reg [2:0] counterobject2x;
	reg [2:0] counterobject2y;
	reg [2:0] counterobject3x;
	reg [2:0] counterobject3y;
	reg [2:0] counterobject4x;
	reg [2:0] counterobject4y;
	reg [2:0] counterobject5x;
	reg [2:0] counterobject5y;
	reg [8:0] counterblackx;
	reg [7:0] counterblacky;
	reg [1:0] counterlinex;
	reg [7:0] counterliney;
	reg plotplayer;
	reg plotobject1;
	reg plotobject2;
	reg plotobject3;
	reg plotobject4;
	reg plotobject5;
	reg plotblack;
	reg plotline;
	
	wire [3:0] displaynumber0;
	wire [3:0] displaynumber1;
	wire [3:0] displaynumber2;
	reg [3:0] displaynumber3;
	wire [3:0] displaynumber4;
	reg display0on;
	reg display1on;
	reg display2on;
	reg display3on;
	reg display4on;
	
	wire [5:0] PS2_State;
	wire ireset;
	
	assign ireset = !KEY[0];
	assign displaynumber4 = {2'b00, life};
	
	reg writeEn;
	reg wren;
	
	wire [15:0] idata1, idata2, idata3, idata4, idata5, idata6, idata7, idata8, idata9;
	wire [15:0] odata1, odata2, odata3, odata4, odata5, odata6, odata7, odata8, odata9;
	
	menu x0 (.iclock(CLOCK_50), .ireset(ireset), .iPS2_State(PS2_State),
            .odata1(idata1), .odata2(idata2), .odata3(idata3), .odata4(idata4), .odata5(idata5), .odata6(idata6), .odata7(idata7), .odata8(idata8), .odata9(idata9));
				
	Keyboard_Audio x10 (.CLOCK_50(CLOCK_50), .KEY(KEY[1:0]), .AUD_ADCDAT(AUD_ADCDAT), .AUD_BCLK(AUD_BCLK), .AUD_ADCLRCK(AUD_ADCLRCK), .AUD_DACLRCK(AUD_DACLRCK), 
								  .FPGA_I2C_SDAT(FPGA_I2C_SDAT), .PS2_CLK(PS2_CLK), .PS2_DAT(PS2_DAT), .AUD_XCK(AUD_XCK), .AUD_DACDAT(AUD_DACDAT), .FPGA_I2C_SCLK(FPGA_I2C_SCLK), .iState(PS2_State));
								  
	hexdisplay x11 (.number(displaynumber0), .HEX(HEX0), .displayon(display0on));
	hexdisplay x12 (.number(displaynumber1), .HEX(HEX1), .displayon(display1on));
	hexdisplay x13 (.number(displaynumber2), .HEX(HEX2), .displayon(display2on));
	hexdisplay x14 (.number(displaynumber3), .HEX(HEX3), .displayon(display3on));
	hexdisplay x15 (.number(displaynumber4), .HEX(HEX4), .displayon(display4on));
	
	scoreconverter x16 (.iclock(CLOCK_50), .ireset(ireset), .iscore(score), .onumber0(displaynumber0), .onumber1(displaynumber1), .onumber2(displaynumber2));

// input	[4:0] address;
//	input	clock;
//	input [15:0] data;
//	input	wren;
//	output [15:0] q;
	
	memory x1 (.address(5'b00000), .clock(CLOCK_50), .data(idata1), .wren(wren), .q(odata1)); 
	memory x2 (.address(5'b00001), .clock(CLOCK_50), .data(idata2), .wren(wren), .q(odata2)); 
	memory x3 (.address(5'b00010), .clock(CLOCK_50), .data(idata3), .wren(wren), .q(odata3)); 
	memory x4 (.address(5'b00011), .clock(CLOCK_50), .data(idata4), .wren(wren), .q(odata4)); 
	memory x5 (.address(5'b00100), .clock(CLOCK_50), .data(idata5), .wren(wren), .q(odata5)); 
	memory x6 (.address(5'b00101), .clock(CLOCK_50), .data(idata6), .wren(wren), .q(odata6)); 
	memory x7 (.address(5'b00110), .clock(CLOCK_50), .data(idata7), .wren(wren), .q(odata7)); 
	memory x8 (.address(5'b00111), .clock(CLOCK_50), .data(idata8), .wren(wren), .q(odata8)); 
	memory x9 (.address(5'b01000), .clock(CLOCK_50), .data(idata9), .wren(wren), .q(odata9)); 
	
	reg [2:0] gamestate;
	reg [9:0] score;
	reg [1:0] life;
	reg [1:0] position;
	reg [9:0] data1;
	reg [9:0] data2;
	reg [9:0] data3;
	reg [9:0] data4;
	reg [9:0] data5;
	
	reg [23:0] counter;
	reg counterdone;
	reg [19:0]wrencounter;
	
	always @(posedge CLOCK_50) begin
		if (ireset)
		begin
		
			gamestate <= 0;
			score <= 0;
			life <= 0;
			position <= 0;
			data1 <= 0;
			data2 <= 0;
			data3 <= 0;
			data4 <= 0;
			data5 <= 0;
		
		end
		else if(!wren)
		begin
		
		gamestate <= odata1[2:0];
		score <= odata2[9:0];
		life <= odata3[1:0];
		position <= odata4[1:0];
		data1 <= odata1[9:0];
		data2 <= odata2[9:0];
		data3 <= odata3[9:0];
		data4 <= odata4[9:0];
		data5 <= odata4[9:0];
		
		end
	end
	
	always @(posedge CLOCK_50)
    begin
        if (ireset)
        begin
            wrencounter <= 0;
            wren <= 0;
        end
        else if(wrencounter < 20'b11110100001001011111)
        begin
            wrencounter <= wrencounter + 1'b1;
        end
		  else
				wrencounter <= 0;
				wren <= !wren;
    end
	
	

	
	
	always@ (posedge CLOCK_50)
	begin
		if (ireset)
		begin
	
			counter <= 0;
			counterdone <= 0;
			writeEn <= 0;
	
			colour <= 0;
			x <= 0;
			y <= 0;
			counterplayerx <= 0;
			counterplayery <= 0;	
			counterobject1x <= 0;
			counterobject1y <= 0;	
			counterobject2x <= 0;
			counterobject2y <= 0;
			counterobject3x <= 0;
			counterobject3y <= 0;
			counterobject4x <= 0;
			counterobject4y <= 0;
			counterobject5x <= 0;
			counterobject5y <= 0;
			counterblackx <= 0;
			counterblacky <= 0;
			counterlinex <= 0;
			counterliney <= 0;
			plotplayer <= 0;
			plotobject1 <= 0;
			plotobject2 <= 0;
			plotobject3 <= 0;
			plotobject4 <= 0;
			plotobject5 <= 0;
			plotblack <= 0;
			plotline <= 0;
	
		end
		else 
		begin
		
		if (counter < 24'b100110001001110000011111)
		begin
			counter <= counter + 1'b1;
		end
		else
		begin
			counter <= 0;
			counterdone <= 1;
			writeEn <= 1;
			
			plotplayer <= 1;
			plotobject1 <= 1;
			plotobject2 <= 1;
			plotobject3 <= 1;
			plotobject4 <= 1;
			plotobject5 <= 1;
			plotblack <= 1;
			plotline <= 1;
			counterplayerx <= 0;
			counterplayery <= 0;	
			counterobject1x <= 0;
			counterobject1y <= 0;	
			counterobject2x <= 0;
			counterobject2y <= 0;
			counterobject3x <= 0;
			counterobject3y <= 0;
			counterobject4x <= 0;
			counterobject4y <= 0;
			counterobject5x <= 0;
			counterobject5y <= 0;
			counterblackx <= 0;
			counterblacky <= 0;
			counterlinex <= 0;
			counterliney <= 0;

			

		end
		
		if (counterdone == 1)
		begin
			
			case (gamestate)
			
				2'b01: begin
					
					display0on <= 0;
					display1on <= 0;
					display2on <= 0;
					display3on <= 1;
					display4on <= 0;
					
					displaynumber3 <= 4'b0001;
					
					counterdone <= 0;
					writeEn <= 0;
				
				end
				2'b10: begin
				
					display0on <= 0;
					display1on <= 0;
					display2on <= 0;
					display3on <= 1;
					display4on <= 0;
				
					displaynumber3 <= 4'b0010;
					
					counterdone <= 0;
					writeEn <= 0;
				
				end
				2'b11: begin
				
					display0on <= 1;
					display1on <= 1;
					display2on <= 1;
					display3on <= 0;
					display4on <= 1;
					
					displaynumber3 <= 0;
				
					if (plotblack)
					begin
						colour <= 3'b000;
						x <= counterblackx;
						y <= counterblacky;
						if (counterblackx < 9'b101100111)
						begin
							counterblackx <= counterblackx + 1'b1;
						end
						else if (counterblacky < 8'b11101111)
						begin
							counterblacky <= counterblacky + 1'b1;
							counterblackx <= 0;
						end
						else
						begin
							counterblackx <= 0;
							counterblacky <= 0;
							plotblack <= 0;
						end
					
					end
				
					else if (plotplayer)
					begin
						colour <= 3'b111;
						x <= 6'b100101 * position + 7'b1110101 + counterplayerx;
						y <= 8'b11001100 + counterplayery;
						if (counterplayerx < 4'b1011)
						begin
							counterplayerx <= counterplayerx + 1'b1;
						end
						else if (counterplayery < 4'b1011)
						begin
							counterplayery <= counterplayery + 1'b1;
							counterplayerx <= 0;
						end
						else
						begin
							counterplayerx <= 0;
							counterplayery <= 0;
							plotplayer <= 0;
						end
					
					end
					
					else if (plotobject1 && odata5[8])
					begin
						if (odata5[9])
						begin
							colour <= 3'b001;
						end
						else
						begin
							colour <= 3'b100;
						end
						x <= 6'b100101 * odata5[1:0] + 7'b1111000 + counterobject1x;
						y <= 8'b11101010 - 3'b110 * odata5[7:2] + counterobject1y;
						if (counterobject1x < 3'b101)
						begin
							counterobject1x <= counterobject1x + 1'b1;
						end
						else if (counterobject1y < 3'b101)
						begin
							counterobject1y <= counterobject1y + 1'b1;
							counterobject1x <= 0;
						end
						else
						begin
							counterobject1x <= 0;
							counterobject1y <= 0;
							plotobject1 <= 0;
						end
					
					end
					
					else if (plotobject2 && odata6[8])
					begin
						if (odata6[9])
						begin
							colour <= 3'b001;
						end
						else
						begin
							colour <= 3'b100;
						end
						x <= 6'b100101 * odata6[1:0] + 7'b1111000 + counterobject2x;
						y <= 8'b11101010 - 3'b110 * odata6[7:2] + counterobject2y;
						if (counterobject2x < 3'b101)
						begin
							counterobject2x <= counterobject2x + 1'b1;
						end
						else if (counterobject2y < 3'b101)
						begin
							counterobject2y <= counterobject2y + 1'b1;
							counterobject2x <= 0;
						end
						else
						begin
							counterobject2x <= 0;
							counterobject2y <= 0;
							plotobject2 <= 0;
						end
					
					end
					
					else if (plotobject3 && odata7[8])
					begin
						if (odata7[9])
						begin
							colour <= 3'b001;
						end
						else
						begin
							colour <= 3'b100;
						end
						x <= 6'b100101 * odata7[1:0] + 7'b1111000 + counterobject3x;
						y <= 8'b11101010 - 3'b110 * odata7[7:2] + counterobject3y;
						if (counterobject3x < 3'b101)
						begin
							counterobject3x <= counterobject3x + 1'b1;
						end
						else if (counterobject3y < 3'b101)
						begin
							counterobject3y <= counterobject3y + 1'b1;
							counterobject3x <= 0;
						end
						else
						begin
							counterobject3x <= 0;
							counterobject3y <= 0;
							plotobject3 <= 0;
						end
					
					end
					
					else if (plotobject4 && odata8[8])
					begin
						if (odata8[9])
						begin
							colour <= 3'b001;
						end
						else
						begin
							colour <= 3'b100;
						end
						x <= 6'b100101 * odata8[1:0] + 7'b1111000 + counterobject4x;
						y <= 8'b11101010 - 3'b110 * odata8[7:2] + counterobject4y;
						if (counterobject4x < 3'b101)
						begin
							counterobject4x <= counterobject4x + 1'b1;
						end
						else if (counterobject4y < 3'b101)
						begin
							counterobject4y <= counterobject4y + 1'b1;
							counterobject4x <= 0;
						end
						else
						begin
							counterobject4x <= 0;
							counterobject4y <= 0;
							plotobject4 <= 0;
						end
					
					end
					
					else if (plotobject5 && odata9[8])
					begin
						if (odata9[9])
						begin
							colour <= 3'b001;
						end
						else
						begin
							colour <= 3'b100;
						end
						x <= 6'b100101 * odata9[1:0] + 7'b1111000 + counterobject5x;
						y <= 8'b11101010 - 3'b110 * odata9[7:2] + counterobject5y;
						if (counterobject5x < 3'b101)
						begin
							counterobject5x <= counterobject5x + 1'b1;
						end
						else if (counterobject5y < 3'b101)
						begin
							counterobject5y <= counterobject5y + 1'b1;
							counterobject5x <= 0;
						end
						else
						begin
							counterobject5x <= 0;
							counterobject5y <= 0;
							plotobject5 <= 0;
						end
					
					end
					
					else if (plotline)
					begin
						
						colour <= 3'b111;
						x <= 7'b1101000 + 6'b100101 * counterlinex;
						y <= counterliney;
						if (counterlinex < 2'b11)
						begin
							counterlinex <= counterlinex + 1'b1;
						end
						else if (counterliney < 8'b11101111)
						begin
							counterliney <= counterliney + 1'b1;
							counterlinex <= 0;
						end
						else
						begin
							counterlinex <= 0;
							counterliney <= 0;
							plotline <= 0;
						end
					
					end
					
					else
					begin
						counterdone <= 0;
						writeEn <= 0;
					end

				end
				
			endcase
	
		
		end
		end
	
	end
	
	
	

	
	
	// Create an Instance of a VGA controller - there can be only one!
	// Define the number of colours as well as the initial background
	// image file (.MIF) for the controller.
	vga_adapter VGA(
			.resetn(!ireset),
			.clock(CLOCK_50),
			.colour(colour),
			.x(x),
			.y(y),
			.plot(writeEn),
			/* Signals for the DAC to drive the monitor. */
			.VGA_R(VGA_R),
			.VGA_G(VGA_G),
			.VGA_B(VGA_B),
			.VGA_HS(VGA_HS),
			.VGA_VS(VGA_VS),
			.VGA_BLANK(VGA_BLANK_N),
			.VGA_SYNC(VGA_SYNC_N),
			.VGA_CLK(VGA_CLK));
		defparam VGA.RESOLUTION = "320x240";
		defparam VGA.MONOCHROME = "FALSE";
		defparam VGA.BITS_PER_COLOUR_CHANNEL = 1;
		defparam VGA.BACKGROUND_IMAGE = "black.mif";
			
	
	
endmodule
