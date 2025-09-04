# Getting and Cleaning Data - Course Project

## Overview
This project demonstrates how to collect, work with, and clean a dataset. The goal is to prepare a tidy dataset that can be used for later analysis. The dataset comes from the Human Activity Recognition Using Smartphones Dataset provided by UCI.

## Repository Contents
- run_analysis.R : The main R script that performs the data cleaning steps.
- tidy_dataset.txt : The final tidy dataset created by the script.
- CodeBook.md : Describes the variables, the data, and the transformations performed.
- README.md : This file explaining how the scripts and files work together.

## Script Explanation
The run_analysis.R script:
1. Merges the training and test datasets.
2. Extracts only measurements on the mean and standard deviation.
3. Uses descriptive activity names.
4. Labels the dataset with descriptive variable names.
5. Creates a tidy dataset with the average of each variable for each activity and subject.

## How to Run
1. Download and unzip the dataset from:  
   https://archive.ics.uci.edu/ml/datasets/Human+Activity+Recognition+Using+Smartphones  
2. Place the dataset in your working directory.  
3. Run run_analysis.R in RStudio.  
4. tidy_dataset.txt will be created in your working directory.
