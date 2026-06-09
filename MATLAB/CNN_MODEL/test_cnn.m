clc;
clear;
close all;

disp('Advanced CNN Training Started...');

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Load Dataset
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

imds = imageDatastore( ...
'D:\VLSI\FPGA_CNN_Cancer_Detection\MATLAB\DATASET\train', ...
'IncludeSubfolders',true, ...
'LabelSource','foldernames');

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Image Preprocessing
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

imds.ReadFcn = @(filename)readAndPreprocessImage(filename);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Data Augmentation
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

imageAugmenter = imageDataAugmenter( ...
'RandRotation',[-20 20], ...
'RandXTranslation',[-5 5], ...
'RandYTranslation',[-5 5], ...
'RandXReflection',true);

augimds = augmentedImageDatastore( ...
[64 64], ...
imds, ...
'DataAugmentation',imageAugmenter);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Advanced CNN Architecture
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

layers = [

imageInputLayer([64 64 1])

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Block 1
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

convolution2dLayer(3,16,'Padding','same')

batchNormalizationLayer

reluLayer

maxPooling2dLayer(2,'Stride',2)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Block 2
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

convolution2dLayer(3,32,'Padding','same')

batchNormalizationLayer

reluLayer

maxPooling2dLayer(2,'Stride',2)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Fully Connected
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

fullyConnectedLayer(64)

dropoutLayer(0.5)

fullyConnectedLayer(2)

softmaxLayer

classificationLayer

];

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Training Options
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

options = trainingOptions('adam', ...
    'MaxEpochs',30, ...
    'MiniBatchSize',8, ...
    'InitialLearnRate',0.0001, ...
    'Shuffle','every-epoch', ...
    'Verbose',true, ...
    'Plots','training-progress');

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Train CNN
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

net = trainNetwork(augimds,layers,options);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Save Trained Model
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

mkdir('../MODELS')

save('../MODELS/trained_cnn.mat','net');

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Training Completed
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

disp('CNN training completed successfully');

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