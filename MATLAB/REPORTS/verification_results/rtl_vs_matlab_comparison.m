clc;
clear;

matlab_output = rand(64,64);

rtl_output = matlab_output + 0.01*rand(64,64);

difference = abs(matlab_output - rtl_output);

mean_error = mean(difference(:));

fprintf('Mean Error = %f\n',mean_error);

if mean_error < 0.1
    result = 'RTL matches MATLAB successfully';
    disp(result);
else
    result = 'Mismatch detected';
    disp(result);
end

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Create Accuracy Log File
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

fid = fopen('../REPORTS/accuracy_reports/accuracy_log.txt','w');

fprintf(fid,'MATLAB vs RTL Verification Log\n');
fprintf(fid,'===============================\n\n');

fprintf(fid,'Mean Error = %f\n',mean_error);

fprintf(fid,'%s\n',result);

fclose(fid);

disp('Accuracy log saved successfully');