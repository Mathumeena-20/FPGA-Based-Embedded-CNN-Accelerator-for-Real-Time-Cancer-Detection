function output = edge_feature_extraction(input)

disp('edge_feature_extraction module running...');

if nargin == 0
    input = rand(224,224);
end

output = input;

disp('edge_feature_extraction completed.');

end
