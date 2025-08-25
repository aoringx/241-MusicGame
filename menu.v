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
        case (current_state)

            menugame0: begin
					gameon <= 0;
					gameselect <= 0;
					gamestate <= 2'b01;
                if (iPS2_State == 6'b001000) // right
                next_state = menugame0_game1;
                else if(iPS2_State == 6'b100000) // enter
                next_state = game0enter;
                else
                next_state = menugame0;
            end

            menugame1: begin
					gameon <= 0;
					gameselect <= 1;
					gamestate <= 2'b10;
                if (iPS2_State == 6'b000100) // left
                next_state = menugame1_game0;
                else if(iPS2_State == 6'b100000) // enter
                next_state = game1enter;
                else
                next_state = menugame1;
            end

            menugame0_game1: begin
					gameon <= 0;
					gameselect <= 0;
					gamestate <= 2'b01;
                if (iPS2_State == 6'b000000) // release right
                next_state = menugame1;
                else
                next_state = menugame0_game1;
            end

            menugame1_game0: begin
					gameon <= 0;
					gameselect <= 1;
					gamestate <= 2'b10;
                if (iPS2_State == 6'b000000) // release left
                next_state = menugame0;
                else
                next_state = menugame1_game0;
            end

            game0: begin
					gameon <= 1;
					gameselect <= 0;
					gamestate <= 2'b11;
                if (iPS2_State == 6'b010000) // escape
                begin
                next_state = game0exit;
                end
                else
                begin
                next_state = game0;
                end
            end

            game1: begin
					gameon <= 1;
					gameselect <= 1;
					gamestate <= 2'b11;
                if (iPS2_State == 6'b010000) // escape
                begin
                next_state = game1exit;
                end
                else
                begin
                next_state = game1;
                end
            end

            game0enter: begin
					gameon <= 0;
					gameselect <= 0;
					gamestate <= 2'b01;
                if (iPS2_State == 6'b000000) // release enter
                begin
                next_state = game0;
                end
                else
                next_state = game0enter;
            end

            game0exit: begin
					gameon <= 1;
					gameselect <= 0;
					gamestate <= 2'b11;
                if (iPS2_State == 6'b000000) // release escape
                next_state = menugame0;
                else
                begin
                next_state = game0exit;
                end
            end

            game1enter: begin
					gameon <= 0;
					gameselect <= 1;
					gamestate <= 2'b10;
                if (iPS2_State == 6'b000000) // release enter
                begin
                next_state = game1;
                end
                else
                next_state = game1enter;
            end

            game1exit: begin
					gameon <= 1;
					gameselect <= 1;
					gamestate <= 2'b11;
                if (iPS2_State == 6'b000000) // release escape
                next_state = menugame0;
                else
                begin
                next_state = game1exit;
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