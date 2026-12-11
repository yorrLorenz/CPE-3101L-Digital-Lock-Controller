// Roy Lorenz Cardenas, 23100340
// Dinzil Conejos, 22105284

module ClockDivider (
    input  wire Clock_in,   //  input from board
    input  wire nReset,     
    input  wire Clk,        
    output reg  Clock_out   // divided clock
);

   
    localparam DIV_VALUE = 12_500_000;  

    reg [31:0] counter;

    // Falling-edge triggered + asynchronous reset
    always @(negedge Clk or negedge nReset) begin
        if (!nReset) begin
            counter    <= 0;
            Clock_out  <= 0;
        end 
        else begin
            if (counter == DIV_VALUE - 1) begin
                counter   <= 0;
                Clock_out <= ~Clock_out;   
            end 
            else begin
                counter <= counter + 1;
            end
        end
    end

endmodule
