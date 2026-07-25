`timescale 1ns / 1ps

module uart_tx(
    input clk,
    input rst_n,
    input tx_start,
    input s_tick,               // 16x oberstamp tick from baud gen
    input [7:0]tx_data,
    output reg tx_done,
    output reg tx
    );
    
    // State encoding
    localparam [1:0]IDLE = 2'b00,
                    START = 2'b01,
                    DATA = 2'b10,
                    STOP = 2'b11;
                    
    reg [1:0] state_reg, state_next;
    reg [3:0] s_reg, s_next;            // Keeps track of 16x tick per bit
    reg [2:0] n_reg, n_next;            // Keeps track of data bit sent (0 to 7)
    reg [7:0] b_reg, b_next;            // Shift register for data
    reg       tx_reg, tx_next;
    
    
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state_reg <= 0;
            s_reg <= 0;
            n_reg <= 0;
            b_reg <= 0;
            tx_reg <= 0;
        end else begin
            state_reg <= state_next;
            s_reg <= s_next;
            n_reg <= n_next;
            b_reg <= b_next;
            tx_reg <= tx_next;
        end
    end
    
    always @(*) begin
        state_next = state_reg;
        s_next = s_reg;
        n_next = n_reg;
        b_next = b_reg;
        tx_next = tx_reg;
        tx_done = 1'b0;
        
        case (state_reg)
            IDLE: begin
                tx_next = 1'b1;
                if (tx_start) begin
                    state_next = START;
                    s_next = 0;
                    b_next = tx_data;
                end
            end
            START: begin
                tx_next = 1'b0; // Start Bit Low
                if (s_tick) begin
                    if(s_reg == 15) begin
                        state_next = DATA;
                        s_next = 0;
                        n_next = 0;
                    end else begin
                        s_next = s_next + 1;
                    end
                end
            end
            DATA: begin
                tx_next = b_reg; // LSB
                if(s_tick) begin
                    if(s_reg == 15) begin
                        s_next = 0;
                        b_next = b_reg >> 1;
                        if (n_reg == 7) state_next = STOP;
                        else n_next = n_reg + 1;
                    end else begin
                        s_next = s_reg + 1;
                    end
                end
            end
            STOP: begin
                tx_next = 1'b1; // Stop bit is high
                if (s_tick) begin
                    if(s_reg == 15) begin
                        state_next = IDLE;
                        tx_done = 1'b1;   
                    end else begin
                        s_next = s_reg + 1;
                    end             
                end
            end
        endcase
    end
    
    always @(posedge clk) tx <= tx_reg;
    
endmodule
