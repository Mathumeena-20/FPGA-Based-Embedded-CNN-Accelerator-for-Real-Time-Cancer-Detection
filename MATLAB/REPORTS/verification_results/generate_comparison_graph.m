clc;
clear;
close all;

matlab_data = [0.012 0.0095 0.0111 0.0104 0.0131];
rtl_data    = [0.012 0.0096 0.0112 0.0105 0.0130];

figure;

plot(matlab_data,'-o','LineWidth',2);
hold on;

plot(rtl_data,'-s','LineWidth',2);

grid on;

xlabel('Sample Index');
ylabel('Output Value');

title('RTL vs MATLAB Output Comparison');

legend('MATLAB Output','RTL Output');

saveas(gcf,'comparison_results.png');

disp('comparison_results.png generated successfully');