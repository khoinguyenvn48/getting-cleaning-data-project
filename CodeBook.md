# Code Book

This code book describes the variables in `tidy_data.txt`, the data they come from and the transformations performed by `run_analysis.R`.

## Source data

*Human Activity Recognition Using Smartphones Data Set*, UCI Machine Learning Repository.
<http://archive.ics.uci.edu/ml/datasets/Human+Activity+Recognition+Using+Smartphones>

Experiments were carried out with 30 volunteers aged 19–48. Each person performed six activities while wearing a Samsung Galaxy S II smartphone on the waist. The phone's embedded **accelerometer** and **gyroscope** captured 3-axial linear acceleration and 3-axial angular velocity at a constant rate of 50 Hz. The signals were pre-processed with noise filters, split into fixed windows of 2.56 seconds with 50% overlap, and the acceleration was separated into body and gravity components. A vector of 561 features was calculated for each window. The volunteers were randomly split into a training set (70%) and a test set (30%).

## Transformations

1. **Merged** the training and test sets (measurements, activity codes and subject IDs) into one data set of 10,299 rows.
2. **Extracted** only the 66 features that are a mean (`mean()`) or a standard deviation (`std()`) of a measurement. `meanFreq()` and `angle(...)` features were excluded.
3. **Replaced** activity codes with descriptive activity names.
4. **Renamed** the variables with descriptive names (rules below).
5. **Averaged** each variable for every combination of subject and activity, giving 180 rows × 68 columns.

### Naming rules

| Original | Replaced with |
|----------|---------------|
| leading `t` | `Time` (time-domain signal) |
| leading `f` | `Frequency` (frequency-domain signal, after a Fast Fourier Transform) |
| `Acc` | `Accelerometer` |
| `Gyro` | `Gyroscope` |
| `Mag` | `Magnitude` (Euclidean norm of the 3-axial signal) |
| `BodyBody` | `Body` (typo in the original names) |
| `-mean()` | `Mean` |
| `-std()` | `StandardDeviation` |
| `-X`, `-Y`, `-Z` | `X`, `Y`, `Z` (axis) |

Other name parts: `Body` = body motion component, `Gravity` = gravity component, `Jerk` = jerk signal (derived from the body linear acceleration and angular velocity over time).

## Units

The original features were **normalized and bounded within [-1, 1]**, so all measurement variables are **unitless**. Each value in `tidy_data.txt` is the **mean** of the normalized values for that subject and activity. (Before normalization, acceleration was in standard gravity units *g* and angular velocity in radians per second.)

## Variables in tidy_data.txt

### Identifiers

| Variable | Type | Description |
|----------|------|-------------|
| `subject` | integer | ID of the volunteer, 1 to 30 |
| `activity` | factor | WALKING, WALKING_UPSTAIRS, WALKING_DOWNSTAIRS, SITTING, STANDING, LAYING |

### Measurements (66 variables, numeric, average for the subject and activity)

**Time domain**
- `TimeBodyAccelerometerMeanX`, `TimeBodyAccelerometerMeanY`, `TimeBodyAccelerometerMeanZ`
- `TimeBodyAccelerometerStandardDeviationX`, `TimeBodyAccelerometerStandardDeviationY`, `TimeBodyAccelerometerStandardDeviationZ`
- `TimeGravityAccelerometerMeanX`, `TimeGravityAccelerometerMeanY`, `TimeGravityAccelerometerMeanZ`
- `TimeGravityAccelerometerStandardDeviationX`, `TimeGravityAccelerometerStandardDeviationY`, `TimeGravityAccelerometerStandardDeviationZ`
- `TimeBodyAccelerometerJerkMeanX`, `TimeBodyAccelerometerJerkMeanY`, `TimeBodyAccelerometerJerkMeanZ`
- `TimeBodyAccelerometerJerkStandardDeviationX`, `TimeBodyAccelerometerJerkStandardDeviationY`, `TimeBodyAccelerometerJerkStandardDeviationZ`
- `TimeBodyGyroscopeMeanX`, `TimeBodyGyroscopeMeanY`, `TimeBodyGyroscopeMeanZ`
- `TimeBodyGyroscopeStandardDeviationX`, `TimeBodyGyroscopeStandardDeviationY`, `TimeBodyGyroscopeStandardDeviationZ`
- `TimeBodyGyroscopeJerkMeanX`, `TimeBodyGyroscopeJerkMeanY`, `TimeBodyGyroscopeJerkMeanZ`
- `TimeBodyGyroscopeJerkStandardDeviationX`, `TimeBodyGyroscopeJerkStandardDeviationY`, `TimeBodyGyroscopeJerkStandardDeviationZ`
- `TimeBodyAccelerometerMagnitudeMean`, `TimeBodyAccelerometerMagnitudeStandardDeviation`
- `TimeGravityAccelerometerMagnitudeMean`, `TimeGravityAccelerometerMagnitudeStandardDeviation`
- `TimeBodyAccelerometerJerkMagnitudeMean`, `TimeBodyAccelerometerJerkMagnitudeStandardDeviation`
- `TimeBodyGyroscopeMagnitudeMean`, `TimeBodyGyroscopeMagnitudeStandardDeviation`
- `TimeBodyGyroscopeJerkMagnitudeMean`, `TimeBodyGyroscopeJerkMagnitudeStandardDeviation`

**Frequency domain**
- `FrequencyBodyAccelerometerMeanX`, `FrequencyBodyAccelerometerMeanY`, `FrequencyBodyAccelerometerMeanZ`
- `FrequencyBodyAccelerometerStandardDeviationX`, `FrequencyBodyAccelerometerStandardDeviationY`, `FrequencyBodyAccelerometerStandardDeviationZ`
- `FrequencyBodyAccelerometerJerkMeanX`, `FrequencyBodyAccelerometerJerkMeanY`, `FrequencyBodyAccelerometerJerkMeanZ`
- `FrequencyBodyAccelerometerJerkStandardDeviationX`, `FrequencyBodyAccelerometerJerkStandardDeviationY`, `FrequencyBodyAccelerometerJerkStandardDeviationZ`
- `FrequencyBodyGyroscopeMeanX`, `FrequencyBodyGyroscopeMeanY`, `FrequencyBodyGyroscopeMeanZ`
- `FrequencyBodyGyroscopeStandardDeviationX`, `FrequencyBodyGyroscopeStandardDeviationY`, `FrequencyBodyGyroscopeStandardDeviationZ`
- `FrequencyBodyAccelerometerMagnitudeMean`, `FrequencyBodyAccelerometerMagnitudeStandardDeviation`
- `FrequencyBodyAccelerometerJerkMagnitudeMean`, `FrequencyBodyAccelerometerJerkMagnitudeStandardDeviation`
- `FrequencyBodyGyroscopeMagnitudeMean`, `FrequencyBodyGyroscopeMagnitudeStandardDeviation`
- `FrequencyBodyGyroscopeJerkMagnitudeMean`, `FrequencyBodyGyroscopeJerkMagnitudeStandardDeviation`
