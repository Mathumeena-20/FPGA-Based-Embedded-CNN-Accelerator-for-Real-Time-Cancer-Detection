function output = upload_image_callback(input)

disp('upload_image_callback module running...');

if nargin == 0
    input = rand(224,224);
end

output = input;

disp('upload_image_callback completed.');

end
