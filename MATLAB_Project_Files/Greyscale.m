function [greyscaleImage] = Greyscale(inputImage)
%The Greyscale function converts the supplied RGB colour image to a greyscale version by applying a ratio of colours for each pixel.
%
%Input: An m-by-n-by-3 uint8 array representing an RGB colour image.
%
%Output: An m-by-n-by-1 uint8 array representing a greyscale image.
%
%Author: Aditeya Anand

%Converting the input uint8 array into a double array for calculations
inputImage = double(inputImage);

%Size function used to return the length and width of the input array
[rows, cols, ~] = size(inputImage);

%Initializing the output array for efficiency
greyscaleImage = zeros(rows, cols);

%For each row and column of the input array
for i=1:rows
    for j=1:cols
        
        %Calculate the greyscale value using the ratio 3:5:1
        newPixel = (inputImage(i, j, 1) * (3/9)) + (inputImage(i, j, 2) * (5/9)) + (inputImage(i, j, 3) * (1/9));
        
        %And store it in the ith row, jth column value of the output array
        greyscaleImage(i, j) = newPixel;
        
    end
end

%Output array is converted back into uint8 so it can be used for image representation
greyscaleImage = uint8(greyscaleImage);

end