function output = fpga_parameters(input)

disp('fpga_parameters module running...');

if nargin == 0
    input = rand(224,224);
end

output = input;

disp('fpga_parameters completed.');

end
