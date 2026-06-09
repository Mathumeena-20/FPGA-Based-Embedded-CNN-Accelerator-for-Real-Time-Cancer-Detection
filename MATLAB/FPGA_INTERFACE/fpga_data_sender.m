function output = fpga_data_sender(input)

disp('fpga_data_sender module running...');

if nargin == 0
    input = rand(224,224);
end

output = input;

disp('fpga_data_sender completed.');

end
