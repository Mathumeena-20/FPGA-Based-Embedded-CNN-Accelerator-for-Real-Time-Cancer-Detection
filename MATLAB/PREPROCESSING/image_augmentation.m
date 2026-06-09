function output = image_augmentation(input)

disp('image_augmentation module running...');

if nargin == 0
    input = rand(224,224);
end

output = input;

disp('image_augmentation completed.');

end
