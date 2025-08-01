===========================================================================================
Transformation of data captured form Human Activity Recognition Using Smartphones Dataset
Version 1.0
==================================================================
Ludek Palan
Coursera project 
Getting and Cleaning Data Course Project
==================================================================

Source datasets contains:
- Triaxial acceleration from the accelerometer (total acceleration) and the estimated body acceleration.
- Triaxial Angular velocity from the gyroscope. 
- A 561-feature vector with time and frequency domain variables. 
- Its activity label. 
- An identifier of the subject who carried out the experiment.

The inoput data includes the following files (in directory UCI HAR Dataset):
===============================================================================================
- 'features_info.txt': Shows information about the variables used on the feature vector.
- 'features.txt': List of all features.
- 'activity_labels.txt': Links the class labels with their activity name.
- 'train/X_train.txt': Training set.
- 'train/y_train.txt': Training labels.
- 'train/subject_train.txt': Each row identifies the subject who performed the activity for each window sample. Its range is from 1 to 30. 
- 'test/X_test.txt': Test set.
- 'test/y_test.txt': Test labels.
- 'test/subject_train.txt': Each row identifies the subject who performed the activity for each window sample. Its range is from 2 to 24. 

Key data processing activites
================================================================================
1. Import activities (list of items)
2. Inmport features (including cleening date and splliting)
3. Funtion to import observation (including adding subjekts and activities)
4. Import train and test data sets
5. Combine Traint and Test dataset into one dataset
6. Checking duplicity of input data
7. Transformation of data tnto long format, adding activity names a featrues desctiption
8. Creating tidy data set with the average of each variable for each activity and each subject

Output data set struture
================================================================================
 [1] "SubjectID"                 "ActivityName"              "fBodyAccJerk_mean_X"       "fBodyAccJerk_mean_Y"      
 [5] "fBodyAccJerk_mean_Z"       "fBodyAccJerk_std_X"        "fBodyAccJerk_std_Y"        "fBodyAccJerk_std_Z"       
 [9] "fBodyAccMag_mean"          "fBodyAccMag_std"           "fBodyAcc_mean_X"           "fBodyAcc_mean_Y"          
[13] "fBodyAcc_mean_Z"           "fBodyAcc_std_X"            "fBodyAcc_std_Y"            "fBodyAcc_std_Z"           
[17] "fBodyBodyAccJerkMag_mean"  "fBodyBodyAccJerkMag_std"   "fBodyBodyGyroJerkMag_mean" "fBodyBodyGyroJerkMag_std" 
[21] "fBodyBodyGyroMag_mean"     "fBodyBodyGyroMag_std"      "fBodyGyro_mean_X"          "fBodyGyro_mean_Y"         
[25] "fBodyGyro_mean_Z"          "fBodyGyro_std_X"           "fBodyGyro_std_Y"           "fBodyGyro_std_Z"          
[29] "tBodyAccJerkMag_mean"      "tBodyAccJerkMag_std"       "tBodyAccJerk_mean_X"       "tBodyAccJerk_mean_Y"      
[33] "tBodyAccJerk_mean_Z"       "tBodyAccJerk_std_X"        "tBodyAccJerk_std_Y"        "tBodyAccJerk_std_Z"       
[37] "tBodyAccMag_mean"          "tBodyAccMag_std"           "tBodyAcc_mean_X"           "tBodyAcc_mean_Y"          
[41] "tBodyAcc_mean_Z"           "tBodyAcc_std_X"            "tBodyAcc_std_Y"            "tBodyAcc_std_Z"           
[45] "tBodyGyroJerkMag_mean"     "tBodyGyroJerkMag_std"      "tBodyGyroJerk_mean_X"      "tBodyGyroJerk_mean_Y"     
[49] "tBodyGyroJerk_mean_Z"      "tBodyGyroJerk_std_X"       "tBodyGyroJerk_std_Y"       "tBodyGyroJerk_std_Z"      
[53] "tBodyGyroMag_mean"         "tBodyGyroMag_std"          "tBodyGyro_mean_X"          "tBodyGyro_mean_Y"         
[57] "tBodyGyro_mean_Z"          "tBodyGyro_std_X"           "tBodyGyro_std_Y"           "tBodyGyro_std_Z"          
[61] "tGravityAccMag_mean"       "tGravityAccMag_std"        "tGravityAcc_mean_X"        "tGravityAcc_mean_Y"       
[65] "tGravityAcc_mean_Z"        "tGravityAcc_std_X"         "tGravityAcc_std_Y"         "tGravityAcc_std_Z"        

Output data set descrition
================================================================================

hese signals were used to estimate variables of the feature vector for each pattern:  
'-XYZ' is used to denote 3-axial signals in the X, Y and Z directions.

tBodyAcc-XYZ
tGravityAcc-XYZ
tBodyAccJerk-XYZ
tBodyGyro-XYZ
tBodyGyroJerk-XYZ
tBodyAccMag
tGravityAccMag
tBodyAccJerkMag
tBodyGyroMag
tBodyGyroJerkMag
fBodyAcc-XYZ
fBodyAccJerk-XYZ
fBodyGyro-XYZ
fBodyAccMag
fBodyAccJerkMag
fBodyGyroMag
fBodyGyroJerkMag



