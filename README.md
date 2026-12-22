# Getting and Cleaning Data – Course Project

This repository contains my solution to the course project for **Getting and Cleaning Data** (Johns Hopkins University, Coursera).

The data come from the *Human Activity Recognition Using Smartphones* study: 30 volunteers performed six activities while wearing a Samsung Galaxy S II smartphone on the waist, and the phone's accelerometer and gyroscope were recorded.
Original data: <http://archive.ics.uci.edu/ml/datasets/Human+Activity+Recognition+Using+Smartphones>

## Files

| File | Description |
|------|-------------|
| `run_analysis.R` | The R script that performs the whole analysis. |
| `CodeBook.md` | Describes the data, the variables and every transformation. |
| `tidy_data.txt` | The final tidy data set produced by the script. |
| `README.md` | This file. |

## How to run

1. Put `run_analysis.R` in your R working directory. Either unzip the Samsung data there (so the folder `UCI HAR Dataset` is in the working directory) or let the script download it automatically.
2. Run:
   ```r
   source("run_analysis.R")
   ```
3. The script writes `tidy_data.txt` to the working directory.

The script uses **base R only**, so no extra packages are needed.

To read the result back into R:
```r
tidy <- read.table("tidy_data.txt", header = TRUE)
```

## How the script works

1. **Get the data:** if the `UCI HAR Dataset` folder is missing, downloads and unzips it.
2. **Merge:** reads the training and test sets (`X_`, `y_` and `subject_` files) and combines them with `rbind`, giving 10,299 observations.
3. **Extract mean and standard deviation:** keeps only the 66 features whose names contain `mean()` or `std()`. Features such as `meanFreq()` and the `angle(...)` variables are not means of a measurement, so they are excluded.
4. **Descriptive activity names:** replaces the activity codes 1–6 with their names from `activity_labels.txt` (WALKING, WALKING_UPSTAIRS, WALKING_DOWNSTAIRS, SITTING, STANDING, LAYING).
5. **Descriptive variable names:** expands abbreviations (for example `tBodyAcc-mean()-X` becomes `TimeBodyAccelerometerMeanX`). See `CodeBook.md` for the rules.
6. **Tidy data set:** uses `aggregate()` to compute the average of each variable for each subject and activity, and writes the result with `write.table(row.names = FALSE)`.

## Why the result is tidy

The output is in the *wide* tidy form:
- each **row** is one observation: one subject doing one activity (30 subjects × 6 activities = **180 rows**);
- each **column** is one variable (`subject`, `activity` and 66 averaged measurements = **68 columns**);
- the table holds a single type of observational unit.
