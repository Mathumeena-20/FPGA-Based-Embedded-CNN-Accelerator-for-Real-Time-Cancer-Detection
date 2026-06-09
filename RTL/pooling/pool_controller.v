module pool_controller(
    input clk,
    input rst,
    output reg start,
    output reg done
);

reg [1:0] state;

always @(posedge clk or posedge rst)
begin
    if(rst)
    begin
        state <= 0;
        start <= 0;
        done <= 0;
    end
    else
    begin
        case(state)
            0:
            begin
                start <= 1;
                done <= 0;
                state <= 1;
            end

            1:
            begin
                start <= 0;
                done <= 1;
                state <= 2;
            end

            default:
            begin
                done <= 0;
            end
        endcase
    end
end

endmodule
