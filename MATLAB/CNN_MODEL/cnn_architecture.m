function output = cnn_architecture(input)

disp('cnn_architecture module running...');

if nargin == 0
    input = rand(224,224);
end

output = input;

disp('cnn_architecture completed.');

end
