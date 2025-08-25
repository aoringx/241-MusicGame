module movement(iclock, ireset, igameon, igameselect, iPS2_State, oposition);

    input iclock; // clock
    input ireset; // reset
    input igameon; // in game/menu
    input igameselect; // which game
	 input [5:0]iPS2_State; // keyboard input

    output reg [1:0]oposition; // position of player

    reg [3:0] current_state, next_state; 

    localparam loc10 = 1'd0,
               loc01 = 1'd1,
               loc11 = 1'd2,
               loc10_loc01 = 1'd3,
               loc01_loc10 = 1'd4,
               loc10_loc11 = 1'd5,
               loc11_loc10 = 1'd6;

    
    always@(*)
    if (igameon == 1 && igameselect == 0)
    begin
        oposition = 2'b00;
        case (current_state)
            loc10: begin
                oposition = 2'b10;
                if (iPS2_State == 6'b000001) //up
                    next_state = loc10_loc01;
                    else if (iPS2_State == 6'b000010) //down
                    next_state = loc10_loc11;
                    else
                    next_state = loc10;
            end

            loc01: begin
                oposition = 2'b01;
                if (iPS2_State == 6'b000010) //down
                    next_state = loc01_loc10;
                    else
                    next_state = loc01;
            end

            loc11: begin
                oposition = 2'b11;
                if (iPS2_State == 6'b000001) //up
                    next_state = loc11_loc10;
                    else
                    next_state = loc11;
            end

            loc10_loc01: begin
                oposition = 2'b10;
                if (iPS2_State == 6'b000000) //release up
                    next_state = loc01;
                    else
                    next_state = loc10_loc01;
            end

            loc10_loc11: begin
                oposition = 2'b10;
                if (iPS2_State == 6'b000000) //release down
                    next_state = loc11;
                    else
                    next_state = loc10_loc11;
            end

            loc01_loc10: begin
                oposition = 2'b01;
                if (iPS2_State == 6'b000000) //release down
                    next_state = loc10;
                    else
                    next_state = loc01_loc10;
            end

            loc11_loc10: begin
                oposition = 2'b11;
                if (iPS2_State == 6'b000000) //release up
                    next_state = loc10;
                    else
                    next_state = loc11_loc10;
            end

            default: next_state = loc10;
        endcase
    end

    else if (igameon == 1 && igameselect == 1)
    begin
        oposition = 2'b00;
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

    always@(posedge iclock)
    begin
        if(ireset) 
            current_state <= loc10;
        else
            current_state <= next_state;
    end

endmodule