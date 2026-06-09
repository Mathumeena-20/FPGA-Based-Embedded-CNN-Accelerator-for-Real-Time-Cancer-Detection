clc;
clear;
close all;

weights = readmatrix( ...
'D:\VLSI\FPGA_CNN_Cancer_Detection\MATLAB\QUANTIZATION\quantized_weights.txt');

fid = fopen( ...
'D:\VLSI\FPGA_CNN_Cancer_Detection\MATLAB\WEIGHT_EXPORT\quantized_inputs.hex','w');

for i = 1:length(weights)

    hex_val = dec2hex(typecast(int16(weights(i)),'uint16'),4);

    fprintf(fid,'%s\n',hex_val);

end

fclose(fid);

disp('HEX File Generated Successfully');