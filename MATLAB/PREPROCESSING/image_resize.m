function output = image_resize(input)

disp('image_resize module running...');

if nargin == 0
    input = rand(224,224);
end

output = input;

disp('image_resize completed.');

end
