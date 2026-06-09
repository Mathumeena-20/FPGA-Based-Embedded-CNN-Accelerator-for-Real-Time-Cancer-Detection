function output = feature_map_viewer(input)

disp('feature_map_viewer module running...');

if nargin == 0
    input = rand(224,224);
end

output = input;

disp('feature_map_viewer completed.');

end
