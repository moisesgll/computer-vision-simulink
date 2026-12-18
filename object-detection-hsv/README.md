# Object Detection Using HSV Color Segmentation

## Overview

This project implements a color-based object detection system using **MATLAB and Simulink**. The objective is to identify a turquoise circular object in a video sequence through HSV color segmentation and digital image processing techniques.

The development combines MATLAB scripts for video analysis and color threshold calibration with a Simulink model that performs the object detection and centroid localization.

## Project Workflow

The development process consists of three main stages:

1. **Video Preparation:** Preparation of the video used as input for the detection system.
2. **Color Analysis and Calibration:** MATLAB scripts are used to analyze the object's color characteristics and determine suitable HSV threshold values.
3. **Object Detection:** A MATLAB Simulink model implements the image processing pipeline to segment the object, identify its region, and calculate its centroid.

## 1. MATLAB-Based Color Analysis and Calibration

Before implementing the detection system in Simulink, MATLAB was used to analyze the target object's color characteristics.

### Video Frame Extraction

The `VideoReader` function was used to load the input video, and a frame was extracted at approximately 6 seconds using `readFrame`.

### Initial Color Mask Generation

A custom function named `createMask`, generated using MATLAB's Color Thresholder app, was used to create an initial binary mask.

The function converts the RGB image to HSV and applies initial thresholds to isolate candidate pixels belonging to the target object.

### HSV Analysis

The selected pixels were analyzed to determine the minimum, median, and maximum Hue values. A histogram was also generated to visualize the Hue distribution.

### Threshold Refinement

A Gaussian filter with a standard deviation of 1.5 was applied before performing a second HSV analysis.

The refined segmentation thresholds were:

| Channel | Minimum | Maximum |
|---|---:|---:|
| Hue (H) | 0.42 | 0.58 |
| Saturation (S) | 0.375 | 1.00 |
| Value (V) | 0.359 | 1.00 |

These values were subsequently used to configure the segmentation process in Simulink.

## 2. Simulink Object Detection System

The main detection system was developed using MATLAB Simulink and image processing blocks.

### Image Processing Pipeline

1. **Video Acquisition:** Reads the prepared input video using the From Multimedia File block.
2. **Color Space Conversion:** Converts the RGB image into HSV color space.
3. **Median Filtering:** Applies 3×3 median filters to reduce noise in the HSV channels.
4. **HSV Thresholding:** Applies independent thresholds to the Hue, Saturation, and Value channels.
5. **Binary Mask Generation:** Combines the threshold conditions using logical operations.
6. **Morphological Processing:** Applies Opening and Closing operations to improve the segmentation mask.
7. **Blob Analysis:** Identifies connected regions and filters them according to their area.
8. **Centroid Detection:** Calculates the centroid of the detected object and displays its position over the original image.

### Morphological Operations

The model uses two morphological operations:

- **Opening:** A circular structuring element with a size of 5.
- **Closing:** A line structuring element with a length of 5 and an orientation of 45°.

### Blob Analysis Configuration

- Minimum blob area: 50 pixels.
- Maximum number of detected regions: 1.
- Output: Object centroid.

## Simulink Model

The following image shows the complete Simulink model developed for the object detection system.

![Simulink Object Detection Diagram](simulink/Diagrama%20detecci%C3%B3n%20objetos.png)

## Video Demonstration

The following video demonstrates the object detection system and its implementation in MATLAB Simulink.

[![Watch the Object Detection Demonstration](https://img.youtube.com/vi/KJZtRk5Ht4A/maxresdefault.jpg)](https://youtu.be/KJZtRk5Ht4A)

**Video:** [Object Detection in Simulink](https://youtu.be/KJZtRk5Ht4A)

## Project Structure

```text
object-detection-hsv/
│
├── README.md
│
├── matlab/
│   ├── color_calibration.m
│   └── createMask.m
│
└── simulink/
    ├── deteccion_objetos_color.slx
    └── Diagrama detección objetos.png
```

## Technologies and Tools

- MATLAB
- MATLAB Simulink
- Computer Vision
- Digital Image Processing
- HSV Color Space
- Color Segmentation
- Median and Gaussian Filtering
- Morphological Image Processing
- Blob Analysis
- Object Centroid Detection

## Execution Requirements

To run the project:

1. Open MATLAB and Simulink.
2. Ensure the required input video `C3_gallardo_640.mp4` is available.
3. Open `deteccion_objetos_color.slx`.
4. Verify the input video path in the From Multimedia File block.
5. Run the simulation to execute the object detection pipeline.

The MATLAB scripts are provided separately for color analysis and threshold calibration.

## Author

**Moisés Gallardo**

Computer Engineering in Electronics | Universidad Mayor

---

*Academic project developed using MATLAB and Simulink.*
