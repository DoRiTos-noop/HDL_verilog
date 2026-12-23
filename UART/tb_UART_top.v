`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/09/17 21:31:06
// Design Name: 
// Module Name: tb_UART_top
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


module tb_UART_top ();
    parameter CLK_FREQ   = 50000000;              // 50MHz
    parameter BAUD_RATE  = 115200;                // 테스트용 보레이트 (115200 bps)
    parameter CLK_PERIOD = 20;                    // 50MHz 클럭 주기 (20ns)

    reg clk;
    reg rst_n;
    
    // UART_tx
    reg        tx_start;
    reg  [7:0] tx_data;
    wire       tx;

    // UART_rx
    reg        rx;
    wire [7:0] rx_data;

    UART_top #(
        .CLK_FREQ(CLK_FREQ),
        .BAUD_RATE(BAUD_RATE)
    ) u_uart_top (
        .clk(clk),
        .rst_n(rst_n),
        .tx_start(tx_start),
        .tx_data(tx_data),
        .tx(tx),
        .rx(rx),
        .rx_data(rx_data)
    );

    always #(CLK_PERIOD / 2) clk = ~clk;

    always @(*) begin
        rx = tx;
    end

    initial begin
        clk         = 1'b0;
        rst_n       = 1'b0;
        tx_start    = 1'b0;
        tx_data     = 8'h00;
        rx          = 1'b1;

        #(CLK_PERIOD * 10);
        rst_n = 1'b1;
        #(CLK_PERIOD * 10);

        @(posedge clk);
        tx_data  = 8'hA5;
        tx_start = 1'b1;
        @(posedge clk);
        tx_start = 1'b0;

    end

endmodule