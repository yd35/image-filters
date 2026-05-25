function [twoTonedImage] = TwoTone(inputImage, colours, weightings)
%The TwoTone function converts an image to use only two different colours.
%
%Inputs: An m-by-n-by-3 uint8 array representing an RGB image.
%       A 1-by-2-by-3 uint8 array representing two RGB pixel colours to be used in the output image.
%       A 1-by-2-by-3 uint8 array representing two RGB pixel colours to be used as weightings for determining which output colour to apply.
%
%Output: An m-by-n-by-3 uint8 array representing the two toned output image.
%
%Author: Aditeya Anand

%Converting to double for calculations
inputImage = double(inputImage);
colours = double(colours);
weightings = double(weightings);

%Size function used to return the length and width of the input array
[rows, cols, ~] = size(inputImage);

colourA = colours(1, 1, :); %First output colour
colourB = colours(1, 2, :); %Second output colour
low = weightings(1, 1, :); %A colour closer to black
high = weightings(1, 2, :); %A colour closer to white

%>>>---------<<< VECTORIZED APPROACH >>>---------<<<%

%Initializing double arrays for storing all the colour differences between the input pixels vs low and input pixels vs high
colourDiffLow = zeros(rows, cols);
colourDiffHigh = zeros(rows, cols);

%Calculating the colour differences for all pixel values for both low and high
for i = 1:rows
    for j = 1:cols
        colourDiffLow(i, j) = ColourDifference(inputImage(i, j, :), low);
        colourDiffHigh(i, j) = ColourDifference(inputImage(i, j, :), high);
    end
end

%Logical arrays for when a pixel was closer to low or high
pixelCloserToLow = logical(colourDiffLow <= colourDiffHigh);
pixelCloserToHigh = logical(colourDiffLow > colourDiffHigh);

%Multiplying the arrays by their respective colourA or colourB
pixelCloserToLow = pixelCloserToLow .* colourA;
pixelCloserToHigh = pixelCloserToHigh .* colourB;

%Output array is the sum of the former two arrays and is converted back into uint8 for image representation
twoTonedImage = uint8(pixelCloserToLow + pixelCloserToHigh);

end