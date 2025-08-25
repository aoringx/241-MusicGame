module hexdisplay(number, HEX, displayon);
	
	input [3:0] number;
	output reg [6:0] HEX;
	input displayon;
	
	
	
	always @(*)
	begin
	
		if (!displayon) begin
			HEX = 7'b1111111;
		end
		else begin
	
		case (number)
		
			4'b0000: HEX = 7'b1000000;
			
			4'b0001: HEX = 7'b1111001;
			
			4'b0010: HEX = 7'b0100100;
			
			4'b0011: HEX = 7'b0110000;
			
			4'b0100: HEX = 7'b0011001;
	
			4'b0101: HEX = 7'b0010010;
	
			4'b0110: HEX = 7'b0000010;
			
			4'b0111: HEX = 7'b1111000;
			
			4'b1000: HEX = 7'b0000000;
			
			4'b1001: HEX = 7'b0010000;
			
			default: HEX = 7'b1111111;
	
		endcase
		
		end
		
	end
	
//	assign HEX[0] = displayon&((~SW[0]&SW[1]&SW[2]&SW[3])|(SW[0]&SW[1] & ~SW[2]&SW[3])|(~SW[0]& ~SW[1]&SW[2]& ~SW[3])|(~SW[0]& SW[1]& ~SW[2]& ~SW[3]));
//	
//	assign HEX[1] = displayon&((~SW[0]&SW[1]&~SW[2]&SW[3])|(SW[0]&~SW[1]&~SW[2]&SW[3])|(~SW[0]&~SW[1]&SW[2]&~SW[3])|(SW[0]&SW[1]&~SW[2]&~SW[3])|(SW[0]&~SW[1]&~SW[2]&~SW[3])|(~SW[0]&~SW[1]&~SW[2]&~SW[3]));
//	
//	assign HEX[2] = displayon&((SW[0]&~SW[1]&SW[2]&SW[3])|(SW[0]&SW[1]&~SW[2]&~SW[3])|(SW[0]&~SW[1]&~SW[2]&~SW[3])|(~SW[0]&~SW[1]&~SW[2]&~SW[3]));
//	
//	
//	assign HEX[3] = displayon&((~SW[0]&SW[1]&SW[2]&SW[3])|(SW[0]&SW[1] & ~SW[2]&SW[3])|(~SW[0]&~SW[1]&~SW[2]&SW[3])|(SW[0]&~SW[1]&SW[2]&SW[3])|(~SW[0]&~SW[1]&~SW[2]&~SW[3]));
//	
//	assign HEX[4] = displayon&((~SW[0]&SW[1]&SW[2]&SW[3])|(~SW[0]&~SW[1]&SW[2]&SW[3])|(SW[0]&SW[1] & ~SW[2]&SW[3])|(~SW[0]&SW[1] & ~SW[2]&SW[3])|(~SW[0]&~SW[1]&~SW[2]&SW[3])|(~SW[0]&SW[1]&SW[2]&~SW[3]));
//	
//	assign HEX[5] = displayon&((~SW[0]&SW[1]&SW[2]&SW[3])|(SW[0]&~SW[1]&SW[2]&SW[3])|(~SW[0]&~SW[1]&SW[2]&SW[3])|(~SW[0]&~SW[1]&~SW[2]&SW[3])|(~SW[0]&SW[1]&~SW[2]&~SW[3]));
//	
//	assign HEX[6] = displayon&((~SW[0]&SW[1]&SW[2]&SW[3])|(SW[0]&SW[1]&SW[2]&SW[3])|(~SW[0]&~SW[1]&~SW[2]&SW[3])|(SW[0]&SW[1]&~SW[2]&~SW[3]));
	
endmodule
