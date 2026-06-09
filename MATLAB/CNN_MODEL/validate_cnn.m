clc;
clear;
close all;

load('D:\VLSI\FPGA_CNN_Cancer_Detection\MATLAB\MODELS\trained_cnn.mat');

imdsValidation = imageDatastore( ...
'D:\VLSI\FPGA_CNN_Cancer_Detection\MATLAB\DATASET\validation', ...
'IncludeSubfolders',true, ...
'LabelSource','foldernames');

imdsValidation.ReadFcn = @(filename)readAndPreprocessImage(filename);

YPred = classify(net,imdsValidation);

YValidation = imdsValidation.Labels;

accuracy = sum(YPred == YValidation)/numel(YValidation);

disp(['Validation Accuracy = ',num2str(accuracy*100),'%']);

function I = readAndPreprocessImage(filename)

I = imread(filename);

if size(I,3)==3
    I = rgb2gray(I);
end

I = imresize(I,[64 64]);

I = im2single(I);

end