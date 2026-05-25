% Test script for ColourDifference function

% Test Case 1: Compare two single colours
disp('Test Case 1: Compare two single colours');
image1 = uint8([206, 230, 78]);
image2 = uint8([16, 196, 170]);
result = ColourDifference(image1, image2);
disp(result); % Expected: ~213.8224

% Test Case 2: Correctly handles large difference in colours
disp('Test Case 2: Large difference in colours');
image1 = uint8([255, 255, 255]); % White
image2 = uint8([0, 0, 0]);       % Black
result = ColourDifference(image1, image2);
disp(result); % Expected: ~441.673

% Test Case 3: Compares arrays of two different colours
disp('Test Case 3: Arrays of two different colours');
image1 = uint8([206, 230, 78; 120, 156, 122]);
image2 = uint8([16, 196, 170; 54, 121, 62]);
result = ColourDifference(image1, image2);
disp(result); % Expected: [213.8224, 95.8175]

% Test Case 4: Testing a square array of colours
disp('Test Case 4: Square array of colours');
image1 = uint8([255, 0, 0; 0, 255, 0; 0, 0, 255; 255, 255, 0]);
image2 = uint8([0, 255, 255; 255, 0, 255; 255, 255, 255; 0, 0, 0]);
image1 = reshape(image1, [2, 2, 3]);
image2 = reshape(image2, [2, 2, 3]);
result = ColourDifference(image1, image2);
disp(result); % Expected: Matrix of Euclidean distances

% Test Case 5: Testing a rectangular array of colours
disp('Test Case 5: Rectangular array of colours');
image1 = uint8([123, 234, 56; 78, 89, 90; 12, 34, 56]);
image2 = uint8([23, 45, 67; 89, 90, 123; 56, 78, 90]);
image1 = reshape(image1, [3, 1, 3]);
image2 = reshape(image2, [3, 1, 3]);
result = ColourDifference(image1, image2);
disp(result); % Expected: Vector of Euclidean distances

% Test Case 6: Compares pixels of the same colour
disp('Test Case 6: Same colour pixels');
image1 = uint8([100, 150, 200]);
image2 = uint8([100, 150, 200]);
result = ColourDifference(image1, image2);
disp(result); % Expected: 0

% Test Case 7: Compares pixels of very similar colour
disp('Test Case 7: Very similar colour pixels');
image1 = uint8([100, 150, 200]);
image2 = uint8([101, 151, 199]);
result = ColourDifference(image1, image2);
disp(result); % Expected: Small value close to 1.7321