module avgpool2x2(
    input [7:0] a,b,c,d,
    output [7:0] avg_out
);

assign avg_out = (a+b+c+d)>>2;

endmodule
