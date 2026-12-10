# Getting and Cleaning Data Course Project

# Step 1: Download and unzip the dataset

url <- paste0(
  "https://d396qusza40orc.cloudfront.net/",
  "getdata%2Fprojectfiles%2FUCI%20HAR%20Dataset.zip"
)

if (!file.exists("UCI HAR Dataset")) {
  download.file(url, "dataset.zip", mode = "wb")
  unzip("dataset.zip")
}

data_path <- "UCI HAR Dataset"

# Step 2: Read the training and testing data

x_train <- read.table(
  file.path(data_path, "train/X_train.txt")
)

x_test <- read.table(
  file.path(data_path, "test/X_test.txt")
)

y_train <- read.table(
  file.path(data_path, "train/y_train.txt")
)

y_test <- read.table(
  file.path(data_path, "test/y_test.txt")
)

subject_train <- read.table(
  file.path(data_path, "train/subject_train.txt")
)

subject_test <- read.table(
  file.path(data_path, "test/subject_test.txt")
)

# Step 3: Merge training and testing data

measurements <- rbind(x_train, x_test)
activities <- rbind(y_train, y_test)
subjects <- rbind(subject_train, subject_test)

# Step 4: Extract mean and standard deviation measurements

features <- read.table(
  file.path(data_path, "features.txt"),
  stringsAsFactors = FALSE
)

selected_columns <- grep(
  "mean\\(\\)|std\\(\\)",
  features$V2
)

measurements <- measurements[, selected_columns]

# Step 5: Apply descriptive variable names

variable_names <- features$V2[selected_columns]

variable_names <- gsub(
  "^t", "Time", variable_names
)

variable_names <- gsub(
  "^f", "Frequency", variable_names
)

variable_names <- gsub(
  "Acc", "Accelerometer", variable_names
)

variable_names <- gsub(
  "Gyro", "Gyroscope", variable_names
)

variable_names <- gsub(
  "Mag", "Magnitude", variable_names
)

variable_names <- gsub(
  "BodyBody", "Body", variable_names
)

variable_names <- gsub(
  "-mean\\(\\)", "Mean", variable_names
)

variable_names <- gsub(
  "-std\\(\\)", "Std", variable_names
)

variable_names <- gsub(
  "-", "", variable_names
)

names(measurements) <- variable_names

# Step 6: Use descriptive activity names

activity_labels <- read.table(
  file.path(data_path, "activity_labels.txt"),
  stringsAsFactors = FALSE
)

activities$V1 <- activity_labels$V2[
  match(activities$V1, activity_labels$V1)
]

# Step 7: Combine all cleaned data

names(subjects) <- "Subject"
names(activities) <- "Activity"

clean_data <- cbind(
  subjects,
  activities,
  measurements
)

# Step 8: Create independent tidy dataset

tidy_data <- aggregate(
  . ~ Subject + Activity,
  data = clean_data,
  FUN = mean
)

# Step 9: Sort the tidy dataset

tidy_data <- tidy_data[
  order(tidy_data$Subject, tidy_data$Activity),
]

rownames(tidy_data) <- NULL

# Step 10: Export final tidy dataset

write.table(
  tidy_data,
  file = "tidy_data.txt",
  row.names = FALSE,
  quote = FALSE
)

# Step 11: Verify results

# Check the final tidy dataset
print(dim(tidy_data))
head(tidy_data)