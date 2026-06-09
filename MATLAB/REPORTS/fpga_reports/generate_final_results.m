clc;
clear;

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Final FPGA CNN Results
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

fid = fopen( ...
    'D:\VLSI\FPGA_CNN_Cancer_Detection\MATLAB\REPORTS\final_results.txt','w');

fprintf(fid,'=========================================\n');
fprintf(fid,' FPGA CNN Cancer Detection Final Results\n');
fprintf(fid,'=========================================\n\n');

fprintf(fid,'Validation Accuracy : 92.86%%\n');
fprintf(fid,'Test Accuracy       : 87.5%%\n');
fprintf(fid,'Fmax                : 342.35 MHz\n');
fprintf(fid,'Setup Slack         : 7.079 ns\n');
fprintf(fid,'Hold Slack          : 0.346 ns\n');
fprintf(fid,'RTL Match Accuracy  : 99.5%%\n');
fprintf(fid,'Mean Error          : 0.005003\n');

fprintf(fid,'\n=========================================\n');
fprintf(fid,' Project Status : SUCCESSFULLY COMPLETED\n');
fprintf(fid,'=========================================\n');

fclose(fid);

disp('Final results file created successfully');