# Load required library
library(stats)

# Load CSV file (replace with your actual file path)
csv_file <- "data.csv"
data <- read.csv(csv_file)

# Print summary statistics
cat("Summary Statistics:\n")
print(summary(data))
