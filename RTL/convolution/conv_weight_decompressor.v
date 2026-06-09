module conv_weight_decompressor(
    input [3:0] weight_in,
    output [7:0] weight_out
);

assign weight_out = {weight_in,4'b0000};

endmodule
