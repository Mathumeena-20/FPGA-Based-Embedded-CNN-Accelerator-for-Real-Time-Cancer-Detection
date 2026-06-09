module dense_top(

input clk,
input rst,

input [15:0] data_in,
input valid_in,

output reg [1:0] class_out,
output reg class_valid

);

always @(posedge clk) begin

if(rst) begin

class_out <= 0;
class_valid <= 0;

end

else begin

if(valid_in) begin

if(data_in > 16'd100)

class_out <= 2'b01;

else

class_out <= 2'b00;

class_valid <= 1'b1;

end

else begin

class_valid <= 0;

end

end

end

endmodule