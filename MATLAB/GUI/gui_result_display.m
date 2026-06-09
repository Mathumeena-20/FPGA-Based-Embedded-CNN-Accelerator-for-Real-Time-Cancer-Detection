function output = gui_result_display(input)

disp('gui_result_display module running...');

if nargin == 0
    input = rand(224,224);
end

output = input;

disp('gui_result_display completed.');

end
