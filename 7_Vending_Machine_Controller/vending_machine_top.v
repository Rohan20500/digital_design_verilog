module vending_machine(
	input clk,
	input rst_n,				// Active low reset
	input cancel,				// If the customer asks to cancel the purchase after inserting the coin
	input coin_valid, 			// Strobe signal to ensure that the coin is physically present
	input [2:0]select,			// The item to be selected
	input [4:0]inserted_amt,		// The amount inserted by customer

	output reg [2:0]product,		// Whether to pull out the produce
	output reg [4:0]change_amt		// The amount of change needed to return
);


	// Product Price
	localparam Price_A = 5'd5,  Price_B = 5'd10,  Price_C = 5'd15,  Price_D = 5'd20;

	// Maximum Amount processed by the machine
	localparam MAX_amt = 5'd20;

	// Finite States
	localparam IDLE = 2'b00,
		   VEND = 2'b01,
		   RETURN_CHANGE = 2'b10;

	// interconnect wires and states
	reg [1:0] current_state, next_state;
	reg [4:0] current_balance, next_balance;
	reg [4:0] product_cost;
	reg [2:0] selected_product;
	
	
	// 1. Balance Tracking and Product Cost selection
	always @(*) begin
		case(selected_product)
			3'b001: product_cost = Price_A;
			3'b010: product_cost = Price_B;
			3'b011: product_cost = Price_C;
			3'b100: product_cost = Price_D;
			default: product_cost = 5'd0;
		endcase
	end


	// 2. State Register Logic
	always @(posedge clk or negedge rst_n) begin
		if(!rst_n) begin
			current_state <= IDLE;
			selected_product <= 3'b000;
			current_balance <= 5'd0;
		end 
		else begin
			current_state <= next_state;
			current_balance <= next_balance;

			if(current_state == IDLE) selected_product <= select;
			else if(current_state == RETURN_CHANGE) selected_product <= 3'b000;
		end
	end

	
	// 3. Next State Logic && Balance Accumulation Logic
	always @(*) begin
		next_state = current_state;
		next_balance = current_balance;
		
		case(current_state)
			IDLE: begin
				if(cancel) next_state = RETURN_CHANGE;
				else if(coin_valid) begin
					if((current_balance + inserted_amt)<= MAX_amt) next_balance = current_balance + inserted_amt;
					else next_balance = current_balance;
				end else if((current_balance>=product_cost) && (product_cost>0)) next_state = VEND;
			end
			VEND: begin
				next_state = RETURN_CHANGE;
				next_balance = current_balance - product_cost;
			end
			RETURN_CHANGE: begin
				next_state = IDLE;
				next_balance = 5'd0;
			end
			default: next_state = IDLE;
		endcase
	end

	// 4. Output State Logic
	always @(*) begin
		product = 3'b000;
		change_amt = 5'd0;
		case(current_state)
			VEND: product = selected_product;
			RETURN_CHANGE: change_amt = current_balance;
			default: begin
                		product    = 3'b000;
                		change_amt = 5'd0;
            		end
		endcase
	end
endmodule