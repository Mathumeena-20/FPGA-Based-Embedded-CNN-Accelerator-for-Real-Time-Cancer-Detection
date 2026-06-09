function output = extract_feature_maps(input)

disp('extract_feature_maps module running...');

if nargin == 0
    input = rand(224,224);
end

output = input;

disp('extract_feature_maps completed.');

end
