function output = full_demo(input)

disp('full_demo module running...');

if nargin == 0
    input = rand(224,224);
end

output = input;

disp('full_demo completed.');

end
