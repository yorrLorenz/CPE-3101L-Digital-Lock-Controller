// Roy Lorenz Cardenas, 23100340
// Dinzil Conejos, 22105284

module DLC (
    input  wire CLK,
    input  wire nRESET,
    input  wire X,
    input  wire Y,
    input  wire LOCK,

    output reg  UNLOCK,
    output reg  GREEN
);

    // Different states
    localparam S_IDLE   = 4'd0,
               A1       = 4'd1,
               A2       = 4'd2,
               B1       = 4'd3,
               B2       = 4'd4,
               C1       = 4'd5,
               C2       = 4'd6,
               D1       = 4'd7,
               D2       = 4'd8,
               U1       = 4'd9,
               U2       = 4'd10;

    reg [3:0] state, next_state;
	 
   // Possible Input combination
    wire [1:0] inputs;
    assign inputs = {X, Y};
    localparam ZZ = 2'b00, XX = 2'b10, YY = 2'b01, AA = 2'b11;
				// zz - idle gaps, xx - x pressed, yy - y pressed, aa - both pressed


    // State register
    always @(negedge CLK or negedge nRESET) begin
        if (!nRESET)
            state <= S_IDLE;
        else if (LOCK)
            state <= S_IDLE;
        else
            state <= next_state;
    end

    
    // Next State Logic
    always @(*) begin
        case (state)
            S_IDLE:   case (inputs)
                         XX: next_state = A1; // correct input goes to next case
                         default: next_state = S_IDLE;
                      endcase

            A1: case (inputs) // Makes sure switch goes down after input
                    ZZ: next_state = A2; 
                    XX: next_state = A1; 
                    default: next_state = S_IDLE;
                endcase

            A2: case (inputs)
                    YY: next_state = B1; // Correct input, go to next case
                    ZZ: next_state = A2; // no input, loop to self
                    default: next_state = S_IDLE;
                endcase

            B1: case (inputs) // Makes sure switch goes down after input
                    ZZ: next_state = B2; 
                    YY: next_state = B1;
                    default: next_state = S_IDLE;
                endcase

            B2: case (inputs)
                    XX: next_state = C1; // Correct input, go to next case
                    ZZ: next_state = B2; // no input, loop to self
                    default: next_state = S_IDLE;
                endcase

            C1: case (inputs) // Makes sure switch goes down after input
                    ZZ: next_state = C2;
                    XX: next_state = C1;
                    default: next_state = S_IDLE;
                endcase

            C2: case (inputs)
                    XX: next_state = D1; // Correct input, go to next case
                    ZZ: next_state = C2; // no input, loop to self
                    default: next_state = S_IDLE;
                endcase

            D1: case (inputs) // Makes sure switch goes down after input
                    ZZ: next_state = D2;
                    XX: next_state = D1;
                    default: next_state = S_IDLE;
                endcase

            D2: case (inputs)
                    YY: next_state = U1; // Correct input, go to next case
                    ZZ: next_state = D2; // no input, loop to self
                    default: next_state = S_IDLE;
                endcase

            U1, U2: case (inputs)
                        YY: next_state = U2;  // Turn green off
                        default: next_state = S_IDLE;
                     endcase

            default: next_state = S_IDLE;
        endcase
    end

    
    // LED output
    always @(*) begin
        UNLOCK = 1'b0;
        GREEN  = 1'b0;

        case (state)
            U1: begin UNLOCK = 1'b1; GREEN = 1'b1; end
            U2: begin UNLOCK = 1'b1; GREEN = 1'b0; end
        endcase
    end

endmodule
