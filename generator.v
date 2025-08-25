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
        if (ireset || linecounter < 2'b10 || !igameon)
        begin
            linecounter <= 2'b00;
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

            if (o1distance == 6'b0 || i1done == 1)
				begin
            o1bool <= 0;
            o1line <= 2'b00;
				end
            else if (o1bool == 1)
				begin
            o1distance <= o1distance - 6'b000001;
				end
				
            if (o2distance == 6'b0 || i2done == 1)
				begin
            o2bool <= 0;
            o2line <= 2'b00;
				end
            else if (o2bool == 1)
				begin
            o2distance <= o2distance - 6'b000001;
				end

            if (o3distance == 6'b0 || i3done == 1)
				begin
            o3bool <= 0;
            o3line <= 2'b00;
				end
            else if (o3bool == 1)
				begin
            o3distance <= o3distance - 6'b000001;
				end

            if (o4distance == 6'b0 || i4done == 1)
				begin
            o4bool <= 0;
            o4line <= 2'b00;
				end
            else if (o4bool == 1)
				begin
            o4distance <= o4distance - 6'b000001;
				end

            if (o5distance == 6'b0 || i5done == 1)
				begin
            o5bool <= 0;
            o5line <= 2'b00;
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




        else if(igameon == 1 && igameselect == 1)
		  begin
        o1object = 0;
        o2object = 0;
        o3object = 0;
        o4object = 1;
        o5object = 1;
            if (counter == 3'b100)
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
            o1line <= 2'b0;
				end
            else if (o1bool == 1)
				begin
            o1distance <= o1distance - 6'b000001;
				end

            if (o2distance == 6'b0 || i2done)
				begin
            o2bool <= 0;
            o2line <= 2'b0;
				end
            else if (o2bool == 1)
				begin
            o2distance <= o2distance - 6'b000001;
				end

            if (o3distance == 6'b0 || i3done)
				begin
            o3bool <= 0;
            o3line <= 2'b0;
				end
            else if (o3bool == 1)
				begin
            o3distance <= o3distance - 6'b000001;
				end

            if (o4distance == 6'b0 || i4done)
				begin
            o4bool <= 0;
            o4line <= 2'b0;
				end
            else if (o4bool == 1)
				begin
            o4distance <= o4distance - 6'b000001;
				end

            if (o5distance == 6'b0 || i5done)
				begin
            o5bool <= 0;
            o5line <= 2'b0;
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