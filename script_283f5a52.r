# Load necessary library
library(stats)

# Load CSV file (replace with your actual file path)
csv_file <- "data.csv"
data <- read.csv(csv_file, header = TRUE, stringsAsFactors = FALSE)

# Print summary statistics for all columns
cat("Summary Statistics:\n")
cat("==================\n\n")
print(summary(data))

# Optional: Print additional statistics for numeric columns
numeric_cols <- sapply(data, is.numeric)
if (sum(numeric_cols) > 0) {
  cat("\nNumeric Column Statistics:\n")
  cat("==========================\n\n")
  for (col in names(data)[numeric_cols]) {
    cat(sprintf("Column: %s\n", col))
    cat(sprintf("  Mean:   %f\n", mean(data[[col]], na.rm = TRUE)))
    cat(sprintf("  Median: %f\n", median(data[[col]], na.rm = TRUE)))
    cat(sprintf("  Std Dev: %f\n", sd(data[[col]], na.rm = TRUE)))
    cat(sprintf("  Min:    %f\n", min(data[[col]], na.rm = TRUE)))
    cat(sprintf("  Max:    %f\n", max(data[[col]], na.rm = TRUE)))
    cat("\n")
  }
}
