`timescale 1ns / 1ps

module uart_top #(
    parameter CLK_FREQ = 50000000,       // Clock Frequency of 50MHz
    parameter BAUD_RATE = 115200        // Desired Baut Rate
    )(
    input clk,
    input rst_n,
    
    // Transmitter Interface
    input tx_start,
    input [7:0]tx_data,
    output tx_done,
    output tx,
    // Reciever Interface
    input rx,
    output rx_done,
    output [7:0]rx_data
    );
    
    wire tick;
    
    // Instantiation of other modules
    baud_rate_gen #(
        .CLK_FREQ(CLK_FREQ),
        .BAUD_RATE(BAUD_RATE)
    ) baud_gen_inst(
        .clk(clk),
        .rst_n(rst_n),
        .tick(tick)
    );
    
    uart_tx tx_inst(
        .clk(clk),
        .rst_n(rst_n),
        .tx_start(tx_start),
        .s_tick(tick),
        .tx_data(tx_data),
        .tx_done(tx_done),
        .tx(tx)
    );
    
    uart_rx rx_inst(
        .clk(clk),
        .rst_n(rst_n),
        .rx(rx),
        .s_tick(tick),
        .rx_done(rx_done),
        .rx_data(rx_data)
    );
endmodule
