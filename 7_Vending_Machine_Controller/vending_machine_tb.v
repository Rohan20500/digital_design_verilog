`timescale 1ns / 1ps

module vending_machine_tb;
	reg clk;
	reg rst_n;				// Active low reset
	reg cancel;				// If the customer asks to cancel the purchase after inserting the coin
	reg coin_valid; 			// Strobe signal to ensure that the coin is physically present
	reg [2:0]select;			// The item to be selected
	reg [4:0]inserted_amt;			// The amount inserted by customer

	wire [2:0]product;			// Whether to pull out the produce
	wire [4:0]change_amt;			// The amount of change needed to return


	vending_machine uut (
		.clk(clk),
		.rst_n(rst_n),
		.cancel(cancel),
		.coin_valid(coin_valid),
		.select(select),
		.inserted_amt(inserted_amt),
		.product(product),
		.change_amt(change_amt)
	);

	
	// Clock generation
	always #10 clk = ~clk;

	initial begin
		clk = 0;
		cancel = 0;
		coin_valid = 0;
		select = 3'b000;
		inserted_amt = 5'd0;
		rst_n = 0; // Reset is made enabled
		// Waiting for some time
		#30; 
		@(negedge clk);
		rst_n = 1; // Reset is disabled
        
        
        	// CASE 1: Buy Product A (Cost: 5) with Exact Amount (5)
        	$display("[TIME: %0t] Starting Scenario 1: Exact amount for Product A", $time);
		@(negedge clk);
        	select = 3'b001;	// Select Product A
        	inserted_amt = 5'd5;	// Insert $5
        	coin_valid = 1;

        	@(negedge clk);		// Wait 1 clock cycle
        	coin_valid = 0;		// Clear strobe
        
        	@(posedge clk);		// Machine should be in VEND state here
		#2;			// A slight wait to let the value settle
        	$display("[VEND] Product Out: %b (Expected: 001)", product);
        
        	@(posedge clk);		// Machine should be in RETURN_CHANGE state here
		#2;			// A slight wait to let the value settle
        	$display("[CHANGE] Amt Returned: %d (Expected: 0)", change_amt);

		@(posedge clk); 	// Let it turn back to state IDLE
        	#20;

        	// CASE 2: Buy Product C (Cost: 15) with Excess Amount (10 + 10 = 20)
        	$display("[TIME: %0t] Starting Scenario 2: Excess amount for Product C", $time);
		@(negedge clk);
        	select = 3'b011;	// Select Product C
        	inserted_amt = 5'd10;	// Insert first $10 coin
        	coin_valid = 1;

        	@(negedge clk);
        	coin_valid = 0;
        
		@(negedge clk);
        	inserted_amt = 5'd10;	// Insert second $10 coin (Total balance becomes 20)
        	coin_valid = 1;

		@(negedge clk);
        	coin_valid = 0;        
        
        	@(posedge clk);		// Machine transitions to VEND
		#2;			// Letting the state to settle
        	$display("[VEND] Product Out: %b (Expected: 011)", product);
        
		@(posedge clk);		// Machine transitions to RETURN_CHANGE
		#2;			// Letting the state to settle
        	$display("[CHANGE] Amt Returned: %d (Expected: 5)", change_amt);

		@(posedge clk);		// Let it settle in IDLE
        	#20;

        	// CASE 3: Insert Money and Cancel
        	$display("[TIME: %0t] Starting Scenario 3: Insertion and Cancellation", $time);
		@(negedge clk);
        	select = 3'b100;	// Select Product D (Cost: 20)
        	inserted_amt = 5'd10;	// Insert $10
        	coin_valid = 1;

        	@(negedge clk);
        	coin_valid = 0;
        
        	@(negedge clk);
        	cancel = 1;		// Hit cancel button

		@(negedge clk);
        	cancel = 0;
        
        	//@(posedge clk);		// Machine skipped VEND, went straight to RETURN_CHANGE
		wait (uut.current_state == uut.RETURN_CHANGE);
		#2;

        	$display("[CANCEL] Product Out: %b (Expected: 000)", product);
        	$display("[CANCEL] Refunded Amt: %d (Expected: 10)", change_amt);
        
        	#40;
        	$display("[TIME: %0t] Simulation complete.", $time);
        	$finish;
		
	end
endmodule
