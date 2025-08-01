# Import libraries
library(readr)
library(dplyr)
library(tidyr)
library(stringr)

# You should create one R script called run_analysis.R that does the following. 
# 1. Merges the training and the test sets to create one data set.
# 2. Extracts only the measurements on the mean and standard deviation for each measurement. 
# 3. Uses descriptive activity names to name the activities in the data set
# 4. Appropriately labels the data set with descriptive variable names. 
# 5.From the data set in step 4, creates a second, independent tidy data set with 
#.  the average of each variable for each activity and each subject.
#Good luck!


# Import activities
dfActivities = read.table(
  file = "./UCI HAR Dataset/activity_labels.txt",
  col.names = c("ActivityID","ActivityDesc"))

# Inmport features
dfNames = read.table(file = "./UCI HAR Dataset/features.txt") %>%
  dplyr::mutate(
    VariableID = stringr::str_c("V",as.character(V1),sep=""),
    fMean = stringr::str_detect(V2,"mean") & !(stringr::str_detect(V2,"meanFreq")),
    fStd = stringr::str_detect(V2,"std"),
    VarDesc = stringr::str_replace_all(
      stringr::str_replace_all(V2,"-","_"),
      "\\(\\)",""
    ),
    VarDesc = stringr::str_replace_all(VarDesc,",","_"),
    tVarMeasure = stringr::str_split_fixed(VarDesc,"_",3)[,1],
    tVarMeanStd = stringr::str_split_fixed(VarDesc,"_",3)[,2],
    tVarDimension = stringr::str_split_fixed(VarDesc,"_",3)[,3]
  )
#View(dfNames %>% dplyr::filter(fMean == TRUE | fStd == TRUE))

# Funtion to import observation (including adding subjekts and activities)
fImportData = function(
  fMeasures,
  fSubject,
  fActivity
) {
  dfMeasures = read.table(fMeasures)
  dfSubject = read.table(fSubject, col.names = c("SubjectID"))
  dfActivity = read.table(fActivity, col.names = c("ActivityID"))
  
  print(stringr::str_c("Number of rows:",nrow(dfMeasures),nrow(dfSubject),nrow(dfActivity),sep=" "))
  
  print(names(dfSubject))
  print(names(dfActivity))
  
  dfOutput = dplyr::bind_cols(
    dfSubject,
    dfActivity,
    dfMeasures
  )
  
  return(dfOutput)
}

#Import train dataset
dfTrain = fImportData(
  fMeasures = "./UCI HAR Dataset/train/X_train.txt",
  fSubject = "./UCI HAR Dataset/train/subject_train.txt",
  fActivity = "./UCI HAR Dataset/train/y_train.txt"
)
dplyr::glimpse(dfTrain)

# Import test dataset
dfTest = fImportData(
  fMeasures = "./UCI HAR Dataset/test/X_test.txt",
  fSubject = "./UCI HAR Dataset/test/subject_test.txt",
  fActivity = "./UCI HAR Dataset/test/y_test.txt"
)
dplyr::glimpse(dfTest)

# Combine Traint and Test dataset into one dataset
dfMainDataset = dplyr::bind_rows(
  dfTrain,
  dfTest
)
dim(dfMainDataset)

# Checking duplicity of input data
dfMainDataset %>%
  dplyr::group_by(SubjectID,ActivityID) %>%
  dplyr::summarise(Pocet = n()) %>%
  dplyr::arrange(dplyr::desc(Pocet))

# Transformation of data tnto long format, adding activity names a featrues desctiption
dfMainDatasetT = dfMainDataset %>%
  tidyr::pivot_longer(
    cols = -c("SubjectID","ActivityID"),
    names_to = "tFeatures",
    values_to = "aValue"
  ) %>%
  dplyr::mutate(
    ActivityName = factor(ActivityID, levels=dfActivities$ActivityID, labels = dfActivities$ActivityDesc)
  ) %>%
  dplyr::inner_join(
    dfNames %>%
      dplyr::select(VariableID, VarDesc, tVarMeasure, tVarMeanStd, tVarDimension) %>%
      dplyr::rename(tFeatures = "VariableID"),
    by = dplyr::join_by(tFeatures)
  )
  
# Creating tidy data set with the average of each variable for each activity and each subject
dfTidyData = dfMainDatasetT %>%
  dplyr::filter(tVarMeanStd %in% c("mean","std")) %>%
  # calculationo of average of each variable for each activity and each subject
  dplyr::group_by(SubjectID,ActivityName,VarDesc) %>%
  dplyr::summarise(aValue = mean(aValue,rm.na = TRUE), .groups = "drop") %>%
  # Transformattion to TIDY DATA SET
  tidyr::pivot_wider(
    id_cols = c("SubjectID", "ActivityName"),
    names_from = c("VarDesc"), 
    values_from = aValue
  )

dplyr::glimpse(dfTidyData)
names(dfTidyData)
