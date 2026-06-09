clc;
clear;
close all;

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Load Training Dataset
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

imdsTrain = imageDatastore( ...
'D:\VLSI\FPGA_CNN_Cancer_Detection\MATLAB\DATASET\train', ...
'IncludeSubfolders',true, ...
'LabelSource','foldernames');

imdsTrain.ReadFcn = @(filename)readAndPreprocessImage(filename);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Load Validation Dataset
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

imdsValidation = imageDatastore( ...
'D:\VLSI\FPGA_CNN_Cancer_Detection\MATLAB\DATASET\validation', ...
'IncludeSubfolders',true, ...
'LabelSource','foldernames');

imdsValidation.ReadFcn = @(filename)readAndPreprocessImage(filename);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% CNN Architecture
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

layers = [

imageInputLayer([64 64 1])

convolution2dLayer(3,8,'Padding','same')

reluLayer

maxPooling2dLayer(2,'Stride',2)

fullyConnectedLayer(2)

softmaxLayer

classificationLayer

];

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Training Options
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

options = trainingOptions('adam', ...
    'MaxEpochs',20, ...
    'MiniBatchSize',8, ...
    'ValidationData',imdsValidation, ...
    'ValidationFrequency',1, ...
    'InitialLearnRate',0.001, ...
    'Plots','training-progress', ...
    'Verbose',false);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Train CNN
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

net = trainNetwork(imdsTrain,layers,options);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Save CNN
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

save('D:\VLSI\FPGA_CNN_Cancer_Detection\MATLAB\MODELS\trained_cnn.mat','net');

disp('CNN Training Completed Successfully');

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Image Preprocessing Function
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

function I = readAndPreprocessImage(filename)

I = imread(filename);

if size(I,3)==3
    I = rgb2gray(I);
end

I = imresize(I,[64 64]);

I = im2single(I);

end