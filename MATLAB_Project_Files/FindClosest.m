function [outputCords] = FindClosest(inputCords, rowCords, colCords)
%The FindClosest function, given a pixel position, finds the closest pixel from the given row and column co-ordinates.
%
%Inputs: A 1-by-2 double vector representing the position of a pixel.
%       A 1-by-n double array representing the row co-ordinates of a set of pixels.
%       A 1-by-n double array representing the column co-ordinates of a set of pixels.
%
%Output: A 1-by-2 double vector representing the position of the closest pixel co-ordinates to the input position.
%
%Author: Aditeya Anand

%Variable len stores the value of n (the length) of the 1-by-n array rowCords
[~, len] = size(rowCords);

%>>>---------<<< VECTORIZED APPROACH >>>---------<<<%

%Calculations for finding the distance between two pixels
rowDistSquared = (rowCords - inputCords(1, 1)).^2;
colDistSquared = (colCords - inputCords(1, 2)).^2;

%cordsDiff is an 1-by-n array that stores all the distances between the input co-ordinates and the input row and column co-ordinates
cordsDist = sqrt(rowDistSquared + colDistSquared);

%The smallest distance value is initially set to the value at the maximum index of cordsDist. 
%This is done to work around the edge case where the smallest distance value is infact at the first index we check in the for loop.
smallestDist = cordsDist(1, len);

%smallestDistIndex stores the index of the smallest distance and is initially set to the maximum index of cordsDist
smallestDistIndex = len;

%For loop starts at the maximum index and works its way down to 1 since we want the FIRST index of the closest pixel if we have multiple instances of equal distances
for i = len:-1:1

    %If the for loop reaches the end, break out of it to avoid array index out of bounds error
    if i == 1
        break;
    elseif cordsDist(1, i) == 0 %Else if the cords distance is somehow equal to zero, assign the appropriate output cords and return
        outputCords = [rowCords(1, i), colCords(1, i)];
        return;
    elseif cordsDist(1, i-1) <= smallestDist %Else if the cords distance, one index below the current, is lower than the current smallest distance
        smallestDist = cordsDist(1, i-1);
        smallestDistIndex = i-1;
    end

end

%Position of the closest pixel co-ordinates to the input position.
outputCords = [rowCords(1, smallestDistIndex), colCords(1, smallestDistIndex)];

end