module conv2d_core(
    input clk,
    input rst,
    input [7:0] pixel,
    input [7:0] weight,
    output reg [15:0] conv_out
);

always @(posedge clk or posedge rst)
begin
    if(rst)
        conv_out <= 0;
    else
        conv_out <= pixel * weight;
end

endmodule
