# Computer Vision and Image Processing with MATLAB Simulink

## Overview

This repository contains computer vision and digital image processing projects developed using **MATLAB and Simulink**.

The projects explore different image processing techniques, including color-based object detection, HSV segmentation, frame differencing, motion detection, morphological operations, and centroid localization.

Each project includes its own Simulink model, MATLAB scripts when applicable, technical documentation, and video demonstration.

## Projects

### 1. Object Detection Using HSV Color Segmentation

**Objective:** Detect and locate a turquoise circular object in a video sequence using color segmentation.

This project combines MATLAB-based color analysis and threshold calibration with a Simulink implementation of the object detection system.

**Main techniques:**
- RGB to HSV color space conversion.
- HSV threshold calibration.
- Color-based image segmentation.
- Median filtering.
- Morphological Opening and Closing.
- Blob Analysis.
- Object centroid detection.

**Tools:** MATLAB, Simulink.

**Project documentation:** [Object Detection Using HSV Color Segmentation](./object-detection-hsv/)

**Video demonstration:** [Watch on YouTube](https://youtu.be/KJZtRk5Ht4A)

---

### 2. Motion Detection Using Frame Differencing

**Objective:** Detect and locate moving objects in a video sequence by analyzing changes between consecutive frames.

This project uses MATLAB for video preprocessing and Simulink to implement a frame differencing algorithm, identify moving regions, and calculate the centroid of the largest detected region.

**Main techniques:**
- Video preprocessing and resizing.
- RGB to grayscale conversion.
- Frame differencing.
- Absolute intensity difference.
- Median filtering.
- Binary thresholding.
- Morphological Opening.
- Blob Analysis.
- Largest region selection.
- Centroid localization.

**Tools:** MATLAB, Simulink.

**Project documentation:** [Motion Detection Using Frame Differencing](./motion-detection/)

**Video demonstration:** [Watch on YouTube](https://youtu.be/eBmksVfHh8A)

---

## Technologies and Tools

| Technology | Application |
|---|---|
| MATLAB | Image analysis, video processing, and parameter calibration |
| Simulink | Visual development of image processing and computer vision systems |
| HSV Color Space | Color-based object segmentation |
| Image Processing | Filtering, thresholding, and morphological operations |
| Blob Analysis | Connected component identification |
| Frame Differencing | Motion detection |
| Video Processing | Frame extraction and resolution adaptation |

## Repository Structure

```text
computer-vision-simulink/
│
├── README.md
│
├── object-detection-hsv/
│   ├── README.md
│   ├── matlab/
│   └── simulink/
│
└── motion-detection/
    ├── README.md
    ├── matlab/
    ├── simulink/
    └── diagrams/
```

## Execution and Requirements

The projects were developed using MATLAB and Simulink, with image processing and computer vision functionality.

Each project has its own execution instructions and required files, described in its corresponding README.

**Note:** Original input video files are not included in this repository. The corresponding videos must be provided separately to reproduce the experiments and run the Simulink models.

## Author

**Moisés Gallardo**

Universidad Mayor, Chile

---

*Academic projects focused on computer vision, image processing, and MATLAB Simulink applications.*
