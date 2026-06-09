module pool_pipeline(
    input clk,
    input rst,
    input [7:0] data_in,
    output reg [7:0] data_out
);

reg [7:0] stage1, stage2;

always @(posedge clk or posedge rst)
begin
    if(rst)
    begin
        stage1 <= 0;
        stage2 <= 0;
        data_out <= 0;
    end
    else
    begin
        stage1 <= data_in;
        stage2 <= stage1;
        data_out <= stage2;
    end
end

endmodule
