# run_analysis.R
# Getting and Cleaning Data Course Project

library(dplyr)

# Download & unzip data if missing
filename <- "dataset.zip"
if (!file.exists("UCI HAR Dataset")) {
  fileURL <- "https://d396qusza40orc.cloudfront.net/getdata%2Fprojectfiles%2FUCI%20HAR%20Dataset.zip"
  download.file(fileURL, filename, method="curl")
  unzip(filename)
}

# Load datasets
features <- read.table("UCI HAR Dataset/features.txt", col.names = c("n","functions"))
activities <- read.table("UCI HAR Dataset/activity_labels.txt", col.names = c("code", "activity"))
subject_train <- read.table("UCI HAR Dataset/train/subject_train.txt", col.names = "subject")
x_train <- read.table("UCI HAR Dataset/train/X_train.txt", col.names = features$functions)
y_train <- read.table("UCI HAR Dataset/train/y_train.txt", col.names = "code")
subject_test <- read.table("UCI HAR Dataset/test/subject_test.txt", col.names = "subject")
x_test <- read.table("UCI HAR Dataset/test/X_test.txt", col.names = features$functions)
y_test <- read.table("UCI HAR Dataset/test/y_test.txt", col.names = "code")

# Merge datasets
X <- rbind(x_train, x_test)
Y <- rbind(y_train, y_test)
Subject <- rbind(subject_train, subject_test)
Merged <- cbind(Subject, Y, X)

# Extract mean and std measurements
TidyData <- Merged %>% select(subject, code, contains("mean"), contains("std"))

# Add activity names
TidyData$code <- activities[TidyData$code, 2]

# Rename columns with descriptive names
names(TidyData)[2] <- "activity"
names(TidyData) <- gsub("Acc", "Accelerometer", names(TidyData))
names(TidyData) <- gsub("Gyro", "Gyroscope", names(TidyData))
names(TidyData) <- gsub("BodyBody", "Body", names(TidyData))
names(TidyData) <- gsub("Mag", "Magnitude", names(TidyData))
names(TidyData) <- gsub("^t", "Time", names(TidyData))
names(TidyData) <- gsub("^f", "Frequency", names(TidyData))
names(TidyData) <- gsub("-mean\\(\\)", "Mean", names(TidyData), ignore.case = TRUE)
names(TidyData) <- gsub("-std\\(\\)", "STD", names(TidyData), ignore.case = TRUE)

# Create final tidy dataset
FinalData <- TidyData %>%
  group_by(subject, activity) %>%
  summarise_all(list(mean))

# Save as txt file
write.table(FinalData, "tidy_dataset.txt", row.name=FALSE)
