function output = serial_fpga_interface(input)

disp('serial_fpga_interface module running...');

if nargin == 0
    input = rand(224,224);
end

output = input;

disp('serial_fpga_interface completed.');

end
