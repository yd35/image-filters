function [outputArray] = ColourDifference(arrayA, arrayB)
%The ColourDifference function, given two m-by-n-by-3 arrays, will calculate the euclidean difference in colour between respective pixels in the two arrays.
%
%Inputs: An m-by-n-by-3 uint8 array representing one array of colours.
%       An m-by-n-by-3 uint8 array representing a second array of colours.
%
%Output: An m-by-n array of doubles representing the euclidean difference in colour between corresponding pixels of the inputs.
%
%Author: Aditeya Anand

%Size function used to return the length and width of the input array
[rows, cols, ~] = size(arrayA);

%Output array is initialized for efficiency
outputArray = zeros(rows, cols);

%Input arrays are converted to double for calculations
arrayA = double(arrayA);
arrayB = double(arrayB);

for i = 1:rows
    for j = 1:cols

        %The red, green, and blue values for the ith row, jth column pixels, for the first and second arrays are stored in the following variables
        arrayA_red = arrayA(i, j, 1);
        arrayA_green = arrayA(i, j, 2);
        arrayA_blue = arrayA(i, j, 3);

        arrayB_red = arrayB(i, j, 1);
        arrayB_green = arrayB(i, j, 2);
        arrayB_blue = arrayB(i, j, 3);

        %Euclidean distance is calculated using the given formula
        distance = sqrt((arrayB_red - arrayA_red).^2 + (arrayB_green - arrayA_green).^2 + (arrayB_blue - arrayA_blue).^2);

        %The calculated value is stored in the ith row, jth column value of the output array
        outputArray(i, j) = distance;
        
    end
end

end