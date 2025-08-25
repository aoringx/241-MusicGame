module scoreconverter(iclock, ireset, iscore, onumber0, onumber1, onumber2);

input iclock;
input ireset;
input [9:0] iscore;

output reg [3:0] onumber0;
output reg [3:0] onumber1;
output reg [3:0] onumber2;

reg [3:0] number0;
reg [3:0] number1;
reg [3:0] number2;

reg [9:0] score;

always@ (posedge iclock)

if (ireset) begin
	
	onumber0 <= 0;
	onumber1 <= 0;
	onumber2 <= 0;
	number0 <= 0;
	number1 <= 0;
	number2 <= 0;
	score <= 0;


end else begin

	if (score != 0) begin
		score <= score - 1'b1;
		
		
		if (number0 < 4'b1001) begin
			number0 <= number0 + 1'b1;
		end
		else if (number1 < 4'b1001) begin
			number0 <= 0;
			number1 <= number1 + 1'b1;
		end else begin
			number0 <= 0;
			number1 <= 0;
			number2 <= number2 + 1'b1;
		end
	

	
	end
	else begin
	onumber0 <= number0;
	onumber1 <= number1;
	onumber2 <= number2;
	number0 <= 0;
	number1 <= 0;
	number2 <= 0;
	score <= iscore;
	end
	end



endmodule
