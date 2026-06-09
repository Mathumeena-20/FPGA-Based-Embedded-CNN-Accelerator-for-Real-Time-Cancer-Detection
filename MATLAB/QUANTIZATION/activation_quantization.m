function output = activation_quantization(input)

disp('activation_quantization module running...');

if nargin == 0
    input = rand(224,224);
end

output = input;

disp('activation_quantization completed.');

end
