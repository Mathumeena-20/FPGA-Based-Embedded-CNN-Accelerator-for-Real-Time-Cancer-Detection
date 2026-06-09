module voltage_scaling_controller(
    input clk,
    input rst,
    input [31:0] data_in,
    output reg [31:0] data_out
);

always @(posedge clk or posedge rst)
begin
    if(rst)
        data_out <= 0;
    else
        data_out <= data_in;
end

endmodule
