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
	

            if (iposition == i1line && (i1distance == 6'b000100 || i1distance == 6'b000101) && o1done == 0)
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

            if (iposition == i2line && (i2distance == 6'b000100 || i2distance == 6'b000101) && o2done == 0)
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

            if (iposition == i3line && (i3distance == 6'b000100 || i3distance == 6'b000101 && o3done == 0))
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

            if (iposition == i4line && (i4distance == 6'b000100 || i4distance == 6'b000101) && o4done == 0)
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

            if (iposition == i5line && (i5distance == 6'b000100 || i5distance == 6'b000101) && o5done == 0)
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

