// Digital controller: out is 1 only when reset is off and enable, input_a, input_b are all 1.
`timescale 1ns/1ns
`default_nettype none
module controller (
    input  wire clk,
    input  wire reset,     // synchronous, active high, priority over enable
    input  wire enable,
    input  wire input_a,
    input  wire input_b,
    output reg  out        // registered, updates on rising clock edge
);
    always @(posedge clk) begin
        if (reset)
            out <= 1'b0;
        else
            out <= enable & input_a & input_b;
    end
endmodule
`default_nettype wire
