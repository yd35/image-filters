# MATLAB Image Filters

MATLAB implementations of image filter functions developed as an academic project. The repository focuses on individual image-processing functions for greyscale conversion, colour inversion, blur, sketch effects, two-tone mapping, colour-difference measurement, and crystallise/mosaic rendering.

Demo media and generated videos are omitted from the public repository for licensing and privacy reasons.

## Features

- `Greyscale` converts RGB images to greyscale using weighted colour channels.
- `Invert` returns the complementary colour value for each pixel.
- `Blur` applies a neighbourhood mean blur with configurable odd-number intensity.
- `Sketch` combines greyscale, inversion, and blur to create a sketch-like effect.
- `TwoTone` maps an image to two target colours using colour-distance weighting.
- `ColourDifference` calculates Euclidean RGB distance between matching pixels.
- `Crystallise` creates a mosaic effect by mapping pixels to the nearest crystal point.

## Files

```text
CreateTestImage.m
SimpleCrystalliseTest.m
testscriptforcolourdiff.m
MATLAB_Project_Files/
  Blur.m
  ColourDifference.m
  Crystallise.m
  FindClosest.m
  Greyscale.m
  Invert.m
  Sketch.m
  TwoTone.m
```

## Basic Usage

Add the filter folder to the MATLAB path, then call the functions with an image array:

```matlab
addpath("MATLAB_Project_Files");

img = imread("my_image.png");
inverted = Invert(img);
blurred = Blur(img, 5);

imshow(blurred);
```

For a generated test image:

```matlab
CreateTestImage;
gray = Greyscale(small_image);
sketch = Sketch(small_image, 3);
```

## MATLAB Notes

The core functions use standard MATLAB array operations. Example scripts that read or display images use `imread` and `imshow`; depending on your MATLAB installation, image display helpers may require Image Processing Toolbox support.

## License

No open-source license is currently provided because this project is based on academic project work. Please do not reuse or redistribute the code without permission from the author.
