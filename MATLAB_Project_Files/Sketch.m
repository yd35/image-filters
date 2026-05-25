function [sketchedImage] = Sketch(inputImage, intensity)
%The Sketch function takes an image and converts it into a sketch-like drawing by using a combination of greyscale, inversion and blurring.
%
%Inputs: An m-by-n-by-k uint8 array representing an RGB or greyscale colour image.
%       A positive, odd, integer that defines the intensity of the sketch lines (used for blurring).
%
%Output: An m-by-n-by-1 uint8 array representing the sketch-like image.
%
%Author: Aditeya Anand

%Converting the input image into a greyscale image, then into an inverted image, 
%and finally into a blurred image with the intensity being the intensity value parsed into the Sketch function
firstTransform = Greyscale(inputImage);
secondTransform = Invert(firstTransform);
thirdTransform = Blur(secondTransform, intensity);

%Converting to double for calculations
firstTransform = double(firstTransform);
thirdTransform = double(thirdTransform);

%Size function used to return the length and width of the input array
[rows, cols, ~] = size(inputImage);

%Initializing the output array for efficiency
sketchedImage = zeros(rows, cols);

%For each row and column of the input array
for i = 1:rows
    for j = 1:cols

        %If the ith row, jth column pixel value in the Greyscale image is 255, set the ith row, jth column value for the Sketched image to be white (255)
        if firstTransform(i, j) == 255
            sketchedImage(i, j) = 255;
        else %Else perform the colour dodge calculation
            sketchedImage(i, j) = (255 * thirdTransform(i, j)) / (255 - firstTransform(i, j));
        end

    end
end

%Output array is converted back into uint8 so it can be used for image representation
sketchedImage = uint8(sketchedImage);

end