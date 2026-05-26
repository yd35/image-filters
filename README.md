# Image Filters

Image Filters is an academic project containing a set of image-processing functions written in MATLAB. The project includes filters for greyscale conversion, colour inversion, blur, sketch effects, two-tone mapping, colour-difference measurement, and crystallise/mosaic rendering.

The public version focuses on the reusable filter functions. Demo media and generated videos are omitted for licensing and privacy reasons.

## Features

- Converts RGB images to greyscale using weighted colour channels
- Inverts pixel colours to produce complementary colour values
- Applies a configurable neighbourhood mean blur
- Creates sketch-style effects using greyscale, inversion, and blur
- Maps images to two target colours using colour-distance weighting
- Calculates Euclidean RGB distance between matching pixels
- Creates a crystallise/mosaic effect by mapping pixels to nearby crystal points

## Tech Stack

- MATLAB
- Image processing functions
- Matrix and array operations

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

The core filter functions use standard MATLAB array operations. Example scripts that read or display images use `imread` and `imshow`, so image display support may depend on your MATLAB installation and available toolboxes.

## License

No open-source license is currently provided for this repository.

This project is shared publicly for portfolio and educational viewing purposes only. It is based on academic project work, so please do not copy, redistribute, or reuse the code without permission.
