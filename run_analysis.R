## run_analysis.R
## Getting and Cleaning Data - Course Project
## Produces tidy_data.txt: the average of each mean/std variable
## for each activity and each subject, from the UCI HAR Dataset.
## Uses base R only (no extra packages needed).

## 0. Get the data (downloads and unzips it if it is not already in the working directory)
dataDir <- "UCI HAR Dataset"
if (!dir.exists(dataDir)) {
    zipFile <- "UCI_HAR_Dataset.zip"
    if (!file.exists(zipFile)) {
        url <- "https://d396qusza40orc.cloudfront.net/getdata%2Fprojectfiles%2FUCI%20HAR%20Dataset.zip"
        download.file(url, zipFile, mode = "wb")
    }
    unzip(zipFile)
}

readFile <- function(...) read.table(file.path(dataDir, ...), stringsAsFactors = FALSE)

features  <- readFile("features.txt")            # 561 feature names
activities <- readFile("activity_labels.txt")    # 6 activity labels

## 1. Merge the training and the test sets to create one data set
x <- rbind(readFile("train", "X_train.txt"),       readFile("test", "X_test.txt"))
y <- rbind(readFile("train", "y_train.txt"),       readFile("test", "y_test.txt"))
s <- rbind(readFile("train", "subject_train.txt"), readFile("test", "subject_test.txt"))
names(x) <- features$V2

## 2. Extract only the measurements on the mean and standard deviation
##    (features containing "mean()" or "std()")
keep <- grepl("mean\\(\\)|std\\(\\)", features$V2)
x <- x[, keep]

## 3. Use descriptive activity names to name the activities
activity <- factor(y$V1, levels = activities$V1, labels = activities$V2)

data <- cbind(subject = s$V1, activity = activity, x)

## 4. Label the data set with descriptive variable names
cleanNames <- names(data)
cleanNames <- gsub("^t", "Time", cleanNames)
cleanNames <- gsub("^f", "Frequency", cleanNames)
cleanNames <- gsub("Acc", "Accelerometer", cleanNames)
cleanNames <- gsub("Gyro", "Gyroscope", cleanNames)
cleanNames <- gsub("Mag", "Magnitude", cleanNames)
cleanNames <- gsub("BodyBody", "Body", cleanNames)
cleanNames <- gsub("-mean\\(\\)", "Mean", cleanNames)
cleanNames <- gsub("-std\\(\\)", "StandardDeviation", cleanNames)
cleanNames <- gsub("-([XYZ])$", "\\1", cleanNames)
names(data) <- cleanNames

## 5. Create a second, independent tidy data set with the average of
##    each variable for each activity and each subject
tidy <- aggregate(. ~ subject + activity, data = data, FUN = mean)
tidy <- tidy[order(tidy$subject, tidy$activity), ]

write.table(tidy, "tidy_data.txt", row.names = FALSE)
message("Done: tidy_data.txt written with ", nrow(tidy), " rows and ", ncol(tidy), " columns.")
