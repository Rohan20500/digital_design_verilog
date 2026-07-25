`timescale 1ns / 1ps

module uart_tb;

    // parameters
    localparam CLK_FREQ = 50_000_000;       // 50 MHz system clock
    localparam BAUD_RATE = 115_200;         // Baud rate
    localparam CLK_PERIOD = 20;             // 1000ns
    
    // Derived period for 1 bit at 115200 Baud (~8.68 us)
    localparam BIT_PERIOD = 1_000_000_000 / BAUD_RATE;      // In nano sec
    
    // System signals
    bit clk;
    bit rst_n;
    
    // Instantiation of Interface
    uart_if u_if();
    
    // Clock Generation
    always #(CLK_PERIOD/2) clk = ~clk;
    
    // Instantiation of dut
    uart_top #(
        .CLK_FREQ(CLK_FREQ),
        .BAUD_RATE(BAUD_RATE)
    ) dut (
        .clk(clk),
        .rst_n(rst_n),
        .tx_start(u_if.tx_start),
        .tx_data(u_if.tx_data),
        .tx_done(u_if.tx_done),
        .tx(u_if.tx),
        .rx(u_if.rx),
        .rx_done(u_if.rx_done),
        .rx_data(u_if.rx_data)
    );
    
    // Verification Tasks & Verification Environment
    
    // Logic flag to enable/disable dynamic wire loopback
    bit loopback_en = 0;
    bit rx_driver = 1'b1; // Testbench driver for manual RX testing
    
    always_comb begin
        if (loopback_en) u_if.rx = u_if.tx;
        else u_if.rx = rx_driver; // Route manual testbench control
    end
    
    
    // Task to apply system reset
    task automatic reset_dut();
        rst_n = 1'b0;
        u_if.tx_start = 1'b0;
        u_if.tx_data = 8'h0;
        rx_driver = 1'b1;         // IDLE state of RX line is HIGH
        #(CLK_PERIOD *4);
        rst_n = 1;
        #(CLK_PERIOD *2);
    endtask
    
    // Task to test the Transmitter
    task automatic test_transmitter(input bit [7:0] data_to_send);
        bit [7:0] captured_data;
        
        $display("[TX TEST] Sending 0x%h signal to test DUT TX", data_to_send);
        
        @(posedge clk);
        u_if.tx_data = data_to_send;
        u_if.tx_start = 1'b1;
        @(posedge clk);
        u_if.tx_start = 0;
        
        // Wait for the start bit
        @(negedge u_if.tx);
        
        // Move to the middle of the start bit to align tracking
        #(BIT_PERIOD/2);
        
        // Loop through 8 bit of data
        for(int i=0; i<8; i++) begin
            #BIT_PERIOD;
            captured_data[i] = u_if.tx;
        end
        
        // Wait for tx_done flag
        @(posedge u_if.tx_done);
        
        // Verify the results
        assert(captured_data == data_to_send)
            $display("[TX SUCCESS] Data Transmitted Succesfully. Captured Data = 0x%h", captured_data);
        else
            $error("[TX ERROR] Captured Data = 0x%h | Expected Data = 0x%h ", captured_data, data_to_send);
    endtask
    
    // Task to test Reciever
    task automatic test_rx(input bit [7:0] data_to_inject);
        $display("[RX TEST] Injecting serial bitstream 0x%h in DUT for RX test", data_to_inject);
        
        fork
            // Branch 1: The Serial Bit Stream Driver Thread
            begin
                @(posedge clk);
                #(CLK_PERIOD / 4); // Small offset to avoid setup/hold race conditions
    
                // Drive Start Bit (LOW)
                rx_driver = 1'b0;
                #BIT_PERIOD;
        
                // Drive 8 bit data
                for(int i=0; i<8; i++) begin
                    rx_driver = data_to_inject[i];
                    #BIT_PERIOD;
                end
        
                // Drive Stop Bit (HIGH)
                rx_driver = 1'b1;
                #BIT_PERIOD;
            end
            
            // Branch 2: The Monitor & Timeout Validation Thread
            begin
                fork : rx_timeout_block
                    begin
                        @(posedge u_if.rx_done);
                        assert(u_if.rx_data == data_to_inject)
                            $display("[RX SUCCESS] Data recieved successfully: 0x%h", u_if.rx_data);
                        else
                            $error("[RX ERROR] Data expected: 0x%h | Data got: 0x%h ",data_to_inject, u_if.rx_data);
                    end
                    begin
                        #(BIT_PERIOD * 14); // Time out buffer
                        $error("[RX ERROR] TIMEOUT! | rx_done was not triggered");
                    end
                join_any
                disable rx_timeout_block; // Clearing the loosing branch of fork
            end
        join
    endtask
    
    // Main Stimulus Procedural Block
    
    initial begin
        $display("--------------------------------------------------");
        $display("Starting SystemVerilog Testbench for UART Core...");
        $display("--------------------------------------------------");
        
        reset_dut();
        
        // Running hardware checks
        test_transmitter(8'hA5);    // Send alternating pattern 10100101
        #(BIT_PERIOD * 2);
        
        test_transmitter(8'h41);    // Send ASCII character 'A'
        #(BIT_PERIOD * 5);
        
        test_rx(8'h5A);             // Feed 01011010 into the hardware RX
        #(BIT_PERIOD * 2);
        
        test_rx(8'hFF);             // Feed all 1s down the pipeline
        #(BIT_PERIOD * 5);
        
        // Runnibng a loopback testing
        $display("[DUT TEST] Loopback Test");
        loopback_en = 1'b1;
        
        fork
            begin
                u_if.tx_data = 8'h2D;
                u_if.tx_start = 1;
                @(posedge clk);
                u_if.tx_start = 0;
            end
            begin
                fork : loopback_timeout
                    begin
                        @(posedge u_if.rx_done);
                        if(u_if.rx_data == 8'h2D)
                            $display("[LOOPBACK SUCCESS] Dynamic loopback passed 0x2D safely.");
                        else
                            $error("[LOOPBACK ERROR] Mismatched loopback data: 0x%h", u_if.rx_data);
                    end
                    begin
                        #(BIT_PERIOD * 12);
                        $error("[LOOPBACK ERROR] TIMEOUT! Loopback failed to finish.");
                    end
                join_any
                disable loopback_timeout;
            end
        join
        
        loopback_en = 0; // Turn off loopback
        
        #(BIT_PERIOD * 5);
        $display("--------------------------------------------------");
        $display("All SystemVerilog UART Verification Completed.");
        $display("--------------------------------------------------");
        $finish;
    end
endmodule
