function [blurredImage] = Blur(inputImage, intensity)
%The Blur function blurs the supplied image (RGB or greyscale) by finding an average of the pixel colours surrounding each pixel.
%
%Inputs: An m-by-n-by-k uint8 array representing an RGB or greyscale image.
%        A positive, odd, integer that defines the intensity of the blurring.
%
%Output: An m-by-n-by-k uint8 array representing the blurred image.
%
%Author: Aditeya Anand

%Converting the input uint8 array into a double array for calculations
inputImage = double(inputImage);

%Size function used to return the length, width, and depth of the input array
[rows, cols, layers] = size(inputImage);

%Initializing the output array for efficiency
blurredImage = zeros(rows, cols, layers);

%The maximum deviation from the selected pixel is stored in the blurDistance variable
blurDistance = floor(intensity / 2);

for i = 1:rows
    for j = 1:cols

        %Setting the individual pixels' blur-square's boundaries while accounting for out of bounds cases

        %If the MINIMUM row index (for the pixel's blur-square) is smaller than the FIRST ROW (1), set the minimum row to 1
        if (i - blurDistance) < 1 
            rowMin = 1;
        else %Else set it to the row, blurDistance rows ABOVE the current row
            rowMin = (i - blurDistance);
        end

        %If the MAXIMUM row index exceeds the LAST ROW (rows), set the maximum row to rows
        if (i + blurDistance) > rows
            rowMax = rows;
        else %Else set it to the row, blurDistance rows BELOW the current row
            rowMax = (i + blurDistance);
        end

        %If the MINIMUM column index is smaller than the FIRST COLUMN (1), set the minimum column to 1
        if (j - blurDistance) < 1
            colMin = 1;
        else %Else set it to the column, blurDistance columns LEFT of the current column
            colMin = (j - blurDistance);
        end

        %If the MAXIMUM column index exceeds the LAST COLUMN (cols), set the maximum column to cols
        if (j + blurDistance) > cols
            colMax = cols;
        else %Else set it to the column, blurDistance columns RIGHT of the current column 
            colMax = (j + blurDistance);
        end

        %Perform the blur calculation (mean of all the values within the blur square) and store it in the ith row, jth column value for every layer
        for k=1:layers

            blurSquare = inputImage(rowMin:rowMax, colMin:colMax, k);
            blurredImage(i, j, k) = mean(blurSquare, "all");

        end
    end
end

%Output array is converted back into uint8 so it can be used for image representation
blurredImage = uint8(blurredImage);

end