clc;
clear;
close all;

weights = readmatrix( ...
'D:\VLSI\FPGA_CNN_Cancer_Detection\MATLAB\QUANTIZATION\quantized_weights.txt');

fid = fopen( ...
'D:\VLSI\FPGA_CNN_Cancer_Detection\MATLAB\WEIGHT_EXPORT\fpga_bram_init.mem','w');

for i = 1:length(weights)

    fprintf(fid,'%d\n',weights(i));

end

fclose(fid);

disp('FPGA BRAM MEM File Generated');