module conv_feature_buffer(
    input clk,
    input rst,
    input [15:0] feature_in,
    output reg [15:0] feature_out
);

always @(posedge clk or posedge rst)
begin
    if(rst)
        feature_out <= 0;
    else
        feature_out <= feature_in;
end

endmodule
