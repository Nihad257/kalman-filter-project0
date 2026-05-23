# Kalman Filter Project

## Overview
A 1‑dimensional Kalman filter implemented in R to estimate a hidden signal from noisy measurements. Demonstrates state estimation and noise reduction.

## Method
- Prediction step: state estimate and error covariance are propagated forward
- Update step: Kalman gain combines prediction with noisy measurement
- Parameters: process noise Q = 0.1, measurement noise R = 4

## Results
- The filtered estimate (red line) tracks the true signal (green) significantly better than the noisy measurements (grey).
- The filter smooths out high‑frequency noise while following the underlying trend.

## Files
- `kalman_filter.R` – complete script with plotting and PNG export
- `kalman_filter_result.png` – plot showing measurements, true signal, and filtered estimate

## How to Run
1. Open `kalman_filter.R` in RStudio.
2. Run the script.
3. The plot will be displayed and saved as `kalman_filter_result.png`.

## Interpretation
The Kalman filter is optimal for linear Gaussian systems and is widely used in robotics, finance, and sensor fusion.
