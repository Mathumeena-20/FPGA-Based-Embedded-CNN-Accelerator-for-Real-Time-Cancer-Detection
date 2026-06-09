function output = int8_quantization(input)

disp('int8_quantization module running...');

if nargin == 0
    input = rand(224,224);
end

output = input;

disp('int8_quantization completed.');

end
