function output = rtl_vs_matlab_comparison(input)

disp('rtl_vs_matlab_comparison module running...');

if nargin == 0
    input = rand(224,224);
end

output = input;

disp('rtl_vs_matlab_comparison completed.');

end
