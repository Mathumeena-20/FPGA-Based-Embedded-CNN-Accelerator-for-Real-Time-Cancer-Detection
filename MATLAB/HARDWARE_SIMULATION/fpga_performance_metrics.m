function output = fpga_performance_metrics(input)

disp('fpga_performance_metrics module running...');

if nargin == 0
    input = rand(224,224);
end

output = input;

disp('fpga_performance_metrics completed.');

end
