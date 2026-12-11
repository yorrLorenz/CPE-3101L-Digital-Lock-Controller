// Roy Lorenz Cardenas, 23100340
// Dinzil Conejos, 22105284

module top (
    input  wire Clock_in,  //Clock from board
    input  wire nReset, 
    input  wire X,
    input  wire Y,
    input  wire LOCK,

    output wire SlowClock,   // Clock after going thru ClockDivider module
    output wire GREEN,
    output wire UNLOCK
);

    ClockDivider CD1 (         // Calling clock divider module
        .Clock_in(Clock_in),	//Using the value from the board
        .nReset(nReset),
		  .Clk(Clock_in),
        .Clock_out(SlowClock)
    );

    DLC u2 (                   // Calling DLC module
        .CLK(SlowClock),       // Using the clock value from Clock divider
        .nRESET(nReset),
        .X(X),
        .Y(Y),
        .LOCK(LOCK),
        .GREEN(GREEN),
        .UNLOCK(UNLOCK)
    );

endmodule
