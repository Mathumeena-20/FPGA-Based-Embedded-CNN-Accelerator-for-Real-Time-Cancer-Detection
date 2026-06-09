module conv_controller(
    input clk,
    input rst,
    output reg start,
    output reg done
);

always @(posedge clk or posedge rst)
begin
    if(rst)
    begin
        start <= 0;
        done <= 0;
    end
    else
    begin
        start <= 1;
        done <= 1;
    end
end

endmodule
