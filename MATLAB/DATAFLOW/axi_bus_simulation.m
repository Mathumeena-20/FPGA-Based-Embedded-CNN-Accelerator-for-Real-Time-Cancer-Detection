function output = axi_bus_simulation(input)

disp('axi_bus_simulation module running...');

if nargin == 0
    input = rand(224,224);
end

output = input;

disp('axi_bus_simulation completed.');

end
