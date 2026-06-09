module conv_quantizer(
    input [31:0] data_in,
    output [7:0] data_out
);

assign data_out = data_in[15:8];

endmodule
