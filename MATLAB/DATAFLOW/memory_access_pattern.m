function output = memory_access_pattern(input)

disp('memory_access_pattern module running...');

if nargin == 0
    input = rand(224,224);
end

output = input;

disp('memory_access_pattern completed.');

end
