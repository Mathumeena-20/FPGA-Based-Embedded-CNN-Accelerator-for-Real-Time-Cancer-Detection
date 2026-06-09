clc;
clear;
close all;

weights = readmatrix( ...
'D:\VLSI\FPGA_CNN_Cancer_Detection\MATLAB\WEIGHT_EXPORT\conv_weights.txt');

bias = readmatrix( ...
'D:\VLSI\FPGA_CNN_Cancer_Detection\MATLAB\WEIGHT_EXPORT\conv_bias.txt');

q_weights = round(weights * 127);

q_bias = round(bias * 127);

writematrix(q_weights,...
'D:\VLSI\FPGA_CNN_Cancer_Detection\MATLAB\QUANTIZATION\quantized_weights.txt');

writematrix(q_bias,...
'D:\VLSI\FPGA_CNN_Cancer_Detection\MATLAB\QUANTIZATION\quantized_bias.txt');

disp('Fixed Point Quantization Completed');