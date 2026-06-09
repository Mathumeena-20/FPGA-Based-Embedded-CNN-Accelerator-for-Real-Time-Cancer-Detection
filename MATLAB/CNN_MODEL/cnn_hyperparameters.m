function output = cnn_hyperparameters(input)

disp('cnn_hyperparameters module running...');

if nargin == 0
    input = rand(224,224);
end

output = input;

disp('cnn_hyperparameters completed.');

end
