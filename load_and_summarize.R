# R script to load a CSV file and print summary statistics

# Load the CSV file
# Replace 'data.csv' with the actual path to your CSV file
data <- read.csv("data.csv")

# Print the first few rows of the dataset
print("First 6 rows of the dataset:")
print(head(data))

# Print summary statistics for each column
print("Summary statistics:")
print(summary(data))

# Print structure of the dataset
print("Dataset structure:")
print(str(data))

# Additional statistics for numeric columns
print("Mean values for numeric columns:")
print(sapply(data[sapply(data, is.numeric)], mean, na.rm = TRUE))

print("Standard deviations for numeric columns:")
print(sapply(data[sapply(data, is.numeric)], sd, na.rm = TRUE))