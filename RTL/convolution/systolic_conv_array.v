module systolic_conv_array(

    input clk,
    input rst,

    input signed [7:0] data_in,
    input signed [7:0] weight,

    input valid_in,

    output reg signed [31:0] data_out,
    output reg valid_out

);

//////////////////////////////////////////////////////
// Pipeline Registers
//////////////////////////////////////////////////////

reg signed [15:0] mult_stage;

reg signed [31:0] acc_stage;

//////////////////////////////////////////////////////
// Stage 1 : Multiplication
//////////////////////////////////////////////////////

always @(posedge clk or posedge rst)
begin

    if(rst)
    begin
        mult_stage <= 0;
    end

    else
    begin
        mult_stage <= data_in * weight;
    end

end

//////////////////////////////////////////////////////
// Stage 2 : Accumulation
//////////////////////////////////////////////////////

always @(posedge clk or posedge rst)
begin

    if(rst)
    begin
        acc_stage <= 0;
        data_out <= 0;
        valid_out <= 0;
    end

    else
    begin

        if(valid_in)
        begin

            acc_stage <= acc_stage + mult_stage;

            data_out <= acc_stage;

            valid_out <= 1;

        end

        else
        begin
            valid_out <= 0;
        end

    end

end

endmodule