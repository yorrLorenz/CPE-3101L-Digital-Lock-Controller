// Roy Lorenz Cardenas, 23100340
// Dinzil Conejos, 22105284


`timescale 1ns / 1ps

module tb_DLC;

    
    reg CLK;
    reg nRESET;
    reg X;
    reg Y;
    reg LOCK;

    wire UNLOCK;
    wire GREEN;

    DLC uut (
        .CLK(CLK),
        .nRESET(nRESET),
        .X(X),
        .Y(Y),
        .LOCK(LOCK),
        .UNLOCK(UNLOCK),
        .GREEN(GREEN)
    );

	 
    initial begin
        CLK = 0;
        forever #5 CLK = ~CLK;
    end


    task idle;
        begin
            X = 0;
            Y = 0;
            @(negedge CLK);
        end
    endtask

    task pX;
        begin
            X = 1;
            Y = 0;
            @(negedge CLK);
        end
    endtask

    task pY;
        begin
            X = 0;
            Y = 1;
            @(negedge CLK);
        end
    endtask



    
    initial begin
        
        X = 0;
        Y = 0;
        LOCK = 0;
        nRESET = 0;

        
        #12;
        nRESET = 1;

        
        idle;		#10;
        idle;		#10;

        

        // X
        pX; 		#10;
        idle; 		#10;

        // Y
        pY;			#10;
        idle; 		#10;

        // X
        pX;   		#10;
        idle;		#10;

        // X
        pX;			#10;
        idle;		#10;

        // Y
        pY;			#30;
        
       
        pX;  		#10;      //  should reset
        

		  //wrong sequence
        pX;			#10;
		  idle;		#10;
        pY;			#10;	
        idle;		#10;
		  pY;			#10;	
        idle;		#10;
		  pX;			#10;
		  idle;		#10;
		  pX;			#10;
		  idle;		#10;
		  pY;			#20;
		  idle;		#10;
							

     
        $stop;
    end

endmodule
