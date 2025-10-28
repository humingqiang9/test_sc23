# R script to load a CSV file and print summary statistics

# Load the CSV file
# Replace 'your_file.csv' with the path to your actual CSV file
data <- read.csv("your_file.csv")

# Print basic summary statistics
print("Summary Statistics:")
print(summary(data))

# Print structure of the data
print("Data Structure:")
str(data)

# Print first few rows
print("First 6 rows:")
print(head(data))

# Print dimensions
print(paste("Dimensions:", nrow(data), "rows and", ncol(data), "columns"))

# Print number of missing values
print("Number of missing values per column:")
print(sapply(data, function(x) sum(is.na(x))))

# Additional statistics for numeric columns
numeric_cols <- sapply(data, is.numeric)
if(any(numeric_cols)) {
  numeric_data <- data[numeric_cols]
  print("Additional statistics for numeric columns:")
  print(sapply(numeric_data, function(x) c(
    Mean = mean(x, na.rm = TRUE),
    Median = median(x, na.rm = TRUE),
    SD = sd(x, na.rm = TRUE),
    Min = min(x, na.rm = TRUE),
    Max = max(x, na.rm = TRUE)
  )))
}