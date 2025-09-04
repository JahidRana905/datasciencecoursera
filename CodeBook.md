# Code Book

## Data Source
The data come from the Human Activity Recognition Using Smartphones Dataset (UCI). It contains accelerometer and gyroscope measurements from Samsung Galaxy S smartphones worn by study participants.

## Transformations Performed
1. Merged training and test sets to create one dataset.
2. Extracted only the measurements on the mean and standard deviation.
3. Replaced activity codes with descriptive activity names.
4. Labeled the dataset with descriptive variable names.
5. Created an independent tidy dataset with the average of each variable for each activity and subject.

## Variables
- **subject** : Identifier for each subject (1–30)  
- **activity** : Descriptive activity name (e.g., WALKING, SITTING, LAYING)  
- **measurement variables** : Each variable represents a mean or standard deviation of a measurement (e.g., tBodyAcc-Mean-X, tBodyGyro-STD-Z)

### Units
- Accelerometer: Standard gravity units (g)  
- Gyroscope: Radians per second (rad/s)  
- All values in the tidy dataset are averages for each subject-activity pair.
