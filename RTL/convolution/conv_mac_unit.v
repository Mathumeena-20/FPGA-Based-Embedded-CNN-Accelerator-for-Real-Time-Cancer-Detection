module conv_mac_unit(
    input clk,
    input rst,
    input [7:0] a,
    input [7:0] b,
    output reg [31:0] mac_out
);

always @(posedge clk or posedge rst)
begin
    if(rst)
        mac_out <= 0;
    else
        mac_out <= mac_out + (a * b);
end

endmodule
