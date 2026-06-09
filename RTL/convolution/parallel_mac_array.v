module parallel_mac_array(
    input [7:0] in1,in2,in3,in4,
    input [7:0] w1,w2,w3,w4,
    output [31:0] sum
);

assign sum = (in1*w1)+(in2*w2)+(in3*w3)+(in4*w4);

endmodule
