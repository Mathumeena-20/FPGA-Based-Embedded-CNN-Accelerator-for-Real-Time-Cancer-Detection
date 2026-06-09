function output = grayscale_converter(input)

disp('grayscale_converter module running...');

if nargin == 0
    input = rand(224,224);
end

output = input;

disp('grayscale_converter completed.');

end
