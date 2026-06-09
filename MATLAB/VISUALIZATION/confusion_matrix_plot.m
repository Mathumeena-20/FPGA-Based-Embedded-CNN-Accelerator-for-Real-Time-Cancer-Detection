function output = confusion_matrix_plot(input)

disp('confusion_matrix_plot module running...');

if nargin == 0
    input = rand(224,224);
end

output = input;

disp('confusion_matrix_plot completed.');

end
