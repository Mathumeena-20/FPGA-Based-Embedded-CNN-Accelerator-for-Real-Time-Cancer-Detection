function output = export_bias_txt(input)

disp('export_bias_txt module running...');

if nargin == 0
    input = rand(224,224);
end

output = input;

disp('export_bias_txt completed.');

end
