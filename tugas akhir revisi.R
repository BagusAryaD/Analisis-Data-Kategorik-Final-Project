library(readr)
library(dplyr)
library(performance)
library(caret)
library(car)
library(pROC)
library(pscl)
data <- read_csv("https://raw.githubusercontent.com/BagusAryaD/Project/refs/heads/main/diabetes_prediction_dataset.csv")
head(data)

##########################
####DATA PREPROCESSING####
##########################

#Melihat apakah data yang missing
#Melihat apakah data yang missing
colSums(is.na(data))
missing_table <- data.frame(
  Missing_Value = colSums(is.na(data))
)
print(missing_table)

table(data$smoking_history)
tabel_smoking <- data.frame(table(data$smoking_history))
tabel_smoking$Persentase <- round(tabel_smoking$Freq / sum(tabel_smoking$Freq) * 100, 2)

tabel_smoking

#Melihat tipe data
str(data)

#Mengubah tipe data
#Data gender
data_clean <- data
data_clean$gender <- as.factor(data_clean$gender)
table(data_clean$gender)
data_clean <- data_clean[data_clean$gender != "Other", ]
data_clean$gender <- droplevels(as.factor(data_clean$gender))  # Hapus level "Other" dari faktor
table(data_clean$gender)

#Data hypertension, heart disease, smoking history, dan diabetes
data_clean$hypertension <- ifelse(test=data_clean$hypertension == 1, yes = "Yes", no = "No" )
data_clean$hypertension <- as.factor(data_clean$hypertension)

data_clean$heart_disease <- ifelse(test=data_clean$heart_disease == 1, yes = "Yes", no = "No" )
data_clean$heart_disease <- as.factor(data_clean$heart_disease)

data_clean$smoking_history <- as.factor(data_clean$smoking_history)

data_clean$diabetes <- as.factor(data_clean$diabetes)

table(data_clean$hypertension)
table(data_clean$heart_disease)
table(data_clean$smoking_history)
table(data_clean$diabetes)

str(data_clean)



##########################
####VARIABLE SELECTION####
##########################


data_clean1 <- data_clean %>% 
  select(-smoking_history)
str(data_clean1)

#########################
##########ADE############
#########################

##DATA FAKTOR##
factor_data <- data_clean1[sapply(data_clean1, is.factor)]
names(factor_data)

par(mfrow = c(2, 2), mar = c(4, 4, 2, 1))  # Layout 2x2

for (colname in names(factor_data)) {
  frekuensi <- table(factor_data[[colname]])
  barplot(frekuensi,
          main = paste(colname),
          ylab = "Frekuensi",
          col = "skyblue")
}

##DATA NUMERIK##
numeric_data <- data_clean1[sapply(data_clean1, is.numeric)]
names(numeric_data)
par(mfrow = c(2, 2), mar = c(4, 4, 2, 1))  # Layout 2x2
for (colname in names(numeric_data)) {
  hist(numeric_data[[colname]],
       main = paste("Histogram of", colname),
       xlab = colname,
       ylab = "Frequency",
       col = "steelblue",
       border = "white")
}

summary(numeric_data)

sd(numeric_data$age)
sd(numeric_data$bmi)
sd(numeric_data$HbA1c_level)
sd(numeric_data$blood_glucose_level)



##########################
######DATA MODELING#######
##########################

#Split data train & test, 70%-30%
set.seed(123)
split_index <- createDataPartition(data_clean1$diabetes, p = 0.7, list = FALSE)

train_data <- data_clean1[split_index, ]
test_data  <- data_clean1[-split_index, ]

model_split <- glm(diabetes ~ ., family = binomial, data = train_data)
summary(model_split)


###################
#####EVALUATION####
###################

#Uji multikolinearitas
vif(model_split)


performance(model_split)

pR2(model_split)

# Prediksi probabilitas di data test
prob_pred_test <- predict(model_split, newdata = test_data, type = "response")

# Prediksi kelas (cutoff default 0.5)
class_pred_test <- ifelse(prob_pred_test > 0.5, "1", "0")
class_pred_test <- factor(class_pred_test, levels = c("0", "1"))

# Actual
actual_test <- test_data$diabetes

#Buat ROC Curve
roc_test <- roc(response = actual_test, predictor = prob_pred_test)
plot(roc_test, col = "blue", lwd = 2, main = "ROC Curve - Testing Data", print.auc = TRUE)
auc(roc_test)


#Confusion Matrix
conf_matrix_split <- confusionMatrix(class_pred_test, actual_test, positive = "1")
print(conf_matrix_split)
