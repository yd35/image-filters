function [crystallisedImage] = Crystallise(inputImage, crystalRows, crystalCols)
%The Crystallise function applies a frosted window or mosaic-like filter to the input image
%
%Inputs: An m-by-n-by-3 uint8 array representing an RGB image.
%       A 1-by-n double array representing the row co-ordinates of each crystal.
%       A 1-by-n double array representing the column co-ordinates of each crystal.
%
%Output: An m-by-n-by-3 uint8 array representing the crystallised image.
%
%Author: Aditeya Anand

%Converting the input uint8 array into a double array for calculations
inputImage = double(inputImage);

%Size function used to return the length, width, and depth of the input array
[row, col, layers] = size(inputImage);

%Output array is initialized for efficiency
crystallisedImage = zeros(row, col, layers);

for i=1:row
    for j=1:col

        %Determining which crystal location is the closest
        crystalLocation = FindClosest([i, j], crystalRows, crystalCols);

        for k=1:layers
            
            %Retriving the red, green, and blue values at that pixel location and storing them in the ith row, jth pixel of the output image
            colourAtPixelLocation = inputImage(crystalLocation(1, 1), crystalLocation(1, 2), k);
            crystallisedImage(i, j, k) = colourAtPixelLocation;
    
        end
    end
end

%Output array is converted back into uint8 so it can be used for image representation
crystallisedImage = uint8(crystallisedImage);

end