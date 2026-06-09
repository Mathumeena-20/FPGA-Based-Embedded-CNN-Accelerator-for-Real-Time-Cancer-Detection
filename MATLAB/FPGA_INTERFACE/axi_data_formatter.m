function output = axi_data_formatter(input)

disp('axi_data_formatter module running...');

if nargin == 0
    input = rand(224,224);
end

output = input;

disp('axi_data_formatter completed.');

end
