function output = timing_analysis(input)

disp('timing_analysis module running...');

if nargin == 0
    input = rand(224,224);
end

output = input;

disp('timing_analysis completed.');

end
