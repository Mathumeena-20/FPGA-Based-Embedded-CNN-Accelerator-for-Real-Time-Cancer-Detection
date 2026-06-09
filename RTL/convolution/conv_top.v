module conv_top(

input clk,
input rst,

input signed [7:0] pixel_in,
input pixel_valid,

output reg signed [15:0] conv_out,
output reg conv_valid

);

reg signed [7:0] weight;

always @(posedge clk)
begin

    if(rst)
    begin

        conv_out <= 0;

        conv_valid <= 0;

        weight <= 0;

    end

    else
    begin

        //////////////////////////////////////////////////////
        // Quantized Weight
        //////////////////////////////////////////////////////

        weight <= 8'sd2;

        //////////////////////////////////////////////////////
        // VALID PROPAGATION
        //////////////////////////////////////////////////////

        conv_valid <= pixel_valid;

        //////////////////////////////////////////////////////
        // Convolution
        //////////////////////////////////////////////////////

        if(pixel_valid)
        begin

            conv_out <= pixel_in * weight;

        end

    end

end

endmodule