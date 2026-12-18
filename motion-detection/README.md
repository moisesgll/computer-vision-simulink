# Motion Detection Using Frame Differencing

## Overview

This project implements a motion detection system using **MATLAB and Simulink**. The system identifies moving objects in a video sequence by comparing consecutive frames and detecting significant changes in pixel intensity.

The implementation combines MATLAB-based video preprocessing with a Simulink model that performs frame differencing, noise filtering, thresholding, morphological operations, blob analysis, and centroid localization.

A turquoise circular object is used as the subject in the demonstration video. However, the detection algorithm relies on changes between consecutive frames rather than the object's color.

## Project Workflow

The development process consists of two main stages:

1. **Video Preprocessing:** MATLAB is used to resize the original video to a standardized resolution while preserving its original frame rate.
2. **Motion Detection:** Simulink processes consecutive video frames to detect movement, identify connected regions, and calculate the centroid of the largest detected region.

## 1. MATLAB-Based Video Preprocessing

A MATLAB script was developed to prepare the original video for the motion detection system.

### Processing Steps

- Load the original video using `VideoReader`.
- Create an output video using `VideoWriter` with MPEG-4 encoding.
- Preserve the original frame rate.
- Read and process each frame individually.
- Resize each frame to 640 × 352 pixels.
- Export the processed video as `REP_gallardo_640.mp4`.
- Verify the output video dimensions, frame rate, and duration.

### Output Video Specifications

| Parameter | Value |
|---|---|
| Width | 640 pixels |
| Height | 352 pixels |
| Frame rate | Original video frame rate |
| Format | MPEG-4 |

## 2. Simulink Motion Detection System

The main motion detection algorithm was developed using MATLAB Simulink and image processing blocks.

### Image Processing Pipeline

1. **Video Acquisition:** Reads the preprocessed video using the From Multimedia File block.
2. **Grayscale Conversion:** Converts RGB frames into intensity images.
3. **Frame Differencing:** Compares the current frame with the previous frame using a Unit Delay block.
4. **Absolute Difference:** Uses Sum and Abs blocks to calculate the absolute intensity difference between consecutive frames.
5. **Median Filtering:** Applies a 3×3 median filter to reduce noise.
6. **Thresholding:** Identifies pixel intensity changes greater than 0.05.
7. **Morphological Processing:** Applies an Opening operation using a 3×3 structuring element.
8. **Blob Analysis:** Identifies connected regions and calculates their areas, centroids, and number of detected regions.
9. **Largest Region Selection:** A custom MATLAB Function block selects the region with the largest area.
10. **Centroid Visualization:** Uses Draw Markers to display the selected centroid over the original video frame.

### Motion Detection Parameters

| Parameter | Configuration |
|---|---|
| Frame difference threshold | 0.05 |
| Median filter size | 3×3 |
| Morphological operation | Opening |
| Structuring element | 3×3 |
| Blob minimum area | 100 pixels |
| Maximum detected regions | 30 |
| Connectivity | 8-connected |

## 3. Custom MATLAB Function

A custom MATLAB Function block was implemented within the Simulink model to select the largest detected region.

The function receives:

- Detected region areas.
- Centroid coordinates.
- Total number of detected regions.

It iterates through the detected regions, identifies the one with the largest area, and returns its centroid coordinates.

When no regions are detected, the function returns `[-100, -100]` to indicate an invalid position outside the image boundaries.

## Simulink Model

The following diagram illustrates the complete motion detection architecture implemented in MATLAB Simulink.

![Motion Detection Simulink Model](diagrams/simulink_diagram.png)

## Video Demonstration

The following video demonstrates the motion detection system and its implementation in MATLAB Simulink.

[![Watch the Motion Detection Demonstration](https://img.youtube.com/vi/eBmksVfHh8A/maxresdefault.jpg)](https://youtu.be/eBmksVfHh8A)

**Video:** [Motion Detection in Simulink](https://youtu.be/eBmksVfHh8A)

## Project Structure

```text
motion-detection/
│
├── README.md
│
├── matlab/
│   └── video_preprocessing.m
│
├── simulink/
│   └── motion_detection.slx
│
└── diagrams/
    └── simulink_diagram.png
```

## Execution Requirements

To run the project:

1. Open MATLAB.
2. Place the original input video `rep_gallardo.mp4.mp4` in the MATLAB working directory.
3. Run `video_preprocessing.m` to generate `REP_gallardo_640.mp4`.
4. Make sure the generated video is accessible from the Simulink model.
5. Open `motion_detection.slx`.
6. Verify the video path in the From Multimedia File block.
7. Run the simulation to execute the motion detection pipeline.

**Note:** The original and preprocessed video files are not included in this repository. Users must provide the original video to reproduce the preprocessing stage.

## Technologies and Tools

- MATLAB
- MATLAB Simulink
- Computer Vision
- Digital Image Processing
- Video Processing
- Frame Differencing
- Grayscale Conversion
- Median Filtering
- Thresholding
- Morphological Image Processing
- Blob Analysis
- Centroid Detection

## Author

**Moisés Gallardo**

Computer Engineering in Electronics | Universidad Mayor

---

*Academic computer vision project developed using MATLAB and Simulink.*
