module adaptive_pool(
    input clk,
    input rst,
    input [7:0] data_in,
    input mode,
    output reg [7:0] data_out
);

always @(posedge clk or posedge rst)
begin
    if(rst)
        data_out <= 0;
    else
    begin
        if(mode)
            data_out <= data_in >> 1;
        else
            data_out <= data_in;
    end
end

endmodule
