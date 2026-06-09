function output = fpga_result_reader(input)

disp('fpga_result_reader module running...');

if nargin == 0
    input = rand(224,224);
end

output = input;

disp('fpga_result_reader completed.');

end
