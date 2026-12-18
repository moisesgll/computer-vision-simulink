# Motion Detection Using Frame Differencing

## Overview

This project implements a motion detection system using **MATLAB and Simulink**. The system detects movement in a video sequence by comparing consecutive frames and identifying regions where significant pixel intensity changes occur.

The implementation combines MATLAB-based video preprocessing with a Simulink model that performs frame differencing, image filtering, morphological processing, blob analysis, and centroid localization.

A turquoise circular object is used as the subject in the demonstration video. However, the detection algorithm is based on changes in image intensity rather than object color.

## Project Workflow

The project is divided into two main stages:

1. **Video Preprocessing:** MATLAB is used to resize the original video while preserving its original frame rate.
2. **Motion Detection:** Simulink processes consecutive video frames to detect movement and identify the centroid of the largest detected region.

## 1. MATLAB-Based Video Preprocessing

A MATLAB script was developed to prepare the input video for the detection system.

### Processing Steps

- Read the original video using `VideoReader`.
- Create an output video using `VideoWriter` with MPEG-4 encoding.
- Preserve the original frame rate.
- Read and process each frame individually.
- Resize each frame to 640 × 352 pixels.
- Save the processed video as `REP_gallardo_640.mp4`.

### Output Video Specifications

| Parameter | Value |
|---|---|
| Width | 640 pixels |
| Height | 352 pixels |
| Frame rate | Original video frame rate |
| Video format | MPEG-4 |

## 2. Simulink Motion Detection System

The main motion detection algorithm was implemented using MATLAB Simulink.

### Image Processing Pipeline

1. **Video Acquisition:** Reads the prepared video using the From Multimedia File block.
2. **Grayscale Conversion:** Converts RGB frames into intensity images.
3. **Frame Differencing:** Compares the current frame with the previous frame using a Unit Delay block.
4. **Absolute Difference:** Uses Sum and Abs blocks to calculate the magnitude of pixel intensity changes.
5. **Median Filtering:** Applies a 3×3 median filter to reduce noise.
6. **Thresholding:** Identifies pixel changes greater than 0.05.
7. **Morphological Processing:** Applies an Opening operation using a 3×3 structuring element.
8. **Blob Analysis:** Identifies connected regions and calculates their areas, centroids, and number of detected regions.
9. **Largest Region Selection:** A custom MATLAB Function block selects the region with the largest area.
10. **Centroid Visualization:** Uses Draw Markers to display the selected centroid over the original video frame.

### Blob Analysis Configuration

- Minimum blob area: 100 pixels.
- Maximum number of detected regions: 30.
- Connectivity: 8.
- Outputs: Area, centroid, and region count.

### Custom MATLAB Function

A MATLAB Function block was implemented to identify the region with the largest area.

The function receives the detected regions' areas, centroid coordinates, and total number of regions.

It then selects the centroid corresponding to the largest region.

When no regions are detected, the function returns `[-100, -100]` as an invalid position outside the image boundaries.

## Simulink Model

The complete Simulink model will be documented with its corresponding diagram.

## Video Demonstration

A demonstration video showing the motion detection system will be available here.

[Watch the motion detection demonstration](YOUTUBE_VIDEO_URL)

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
├── videos/
│   └── REP_gallardo_640.mp4
│
└── diagrams/
    └── simulink_diagram.png
```

## Technologies and Tools

- MATLAB
- MATLAB Simulink
- Computer Vision
- Digital Image Processing
- Video Processing
- Frame Differencing
- Median Filtering
- Thresholding
- Morphological Image Processing
- Blob Analysis
- Centroid Detection

## Execution Requirements

1. Run the MATLAB preprocessing script to generate `REP_gallardo_640.mp4`.
2. Open `motion_detection.slx` in MATLAB Simulink.
3. Ensure the prepared video is available in the expected location.
4. Verify the video path in the From Multimedia File block.
5. Run the simulation to execute the motion detection system.

## Author

**Moisés Gallardo**

Computer Engineering in Electronics | Universidad Mayor

---

*Academic computer vision project developed using MATLAB and Simulink.*
