module conv_multi_channel(
    input clk,
    input rst,
    input [7:0] ch1,ch2,ch3,
    output reg [15:0] out
);

always @(posedge clk or posedge rst)
begin
    if(rst)
        out <= 0;
    else
        out <= ch1 + ch2 + ch3;
end

endmodule
