# R script to load a CSV file and print summary statistics

# Function to load CSV and print comprehensive summary statistics
load_and_summarize <- function(file_path) {
  # Load the CSV file
  data <- read.csv(file_path, stringsAsFactors = FALSE)
  
  cat("Summary Statistics for", basename(file_path), "\n")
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
  
  # Print number of missing values per column
  cat("\nMissing Values per Column:\n")
  print(sapply(data, function(x) sum(is.na(x))))
  
  # If numeric columns exist, print additional statistics
  numeric_cols <- sapply(data, is.numeric)
  if(any(numeric_cols)) {
    cat("\nAdditional Statistics for Numeric Columns:\n")
    numeric_data <- data[numeric_cols]
    
    # Calculate statistics for numeric columns
    stats <- data.frame(
      Column = names(numeric_data),
      Mean = sapply(numeric_data, function(x) mean(x, na.rm = TRUE)),
      Median = sapply(numeric_data, function(x) median(x, na.rm = TRUE)),
      SD = sapply(numeric_data, function(x) sd(x, na.rm = TRUE)),
      Min = sapply(numeric_data, function(x) min(x, na.rm = TRUE)),
      Max = sapply(numeric_data, function(x) max(x, na.rm = TRUE)),
      stringsAsFactors = FALSE
    )
    print(stats)
  }
  
  # For categorical columns, show levels and counts
  factor_cols <- sapply(data, function(x) is.factor(x) || is.character(x))
  if(any(factor_cols)) {
    cat("\nValue Counts for Categorical Columns:\n")
    factor_data <- data[factor_cols]
    for(col_name in names(factor_data)) {
      cat("\n", col_name, ":\n")
      print(table(factor_data[[col_name]], useNA = "ifany"))
    }
  }
  
  return(data)
}

# Example usage (uncomment the next line and provide your CSV file path)
# load_and_summarize("your_file.csv")