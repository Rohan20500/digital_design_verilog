`timescale 1ns / 1ps

module baud_rate_gen #(
    parameter CLK_FREQ = 50000000,       // Clock Frequency of 50MHz
    parameter BAUD_RATE = 115200        // Desired Baud Rate
    )(
    input clk,
    input rst_n,
    output reg tick
    );
    
    // Calculation of 16x stamping tick
    localparam MAX_COUNT = CLK_FREQ / (BAUD_RATE * 16);
    localparam WIDTH = $clog2(MAX_COUNT);
    
    reg [WIDTH-1:0]counter;
    
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            counter <= 0;
            tick <= 0;
        end else begin
            if (counter == (MAX_COUNT -1)) begin
                counter <= 0;
                tick <= 1;
            end else begin
                counter <= counter + 1; 
                tick <= 0;
            end
        end
    end
endmodule
