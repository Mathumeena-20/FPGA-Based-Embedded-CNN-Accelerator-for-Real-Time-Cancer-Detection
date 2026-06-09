function output = histogram_equalization(input)

disp('histogram_equalization module running...');

if nargin == 0
    input = rand(224,224);
end

output = input;

disp('histogram_equalization completed.');

end
