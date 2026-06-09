function output = image_normalization(input)

disp('image_normalization module running...');

if nargin == 0
    input = rand(224,224);
end

output = input;

disp('image_normalization completed.');

end
