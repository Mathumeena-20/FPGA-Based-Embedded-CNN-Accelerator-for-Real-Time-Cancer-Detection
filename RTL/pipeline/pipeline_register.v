module pipeline_register #(

parameter WIDTH = 16

)(

input clk,
input rst,

input [WIDTH-1:0] data_in,
input valid_in,

output reg [WIDTH-1:0] data_out,
output reg valid_out

);

////////////////////////////////////////////////////
// Pipeline Register
////////////////////////////////////////////////////

always @(posedge clk)
begin

    ////////////////////////////////////////////////
    // Reset
    ////////////////////////////////////////////////

    if(rst)
    begin

        data_out  <= 0;
        valid_out <= 0;

    end

    ////////////////////////////////////////////////
    // Pipeline Transfer
    ////////////////////////////////////////////////

    else
    begin

        data_out  <= data_in;
        valid_out <= valid_in;

    end

end

endmodule