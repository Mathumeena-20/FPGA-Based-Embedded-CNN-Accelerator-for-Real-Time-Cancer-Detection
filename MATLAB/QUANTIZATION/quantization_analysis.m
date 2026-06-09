function output = quantization_analysis(input)

disp('quantization_analysis module running...');

if nargin == 0
    input = rand(224,224);
end

output = input;

disp('quantization_analysis completed.');

end
