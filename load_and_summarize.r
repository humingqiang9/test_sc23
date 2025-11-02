# Load CSV file and print summary statistics
# Read the CSV file (assuming it's in the current working directory)
# Replace 'your_file.csv' with the actual filename
data <- read.csv("your_file.csv")

# Print the first few rows of the dataset
print("First 6 rows of the dataset:")
print(head(data))

# Print summary statistics
print("Summary statistics:")
print(summary(data))

# Print structure of the dataset
print("Structure of the dataset:")
print(str(data))