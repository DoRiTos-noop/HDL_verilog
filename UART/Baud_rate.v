`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/09/17 21:23:29
// Design Name: 
// Module Name: Baud_rate
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module Baud_rate #(
    parameter CLK_FREQ = 125_000_000,
    parameter BAUD_RATE = 115_200
)(
    input  wire clk,
    input  wire rst_n,
    output reg  tick
);

    localparam COUNTER_MAX = CLK_FREQ / (BAUD_RATE*16);
    localparam WIDTH = $clog2(COUNTER_MAX);

    reg [WIDTH-1:0] counter;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            counter <= 0;
            tick    <= 1'b0;
        end else begin
            if (counter == COUNTER_MAX - 1) begin
                counter <= 0;
                tick    <= 1'b1;
            end else begin
                counter <= counter + 1;
                tick    <= 1'b0;
            end
        end
    end

endmodule
