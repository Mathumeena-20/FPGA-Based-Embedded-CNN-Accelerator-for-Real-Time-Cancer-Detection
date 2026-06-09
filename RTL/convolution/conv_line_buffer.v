module conv_line_buffer(
    input clk,
    input rst,
    input [7:0] pixel_in,
    output reg [7:0] pixel_out
);

reg [7:0] buffer [0:15];
integer i;

always @(posedge clk or posedge rst)
begin
    if(rst)
    begin
        for(i=0;i<16;i=i+1)
            buffer[i] <= 0;
    end
    else
    begin
        buffer[0] <= pixel_in;
        for(i=1;i<16;i=i+1)
            buffer[i] <= buffer[i-1];
    end
end

always @(*)
begin
    pixel_out = buffer[15];
end

endmodule
