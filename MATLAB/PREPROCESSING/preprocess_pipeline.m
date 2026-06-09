function output = preprocess_pipeline(input)

disp('preprocess_pipeline module running...');

if nargin == 0
    input = rand(224,224);
end

output = input;

disp('preprocess_pipeline completed.');

end
