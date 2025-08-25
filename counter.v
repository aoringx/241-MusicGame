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
			
			else if (counter < 24'b101111000011110111111111)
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