`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/09/13 13:30:01
// Design Name: 
// Module Name: UART_tx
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


module UART_tx(
    input  wire clk,
    input  wire rst_n,
    
    input  wire tick,               // 1비트당 16번 신호를 보냄
    input  wire tx_start,           // 송신 시작 신호
    input  wire [7:0] tx_data,      // 전송할 8비트   
    output reg tx                   // TX 핀
);

    localparam [1:0] IDLE  = 2'b00, START = 2'b01, DATA  = 2'b10, STOP  = 2'b11;

    reg [1:0] state;
    reg [1:0] tick_count;   // 16번의 틱 카운트 (1비트 전송 시간)
    reg [2:0] bit_count;    // 데이터 비트 인덱스 (0~7)
    reg [7:0] data_reg;     // 전송할 8비트

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state      <= IDLE;
            tx         <= 1'b1;
            tick_count <= 0;
            bit_count  <= 0;
            data_reg   <= 8'h00;
            
        end else begin
            case (state)
                IDLE: begin
                    tx <= 1'b1;
                    if (tx_start) begin
                        state <= START;
                        data_reg <= tx_data;
                        tick_count <= 0;
                    end
                end

                START: begin
                    tx <= 1'b0;
                    if (tick) begin
                        if (tick_count == 15) begin
                            state <= DATA;
                            tick_count <= 0;
                            bit_count <= 0;
                        end else begin
                            tick_count <= tick_count + 1;
                        end
                    end
                end

                DATA: begin
                    tx <= data_reg[bit_count];
                    if (tick) begin
                        if (tick_count == 15) begin
                            tick_count <= 0;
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
                    tx <= 1'b1;
                    if (tick) begin
                        if (tick_count == 15) begin
                            state   <= IDLE;
                        end else begin
                            tick_count <= tick_count + 1;
                        end
                    end
                end
            endcase
        end
    end

endmodule
