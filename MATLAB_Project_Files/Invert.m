function [invertedImage] = Invert(inputImage)
%The Invert function converts the supplied image (RGB or greyscale) to its opposite colours (complementary hues) and returns the inverted image.
%
%Input: An m-by-n-by-k uint8 array representing an RGB or greyscale colour image
%
%Output: An m-by-n-by-k uint8 array representing the inverted image
%
%Author: Aditeya Anand

%>>>---------<<< VECTORIZED APPROACH >>>---------<<<%

%Output image is simply 255 minus the colour value from each pixel in the input image thanks to MATLAB's array friendly calculations :)
invertedImage = 255 - inputImage;

end