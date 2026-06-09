function output = cnn_parameters(input)

disp('cnn_parameters module running...');

if nargin == 0
    input = rand(224,224);
end

output = input;

disp('cnn_parameters completed.');

end
