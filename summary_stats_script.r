# R script to load a CSV file and print summary statistics

# Load required library (base R functions are used, so no additional libraries needed)
# However, we'll use read.csv which is part of base R

# Function to load CSV and print summary statistics
load_and_summarize <- function(file_path) {
  # Load the CSV file
  data <- read.csv(file_path)
  
  cat("Summary Statistics for", file_path, "\n")
  cat(rep("-", 50), "\n")
  
  # Print basic summary statistics
  print(summary(data))
  
  # Print dimensions of the dataset
  cat("\nDataset Dimensions:", dim(data)[1], "rows and", dim(data)[2], "columns\n")
  
  # Print column names
  cat("\nColumn Names:\n")
  print(names(data))
  
  # Print data types of each column
  cat("\nData Types:\n")
  print(sapply(data, class))
  
  # If numeric columns exist, print additional statistics
  numeric_cols <- sapply(data, is.numeric)
  if(any(numeric_cols)) {
    cat("\nAdditional Statistics for Numeric Columns:\n")
    numeric_data <- data[numeric_cols]
    print(sapply(numeric_data, function(x) c(
      Mean = mean(x, na.rm = TRUE),
      Median = median(x, na.rm = TRUE),
      SD = sd(x, na.rm = TRUE),
      Min = min(x, na.rm = TRUE),
      Max = max(x, na.rm = TRUE)
    )))
  }
  
  return(data)
}

# Example usage (uncomment the next line and provide your CSV file path)
# load_and_summarize("your_file.csv")