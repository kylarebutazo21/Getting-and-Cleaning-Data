# Getting and Cleaning Data Course Project

## Project Overview

This project processes the Samsung Galaxy S Human Activity Recognition Dataset using R.

The objective is to clean and organize the data into a tidy dataset suitable for further analysis.

## Data Cleaning Process

The run_analysis.R script performs the following steps:

1. Merges the training and testing datasets.
2. Extracts measurements related to mean and standard deviation.
3. Replaces activity codes with descriptive activity names.
4. Assigns descriptive names to the variables.
5. Calculates the average of each measurement for every subject and activity.

## Repository Files

- **run_analysis.R:** R script used to clean and transform the dataset.
- **tidy_data.txt:** Final tidy dataset containing 180 observations and 68 variables.
- **CodeBook.md:** Documentation describing the variables and data transformations.
- **README.md:** Overview of the project and instructions.

## How to Run the Script

1. Open RStudio.
2. Open run_analysis.R.
3. Run the complete script.
4. The script downloads and processes the dataset.
5. The resulting tidy_data.txt file is generated in the working directory.
