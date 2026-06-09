module uart_tx(

input clk,

input tx_start,

input [7:0] tx_data,

output reg tx

);

always @(posedge clk)
begin

    if(tx_start)
    begin

        //////////////////////////////////////////////////////
        // Simple UART Transmission
        //////////////////////////////////////////////////////

        tx <= ~tx;

    end

    else
    begin

        tx <= 1'b1;
    end

end

endmodule