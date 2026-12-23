`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/09/13 13:21:22
// Design Name: 
// Module Name: UART_top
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


module UART_top #(
    parameter CLK_FREQ = 125_000_000,
    parameter BAUD_RATE = 115_200
)(
    input  wire clk,
    input  wire rst_n,

    // UART_tx
    input  wire tx_start,
    input  wire [7:0] tx_data,
    output wire tx,

    // UART_rx
    input  wire rx,
    output wire [7:0] rx_data
);

    wire tick;

    Baud_rate #(
        .CLK_FREQ(CLK_FREQ),
        .BAUD_RATE(BAUD_RATE)
    ) u_baud_gen (
        .clk(clk),
        .rst_n(rst_n),
        .tick(tick)
    );

    UART_tx u_tx (
        .clk(clk),
        .rst_n(rst_n),
        .tick(tick),
        .tx_start(tx_start),
        .tx_data(tx_data),
        .tx(tx)
    );

    UART_rx u_rx (
        .clk(clk),
        .rst_n(rst_n),
        .tick(tick),
        .rx(rx),
        .rx_data(rx_data)
    );

endmodule