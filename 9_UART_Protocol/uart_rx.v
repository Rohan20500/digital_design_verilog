`timescale 1ns / 1ps

module uart_rx(
    input clk,
    input rst_n,
    input rx,
    input s_tick,           // 16x overstamp tick
    output reg rx_done,
    output reg [7:0] rx_data
    );
    
    localparam [1:0]IDLE = 2'b00,
                    START = 2'b01,
                    DATA = 2'b10,
                    STOP = 2'b11;
                    
    reg [1:0] state_reg, state_next;
    reg [3:0] s_reg, s_next;                // 16x tick counter
    reg [2:0] n_reg, n_next;                // Bit counter
    reg [7:0] b_reg, b_next;                // Shift register for incoming bits
    
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state_reg <= IDLE;
            s_reg <= 0;
            n_reg <= 0;
            b_reg <= 0;
        end else begin
            state_reg <= state_next;
            s_reg <= s_next;
            n_reg <= n_next;
            b_reg <= b_next;
        end
    end
    
    always @(*) begin
        state_next = state_reg;
        s_next = s_reg;
        n_next = n_reg;
        b_next = b_reg;
        rx_done = 1'b0;
        
        case (state_reg)
            IDLE: begin
                if(~rx) begin               // Detect Start bit (falling edge)
                    state_next = START;
                    s_next = 0;
                end
            end
            START: begin
                if (s_tick) begin
                    if (s_reg == 7) begin
                        state_next = DATA;
                        s_next = 0;
                        n_next = 0;
                    end else begin
                        s_next = s_reg + 1;
                    end
                end
            end
            DATA: begin
                if (s_tick) begin
                    if (s_reg == 15) begin
                        s_next = 0;
                        b_next = {rx, b_reg[7:1]};
                        if (n_reg == 7) state_next = STOP;
                        else n_next = n_reg + 1;
                    end else begin
                        s_next = s_reg + 1;
                    end
                end
            end
            STOP: begin
                if (s_tick) begin
                    if (s_reg == 15) begin
                        state_next = IDLE;
                        rx_done = 1'b1;
                    end else begin
                        s_next = s_reg + 1;
                    end
                end
            end
        endcase
    end
    
    always @(posedge clk) rx_data <= b_reg;
endmodule
