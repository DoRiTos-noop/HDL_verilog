`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/09/13 13:33:43
// Design Name: 
// Module Name: UART_rx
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


module UART_rx(
    input  wire clk,
    input  wire rst_n,
    
    input  wire tick,           // 1비트당 16번 신호를 보냄
    input  wire rx,             // RX 핀
    output reg [7:0] rx_data    // 수신 완료된 8비트 데이터
);

    localparam [1:0] IDLE  = 2'b00, START = 2'b01, DATA  = 2'b10, STOP  = 2'b11;

    reg [1:0] state;
    reg [3:0] tick_count;
    reg [2:0] bit_count;
    reg [7:0] data_reg;

    // Double Flip-Flop Synchronizer
    reg rx_sync_0, rx_sync_1;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            rx_sync_0 <= 1'b1;
            rx_sync_1 <= 1'b1;
        end else begin
            rx_sync_0 <= rx;
            rx_sync_1 <= rx_sync_0;
        end
    end

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state        <= IDLE;
            tick_count   <= 0;
            bit_count    <= 0;
            rx_data      <= 8'h00;
            data_reg <= 8'h00;
            
        end else begin
            case (state)
                IDLE: begin
                    if (!rx_sync_1) begin
                        state <= START;
                        tick_count <= 0;
                    end
                end

                START: begin
                    if (tick) begin
                        if (tick_count == 7) begin
                            state <= DATA;
                            tick_count <= 0;
                            bit_count <= 0;
                        end else begin
                            tick_count <= tick_count + 1;
                        end
                    end
                end

                DATA: begin
                    if (tick) begin
                        if (tick_count == 15) begin
                            tick_count <= 0;
                            data_reg[bit_count] <= rx_sync_1;
                            if (bit_count == 7) begin
                                state <= STOP;
                            end else begin
                                bit_count <= bit_count + 1;
                            end
                        end else begin
                            tick_count <= tick_count + 1;
                        end
                    end
                end

                STOP: begin
                    if (tick) begin
                        if (tick_count == 15) begin
                            state <= IDLE;
                            rx_data <= data_reg;
                        end else begin
                            tick_count <= tick_count + 1;
                        end
                    end
                end
            endcase
        end
    end

endmodule
