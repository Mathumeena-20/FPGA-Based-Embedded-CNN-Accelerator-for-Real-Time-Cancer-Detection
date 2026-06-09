function output = latency_analysis(input)

disp('latency_analysis module running...');

if nargin == 0
    input = rand(224,224);
end

output = input;

disp('latency_analysis completed.');

end
