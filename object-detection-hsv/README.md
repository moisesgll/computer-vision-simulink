# Object Detection Using HSV Color Segmentation

## Overview

This project implements a color-based object detection system using **MATLAB Simulink**. The system processes a video sequence to identify a turquoise-colored object through HSV color segmentation, image filtering, morphological operations, and blob analysis.

The detected object's centroid is calculated and displayed over the original video frame.

## Objectives

- Implement a color-based object detection system.
- Explore the HSV color space for image segmentation.
- Reduce image noise through median filtering.
- Improve binary masks using morphological operations.
- Identify detected regions and calculate their centroids.

## Image Processing Pipeline

The Simulink model consists of the following processing stages:

1. **Video Acquisition:** Reads the input video using the From Multimedia File block.
2. **Color Space Conversion:** Converts the input image from RGB to HSV.
3. **Median Filtering:** Applies 3×3 median filters to reduce noise in the HSV channels.
4. **HSV Thresholding:** Segments the target object using independent thresholds for Hue, Saturation, and Value.
5. **Binary Mask Generation:** Combines the threshold conditions using logical AND operations.
6. **Morphological Processing:** Applies Opening and Closing operations to improve the binary mask.
7. **Blob Analysis:** Identifies connected regions and filters them according to their area.
8. **Centroid Detection:** Calculates the centroid of the detected region and displays its position over the original image.

## HSV Segmentation Parameters

The following thresholds were configured to identify the target object:

| Channel | Threshold |
|---|---|
| Hue (H) | 0.42 ≤ H ≤ 0.58 |
| Saturation (S) | S ≥ 0.375 |
| Value (V) | V ≥ 0.359 |

The three conditions are combined to generate the binary segmentation mask.

## Morphological Operations

Two morphological operations are used to improve the segmentation result:

- **Opening:** Uses a circular structuring element of size 5 to remove small unwanted regions.
- **Closing:** Uses a line structuring element with length 5 and an orientation of 45° to improve the detected regions.

## Blob Analysis

The Blob Analysis stage identifies connected regions in the binary mask.

The model uses the following configuration:

- Minimum blob area: 50 pixels.
- Maximum number of detected regions: 1.
- Output: Detected object centroid.

## Technologies and Tools

- MATLAB
- Simulink
- Digital Image Processing
- Computer Vision
- HSV Color Space
- Median Filtering
- Morphological Image Processing
- Blob Analysis

## Project Files

| File | Description |
|---|---|
| `deteccion_objetos_color.slx` | Main MATLAB Simulink model |
| `C3_gallardo_640.mp4` | Original input video |

## Execution

1. Open the Simulink model `deteccion_objetos_color.slx`.
2. Ensure the input video is available.
3. Verify the video path in the From Multimedia File block.
4. Run the simulation to execute the image processing pipeline.

## Results

Project diagrams, detection results, and a demonstration video will be added to this section.

---

Developed as part of an academic computer vision project using MATLAB Simulink.
