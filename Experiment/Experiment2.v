module game
	(
		CLOCK_50,						//	On Board 50 MHz
		KEY,							// Reset
		PS2_State,
		
		VGA_CLK,   						//	VGA Clock
		VGA_HS,							//	VGA H_SYNC
		VGA_VS,							//	VGA V_SYNC
		VGA_BLANK_N,						//	VGA BLANK
		VGA_SYNC_N,						//	VGA SYNC
		VGA_R,   						//	VGA Red[9:0]
		VGA_G,	 						//	VGA Green[9:0]
		VGA_B   						//	VGA Blue[9:0]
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
	reg plotplayer;
	reg plotobject1;
	reg plotobject2;
	reg plotobject3;
	reg plotobject4;
	reg plotobject5;
	reg plotblack;

	
	input [5:0] PS2_State;
	wire ireset;
	
	assign ireset = !KEY[0];
	
	reg writeEn;
	reg wren;
	

	wire [15:0] odata1, odata2, odata3, odata4, odata5, odata6, odata7, odata8, odata9;
	
	menu x0 (.iclock(CLOCK_50), .ireset(ireset), .iPS2_State(PS2_State),
            .odata1(odata1), .odata2(odata2), .odata3(odata3), .odata4(odata4), .odata5(odata5), .odata6(odata6), .odata7(odata7), .odata8(odata8), .odata9(odata9));
				
	

	
	reg [2:0] gamestate;
	reg [9:0] score;
	reg [1:0] life;
	reg [1:0] position;
	reg [9:0] data1;
	reg [9:0] data2;
	reg [9:0] data3;
	reg [9:0] data4;
	reg [9:0] data5;
	
	reg [31:0] counter;
	reg counterdone;
	reg [30:0]wrencounter;
	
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
        else if(wrencounter < 6'd999999)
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
			plotplayer <= 0;
			plotobject1 <= 0;
			plotobject2 <= 0;
			plotobject3 <= 0;
			plotobject4 <= 0;
			plotobject5 <= 0;
			plotblack <= 0;
	
		end
		else 
		begin
		
		if (counter < 7'd9999999)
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
			

		end
		
		if (counterdone == 1)
		begin
			
			case (gamestate)
			
				2'b01: begin
				
				
				
				
				end
				2'b10: begin
				
				
				
				
				end
				2'b11: begin
				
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
						x <= 2'd37 * position + 2'd80 + counterplayerx;
						y <= 3'd204 + counterplayery;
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
						x <= 2'd37 * odata5[1:0] + 2'd83 + counterobject1x;
						y <= 3'd234 - 1'd6 * odata5[7:2] + counterobject1y;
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
						x <= 2'd37 * odata6[1:0] + 2'd83 + counterobject2x;
						y <= 3'd234 - 1'd6 * odata6[7:2] + counterobject2y;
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
						x <= 2'd37 * odata7[1:0] + 2'd83 + counterobject3x;
						y <= 3'd234 - 1'd6 * odata7[7:2] + counterobject3y;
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
						x <= 2'd37 * odata8[1:0] + 2'd83 + counterobject4x;
						y <= 3'd234 - 1'd6 * odata8[7:2] + counterobject4y;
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
						x <= 2'd37 * odata9[1:0] + 2'd83 + counterobject5x;
						y <= 3'd234 - 1'd6 * odata9[7:2] + counterobject5y;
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
					
					else
					begin
						counterdone <= 0;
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
















module menu(iclock, ireset, iPS2_State, 
            odata1, odata2, odata3, odata4, odata5, odata6, odata7, odata8, odata9);

    input iclock; // clock
    input ireset; // reset
	 input [5:0] iPS2_State; // keyboard input
	 
    output wire [15:0] odata1;
	 output wire [15:0] odata2;
	 output wire [15:0] odata3;
	 output wire [15:0] odata4;
	 output wire [15:0] odata5;
	 output wire [15:0] odata6;
	 output wire [15:0] odata7;
	 output wire [15:0] odata8;
	 output wire [15:0] odata9;

    reg gameon, gameselect;
	 reg [1:0] gamestate; // state of display
	 wire [9:0] score; // culmulative score
    wire [1:0] life; // life count
	 
	 wire [5:0] distance1, distance2, distance3, distance4, distance5;
	 wire move;
	 wire [1:0] line1, line2, line3, line4, line5;
	 wire object1, object2, object3, object4, object5;
	 wire bool1, bool2, bool3, bool4, bool5;
	 wire done1, done2, done3, done4, done5;
	 wire [1:0] position;
	 wire gameover;
	 
	 
	 counter u0(.iclock(iclock), .ireset(ireset), .omove(move));

	 score u1(.iclock(iclock), .ireset(ireset), .igameon(gameon), .igameselect(gameselect), .i1distance(distance1), .i2distance(distance2), .i3distance(distance3), .i4distance(distance4), .i5distance(distance5), .imove(move), 
             .i1line(line1), .i2line(line2), .i3line(line3), .i4line(line4), .i5line(line5),
             .i1object(object1), .i2object(object2), .i3object(object3), .i4object(object4), .i5object(object5), .iposition(position), 
             .i1bool(bool1), .i2bool(bool2), .i3bool(bool3), .i4bool(bool4), .i5bool(bool5),
             .o1done(done1), .o2done(done2), .o3done(done3), .o4done(done4), .o5done(done5), .oscore(score), .olife(life), .ogameover(gameover));
				 
	 movement u2(.iclock(iclock), .ireset(ireset), .igameon(gameon), .igameselect(gameselect), .iPS2_State(iPS2_State), .oposition(position));

	 generator u3(.iclock(iclock), .ireset(ireset), .igameon(gameon), .igameselect(gameselect), .i1done(done1), .i2done(done2), .i3done(done3), .i4done(done4), .i5done(done5), .imove(move), 
                 .o1distance(distance1), .o2distance(distance2), .o3distance(distance3), .o4distance(distance4), .o5distance(distance5), 
                 .o1line(line1), .o2line(line2), .o3line(line3), .o4line(line4), .o5line(line5),
                 .o1object(object1), .o2object(object2), .o3object(object3), .o4object(object4), .o5object(object5),
                 .o1bool(bool1), .o2bool(bool2), .o3bool(bool3), .o4bool(bool4), .o5bool(bool5));

					  
					  
	 localparam menugame0 = 4'b0001,
               menugame1 = 4'b0010,
               menugame0_game1 = 4'b0011,
               menugame1_game0 = 4'b0100,
               game0 = 4'b0101,
               game1 = 4'b0110,
               game0enter = 4'b0111,
               game0exit = 4'b1000,
               game1enter = 4'b1001,
               game1exit = 4'b1010;
					
	 reg [3:0] current_state, next_state;
	 

    always@(*)
    begin
        gameon = 0;
        gameselect = 0;
		  gamestate = 0;
        case (current_state)

            menugame0: begin
					gamestate = 2'b01;
                if (iPS2_State == 6'b001000) // right
                next_state = menugame0_game1;
                else if(iPS2_State == 6'b100000) // enter
                next_state = game0enter;
                else
                next_state = menugame0;
            end

            menugame1: begin
					gamestate = 2'b10;
                if (iPS2_State == 6'b000100) // left
                next_state = menugame1_game0;
                else if(iPS2_State == 6'b100000) // enter
                next_state = game1enter;
                else
                next_state = menugame1;
            end

            menugame0_game1: begin
					gamestate = 2'b01;
                if (iPS2_State == 6'b000000) // release right
                next_state = menugame1;
                else
                next_state = menugame0_game1;
            end

            menugame1_game0: begin
					gamestate = 2'b10;
                if (iPS2_State == 6'b000000) // release left
                next_state = menugame0;
                else
                next_state = menugame1_game0;
            end

            game0: begin
					gamestate = 2'b11;
                if (iPS2_State == 6'b010000) // escape
                begin
                next_state = game0exit;
                gameon = 1;
                end
                else
                begin
                next_state = game0;
                gameon = 1;
                end
            end

            game1: begin
					gamestate = 2'b11;
                if (iPS2_State == 6'b010000) // escape
                begin
                next_state = game1exit;
                gameon = 1;
                gameselect = 1;
                end
                else
                begin
                next_state = game1;
                gameon = 1;
                gameselect = 1;
                end
            end

            game0enter: begin
					gamestate = 2'b01;
                if (iPS2_State == 6'b000000) // release enter
                begin
                next_state = game0;
                gameon = 1;
                end
                else
                next_state = game0enter;
            end

            game0exit: begin
					gamestate = 2'b11;
                if (iPS2_State == 6'b000000) // release escape
                next_state = menugame0;
                else
                begin
                next_state = game0exit;
                gameon = 1;
                end
            end

            game1enter: begin
					gamestate = 2'b10;
                if (iPS2_State == 6'b000000) // release enter
                begin
                next_state = game1;
                gameon = 1;
                gameselect = 1;
                end
                else
                next_state = game1enter;
            end

            game1exit: begin
					gamestate = 2'b11;
                if (iPS2_State == 6'b000000) // release enter
                next_state = menugame0;
                else
                begin
                next_state = game1exit;
                gameon = 1;
                gameselect = 1;
                end
            end

            default: next_state = menugame0;

        endcase
    end

    always@(posedge iclock)
    begin
        if(ireset || gameover) 
		  begin
            current_state <= menugame0;
		  end
        else
            current_state <= next_state;
    end
	 

  
	 
	 
	 
	 
		assign odata1 = {14'b00000000000000, gamestate};
			
		assign odata2 = {6'b000000, score};
			
		assign odata3 = {14'b00000000000000, life};
			
		assign odata4 = {14'b00000000000000, position};
			
		assign odata5 = {6'b000000, object1, bool1, distance1, line1};
			
		assign odata6 = {6'b000000, object2, bool2, distance2, line2};
			
		assign odata7 = {6'b000000, object3, bool3, distance3, line3};
			
		assign odata8 = {6'b000000, object4, bool4, distance4, line4};
			
		assign odata9 = {6'b000000, object5, bool5, distance5, line5};
		
	 
endmodule



module counter (iclock, ireset, omove);

    input iclock; // clock
    input ireset; // reset
    output reg omove;

    reg [23:0] counter;

    always @(posedge iclock)
    begin
			if (ireset)
			begin
				counter <= 0;
            omove <= 1;
			end
			
			else if (counter < 8'd99)
			begin
				counter <= counter + 1;
            omove <= 0;
			end
			else
			begin
				counter <= 0;
            omove <= 1;
			end
	end


endmodule


module generator(iclock, ireset, igameon, igameselect, i1done, i2done, i3done, i4done, i5done, imove, 
                 o1distance, o2distance, o3distance, o4distance, o5distance, 
                 o1line, o2line, o3line, o4line, o5line,
                 o1object, o2object, o3object, o4object, o5object,
                 o1bool, o2bool, o3bool, o4bool, o5bool);

    input iclock; // clock
    input ireset; // reset
    input igameon; // in game/menu
    input igameselect; // which game
    input i1done; // whether object finished its task early
    input i2done;
    input i3done;
    input i4done;
    input i5done;
    input imove; // move once

    output reg [5:0] o1distance; // position of generated object from base
    output reg [5:0] o2distance;
    output reg [5:0] o3distance;
    output reg [5:0] o4distance;
    output reg [5:0] o5distance;
    output reg [1:0] o1line; // line of generate object
    output reg [1:0] o2line;
    output reg [1:0] o3line;
    output reg [1:0] o4line;
    output reg [1:0] o5line;
    output reg o1object; // is object for bonus points (1) or obstacle (0)
    output reg o2object;
    output reg o3object;
    output reg o4object;
    output reg o5object;
    output reg o1bool; // whether the object is on screen
    output reg o2bool;
    output reg o3bool;
    output reg o4bool;
    output reg o5bool;

    reg [2:0] counter;
    reg newobject;
    reg [1:0] linecounter;

    always @(posedge iclock)
    begin
        if (ireset || linecounter == 2'b11 || !igameon)
        begin
            linecounter <= 2'b01;
        end
        else
        begin
            linecounter <= linecounter + 1;
        end
    end

    always @(posedge imove)
    begin
        if(!igameon || ireset)
        begin
				 o1distance <= 0; 
				 o2distance <= 0;
				 o3distance <= 0;
				 o4distance <= 0;
				 o5distance <= 0;
				 o1line <= 0;
				 o2line <= 0;
				 o3line <= 0;
				 o4line <= 0;
				 o5line <= 0;
				 o1object <= 0; 
				 o2object <= 0;
				 o3object <= 0;
				 o4object <= 0;
				 o5object <= 0;
				 o1bool <= 0; 
				 o2bool <= 0;
				 o3bool <= 0;
				 o4bool <= 0;
				 o5bool <= 0;
				 counter <= 3'b000;
				 newobject <= 0;

        end
        else if(igameon == 1 && igameselect == 0)
		  begin
        o1object = 1;
        o2object = 1;
        o3object = 1;
        o4object = 1;
        o5object = 0;
            if (counter == 3'b111)
            begin
                counter <= 3'b000;
                newobject <= 1;
            end
            else
            begin
                counter <= counter + 1;
            end

            if (o1distance == 6'b0 || i1done)
				begin
            o1bool <= 0;
            o1line <= 0;
				end
            else if (o1bool == 1)
				begin
            o1distance <= o1distance - 6'b000001;
				end
				
            if (o2distance == 6'b0 || i2done)
				begin
            o2bool <= 0;
            o2line <= 0;
				end
            else if (o2bool == 1)
				begin
            o2distance <= o2distance - 6'b000001;
				end

            if (o3distance == 6'b0 || i3done)
				begin
            o3bool <= 0;
            o3line <= 0;
				end
            else if (o3bool == 1)
				begin
            o3distance <= o3distance - 6'b000001;
				end

            if (o4distance == 6'b0 || i4done)
				begin
            o4bool <= 0;
            o4line <= 0;
				end
            else if (o4bool == 1)
				begin
            o4distance <= o4distance - 6'b000001;
				end

            if (o5distance == 6'b0 || i5done)
				begin
            o5bool <= 0;
            o5line <= 0;
				end
            else if (o5bool == 1)
				begin
            o5distance <= o5distance - 6'b000001;
				end

            if (newobject == 1)
            begin
                if (o1bool == 0)
					 begin
                    o1bool <= 1;
                    o1distance <= 6'b100111;
                    o1line <= linecounter;
                    newobject <= 0;
					 end
                else if (o2bool == 0)
					 begin
                    o2bool <= 1;
                    o2distance <= 6'b100111;
                    o2line <= linecounter;
                    newobject <= 0;
					 end
                else if (o3bool == 0)
					 begin
                    o3bool <= 1;
                    o3distance <= 6'b100111;
                    o3line <= linecounter;
                    newobject <= 0;
					 end
                else if (o4bool == 0)
					 begin
                    o4bool <= 1;
                    o4distance <= 6'b100111;
                    o4line <= linecounter;
                    newobject <= 0;
					 end
                else if (o5bool == 0)
					 begin
                    o5bool <= 1;
                    o5distance <= 6'b100111;
                    o5line <= linecounter;
                    newobject <= 0;
					 end
            end
        end




        else if(igameon == 1 && igameselect == 0)
		  begin
        o1object = 0;
        o2object = 0;
        o3object = 0;
        o4object = 0;
        o5object = 1;
            if (counter == 3'b111)
            begin
                counter <= 3'b000;
                newobject <= 1;
            end
            else
            begin
                counter <= counter + 1;
            end

            if (o1distance == 6'b0 || i1done)
				begin
            o1bool <= 0;
            o1line <= 0;
				end
            else if (o1bool == 1)
				begin
            o1distance <= o1distance - 6'b000001;
				end

            if (o2distance == 6'b0 || i2done)
				begin
            o2bool <= 0;
            o2line <= 0;
				end
            else if (o2bool == 1)
				begin
            o2distance <= o2distance - 6'b000001;
				end

            if (o3distance == 6'b0 || i3done)
				begin
            o3bool <= 0;
            o3line <= 0;
				end
            else if (o3bool == 1)
				begin
            o3distance <= o3distance - 6'b000001;
				end

            if (o4distance == 6'b0 || i4done)
				begin
            o4bool <= 0;
            o4line <= 0;
				end
            else if (o4bool == 1)
				begin
            o4distance <= o4distance - 6'b000001;
				end

            if (o5distance == 6'b0 || i5done)
				begin
            o5bool <= 0;
            o5line <= 0;
				end
            else if (o5bool == 1)
				begin
            o5distance <= o5distance - 6'b000001;
				end

            if (newobject == 1)
            begin
                if (o1bool == 0)
					 begin
                    o1bool <= 1;
                    o1distance <= 6'b100111;
                    o1line <= linecounter;
                    newobject <= 0;
					 end
                else if (o2bool == 0)
					 begin
                    o2bool <= 1;
                    o2distance <= 6'b100111;
                    o2line <= linecounter;
                    newobject <= 0;
					 end
                else if (o3bool == 0)
					 begin
                    o3bool <= 1;
                    o3distance <= 6'b100111;
                    o3line <= linecounter;
                    newobject <= 0;
					 end
                else if (o4bool == 0)
					 begin
                    o4bool <= 1;
                    o4distance <= 6'b100111;
                    o4line <= linecounter;
                    newobject <= 0;
					 end
                else if (o5bool == 0)
					 begin
                    o5bool <= 1;
                    o5distance <= 6'b100111;
                    o5line <= linecounter;
                    newobject <= 0;
					 end
            end
        end









    end
















endmodule



module movement(iclock, ireset, igameon, igameselect, iPS2_State, oposition);

    input iclock; // clock
    input ireset; // reset
    input igameon; // in game/menu
    input igameselect; // which game
	 input [5:0]iPS2_State; // keyboard input

    output reg [1:0]oposition; // position of player

    reg [2:0] current_state, next_state; 

    localparam loc10 = 3'b000,
               loc01 = 3'b001,
               loc11 = 3'b010,
               loc10_loc01 = 3'b011,
               loc01_loc10 = 3'b100,
               loc10_loc11 = 3'b101,
               loc11_loc10 = 3'b110;

    
    always@(*)
	 
	 
    if (igameon == 1)
    begin
        case (current_state)
            loc10: begin
                oposition = 2'b10;
                if (iPS2_State == 6'b000100) //left
                    next_state = loc10_loc01;
                    else if (iPS2_State == 6'b001000) //right
                    next_state = loc10_loc11;
                    else
                    next_state = loc10;
            end

            loc01: begin
                oposition = 2'b01;
                if (iPS2_State == 6'b001000) //right
                    next_state = loc01_loc10;
                    else
                    next_state = loc01;
            end

            loc11: begin
                oposition = 2'b11;
                if (iPS2_State == 6'b000100) //left
                    next_state = loc11_loc10;
                    else
                    next_state = loc11;
            end

            loc10_loc01: begin
                oposition = 2'b10;
                if (iPS2_State == 6'b000000) //release left
                    next_state = loc01;
                    else
                    next_state = loc10_loc01;
            end

            loc10_loc11: begin
                oposition = 2'b10;
                if (iPS2_State == 6'b000000) //release right
                    next_state = loc11;
                    else
                    next_state = loc10_loc11;
            end

            loc01_loc10: begin
                oposition = 2'b01;
                if (iPS2_State == 6'b000000) //release right
                    next_state = loc10;
                    else
                    next_state = loc01_loc10;
            end

            loc11_loc10: begin
                oposition = 2'b11;
                if (iPS2_State == 6'b000000) //release left
                    next_state = loc10;
                    else
                    next_state = loc11_loc10;
            end

            default: next_state = loc10;
        endcase
    end
	 else
	 begin
		oposition = 2'b10;
	 end
	 

    always@(posedge iclock)
    begin
        if(ireset) 
		  begin
            current_state <= loc10;
		  end
        else
            current_state <= next_state;
    end

endmodule


module score(iclock, ireset, igameon, igameselect, i1distance, i2distance, i3distance, i4distance, i5distance, imove, 
             i1line, i2line, i3line, i4line, i5line,
             i1object, i2object, i3object, i4object, i5object, iposition, 
             i1bool, i2bool, i3bool, i4bool, i5bool,
             o1done, o2done, o3done, o4done, o5done, oscore, olife, ogameover);

    input iclock; // clock
    input ireset; // reset
    input igameon; // in game/menu
    input igameselect; // which game
    input [5:0] i1distance; // position of generated object
    input [5:0] i2distance;
    input [5:0] i3distance;
    input [5:0] i4distance;
    input [5:0] i5distance;
    input [1:0] i1line; // line of generate object
    input [1:0] i2line;
    input [1:0] i3line;
    input [1:0] i4line;
    input [1:0] i5line;
    input i1object; // is object for bonus points (1) or obstacle (0)
    input i2object;
    input i3object;
    input i4object;
    input i5object;
    input i1bool; // whether the object is on screen
    input i2bool;
    input i3bool;
    input i4bool;
    input i5bool;
    input imove; // move once
    input [1:0]iposition; // position of player

    output reg o1done; // whether the object finished its task early
    output reg o2done;
    output reg o3done;
    output reg o4done;
    output reg o5done;
    output reg [9:0] oscore; // culmulative score
    output reg [1:0] olife; // life count
    output reg ogameover; // game is over
    
    reg [2:0] scoreweight; // weight of bonus points

 

//    always @(posedge i1bool)
//    begin
//        o1done <= 0;
//    end
//
//    always @(posedge i2bool)
//    begin
//        o2done <= 0;
//    end
//
//    always @(posedge i3bool)
//    begin
//        o3done <= 0;
//    end
//
//    always @(posedge i4bool)
//    begin
//        o4done <= 0;
//    end
//
//    always @(posedge i5bool)
//    begin
//        o5done <= 0;
//    end


	always @(posedge iclock)
	begin
		if (!igameon || ireset)
        begin

				ogameover <= 0; 

        end
	
        else if(olife == 2'b00)
        begin
            ogameover <= 1;
        end
	
	
	end









    always @(posedge imove)
    begin



        if (!igameon || ireset)
        begin

            
				o1done <= 0; 
				o2done <= 0;
				o3done <= 0;
				o4done <= 0;
				o5done <= 0;
				oscore <= 0;
				olife <= 2'b11; 
				scoreweight <= 3'b001;
				
				
				

        end
		  else 
		  begin
		  
		  
		  if (o1done)
		  begin
				o1done <= 0;
		  end
		  
		  if (o2done)
		  begin
				o2done <= 0;
		  end
		  
		  if (o3done)
		  begin
				o3done <= 0;
		  end
		  
		  if (o4done)
		  begin
				o4done <= 0;
		  end
		  
		  if (o5done)
		  begin
				o5done <= 0;
		  end
		  
		  
		  
		  
        

				oscore <= oscore + 1;
				

            if (iposition == i1line && (i1distance == 6'b000010 || i1distance == 6'b000011))
            begin
                if (i1object == 1)
                begin
                    scoreweight <= scoreweight + 1;
                    oscore <= oscore + scoreweight + 1;
                    o1done <= 1;
                end
                else
                begin
                    scoreweight <= 3'b001;
                    olife <= olife - 1;
                    o1done <= 1;
                end
            end

            if (iposition == i2line && (i2distance == 6'b000010 || i2distance == 6'b000011))
            begin
                if (i2object == 1)
                begin
                    scoreweight <= scoreweight + 1;
                    oscore <= oscore + scoreweight + 1;
                    o2done <= 1;
                end
                else
                begin
                    scoreweight <= 3'b001;
                    olife <= olife - 1;
                    o2done <= 1;
                end
            end

            if (iposition == i3line && (i3distance == 6'b000010 || i3distance == 6'b000011))
            begin
                if (i3object == 1)
                begin
                    scoreweight <= scoreweight + 1;
                    oscore <= oscore + scoreweight + 1;
                    o3done <= 1;
                end
                else
                begin
                    scoreweight <= 3'b001;
                    olife <= olife - 1;
                    o3done <= 1;
                end
            end

            if (iposition == i4line && (i4distance == 6'b000010 || i4distance == 6'b000011))
            begin
                if (i4object == 1)
                begin
                    scoreweight <= scoreweight + 1;
                    oscore <= oscore + scoreweight + 1;
                    o4done <= 1;
                end
                else
                begin
                    scoreweight <= 3'b001;
                    olife <= olife - 1;
                    o4done <= 1;
                end
            end

            if (iposition == i5line && (i5distance == 6'b000010 || i5distance == 6'b000011))
            begin
                if (i5object == 1)
                begin
                    scoreweight <= scoreweight + 1;
                    oscore <= oscore + scoreweight + 1;
                    o5done <= 1;
                end
                else
                begin
                    scoreweight <= 3'b001;
                    olife <= olife - 1;
                    o5done <= 1;
                end
            end
				
				
				
			
				if (oscore > 10'b1111100111)
				begin
					oscore <= 10'b1111100111;
				end
			
			
        


			end


    end




endmodule

