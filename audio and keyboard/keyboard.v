module keyboard(
    input iPS2_Clock,
	 input [7:0] data2,
	 input keyPressed,
    output reg [5:0] oState
);

// Define states
localparam  IDLE = 5'b00000,
				W_STATE = 5'b00001,
				S_STATE = 5'b00010,
				A_STATE = 5'b00011,
				D_STATE = 5'b00100,
				ESC_STATE = 5'b00101,
				ENTER_STATE = 5'b00110,
				KEYPRESSED = 5'b01110,
				WAIT = 5'b01111,
				DELAY = 5'b10000;

// Define state register
reg [4:0] currentState;
reg [4:0] State;

// State transition and output logic
always @(*) begin
    case(State)
        IDLE: begin
            case(data2)
                8'h1D: currentState = W_STATE;
                8'h1B: currentState = S_STATE;
                8'h1C: currentState = A_STATE;
                8'h23: currentState = D_STATE;
                8'h76: currentState = ESC_STATE;
                8'h5A: currentState = ENTER_STATE;
                default: currentState = KEYPRESSED; // No Input
            endcase
        end
        W_STATE: begin
				if(data2 == 8'hF0)
					currentState = KEYPRESSED;
				else	begin
					currentState = W_STATE;		  		
					end
		  end
        S_STATE: begin
				if(data2 == 8'hF0)
					currentState = KEYPRESSED;
				else begin
					currentState = S_STATE;
					end
		  end
        A_STATE: begin
		  		
				if(data2 == 8'hF0)
					currentState = KEYPRESSED;
				else begin
					currentState = A_STATE;
					end
		  end
        D_STATE: begin
				if(data2 == 8'hF0)
					currentState = KEYPRESSED;
				else begin
					currentState = D_STATE;
					end
		  end
        ESC_STATE: begin
				if(data2 == 8'hF0)
					currentState = KEYPRESSED;
				else begin
					currentState = ESC_STATE;
					end
		  end
        ENTER_STATE:begin
				if(data2 == 8'hF0)
					currentState = KEYPRESSED;
				else begin
					currentState = ENTER_STATE;
					end
		  end
		  KEYPRESSED:begin
				if(keyPressed)
					currentState = WAIT;
				else begin
					currentState = KEYPRESSED;
					end
		  end
		  WAIT: begin
				if(keyPressed)
					currentState = IDLE;
				else
					currentState = WAIT;
		  end

		  default: currentState = KEYPRESSED;
    endcase
end

always @(*) begin
oState = 6'b000000;
    case(State)
        IDLE: oState = 6'b000000;
        W_STATE: oState = 6'b000001;
        S_STATE: oState = 6'b000010;
        A_STATE: oState = 6'b000100;
        D_STATE: oState = 6'b001000;
        ESC_STATE: oState = 6'b010000;
        ENTER_STATE: oState = 6'b100000;
		  KEYPRESSED: oState = 6'b000000;
		  WAIT: oState = 6'b000000;
    endcase
end


always@(posedge iPS2_Clock)
   begin
       State <= currentState;
   end

endmodule
