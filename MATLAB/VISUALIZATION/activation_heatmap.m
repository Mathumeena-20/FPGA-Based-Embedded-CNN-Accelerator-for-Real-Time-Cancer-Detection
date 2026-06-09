function output = activation_heatmap(input)

disp('activation_heatmap module running...');

if nargin == 0
    input = rand(224,224);
end

output = input;

disp('activation_heatmap completed.');

end
