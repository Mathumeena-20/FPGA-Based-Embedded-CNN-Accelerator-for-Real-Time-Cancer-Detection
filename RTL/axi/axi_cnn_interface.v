module axi_cnn_interface(

input clk,
input rst,

input [31:0] axi_data_in,
input axi_valid,

output reg [7:0] pixel_out,
output reg pixel_valid

);

always @(posedge clk)
begin

    if(rst)
    begin
        pixel_out <= 0;
        pixel_valid <= 0;
    end

    else
    begin

        if(axi_valid)
        begin
            pixel_out <= axi_data_in[7:0];
            pixel_valid <= 1;
        end

    end

end

endmodule