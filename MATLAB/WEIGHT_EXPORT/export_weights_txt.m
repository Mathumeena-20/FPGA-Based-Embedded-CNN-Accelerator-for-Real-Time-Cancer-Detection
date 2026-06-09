clc;
clear;
close all;

load('D:\VLSI\FPGA_CNN_Cancer_Detection\MATLAB\MODELS\trained_cnn.mat');

weights = net.Layers(2).Weights;

bias = net.Layers(2).Bias;

writematrix(weights(:), ...
'conv_weights.txt');

writematrix(bias(:), ...
'conv_bias.txt');

disp('Weights Exported Successfully');