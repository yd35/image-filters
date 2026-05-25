% A simple example test for the Crystallise function.
% This uses a small synthetic image so the public repository does not
% depend on omitted demo media.

addpath("MATLAB_Project_Files");

inputImage = zeros(6, 6, 3, "uint8");
inputImage(:, 1:3, 1) = 255;
inputImage(:, 4:6, 2) = 255;
inputImage(1:3, :, 3) = 120;

crystalRows = [2, 5];
crystalCols = [2, 5];

crystallisedImage = Crystallise(inputImage, crystalRows, crystalCols);

figure;
subplot(1, 2, 1);
imshow(inputImage);
title("Input");

subplot(1, 2, 2);
imshow(crystallisedImage);
title("Crystallised");
