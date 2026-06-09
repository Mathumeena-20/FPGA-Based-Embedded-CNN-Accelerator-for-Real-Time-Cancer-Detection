module relu_top(

input clk,
input rst,

input [15:0] data_in,
input valid_in,

output reg [15:0] data_out,
output reg valid_out

);

always @(posedge clk) begin

if(rst) begin

data_out <= 0;
valid_out <= 0;

end

else begin

if(valid_in) begin

if(data_in[15] == 1'b1)

data_out <= 0;

else

data_out <= data_in;

valid_out <= 1;

end

else begin

valid_out <= 0;

end

end

end

endmodule