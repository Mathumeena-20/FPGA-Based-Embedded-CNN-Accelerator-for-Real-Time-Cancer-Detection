module conv_weight_compressor(
    input [7:0] weight_in,
    output [3:0] weight_out
);

assign weight_out = weight_in[7:4];

endmodule
