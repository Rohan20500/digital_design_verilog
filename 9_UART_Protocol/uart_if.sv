interface uart_if;
    
    logic tx_start;
    logic tx_done;
    logic tx;
    logic [7:0]tx_data;
    
    logic rx;
    logic rx_done;
    logic [7:0]rx_data;
    
endinterface
