module conv_pipeline_stage1(
    input clk,
    input rst,
    input [15:0] data_in,
    output reg [15:0] data_out
);

always @(posedge clk or posedge rst)
begin
    if(rst)
        data_out <= 0;
    else
        data_out <= data_in;
end

endmodule
