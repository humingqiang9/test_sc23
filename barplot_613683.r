# R script to create a bar plot with random data
# Generate sample data
categories <- c("Category A", "Category B", "Category C", "Category D", "Category E")
values <- c(23, 45, 56, 78, 32)

# Create bar plot
png("barplot_output.png")  # Save plot to PNG file
barplot(values, 
        names.arg = categories,
        main = "Random Bar Plot",
        xlab = "Categories",
        ylab = "Values",
        col = rainbow(length(values)),
        border = "black",
        cex.names = 0.8)  # Make category names smaller if needed

# Close the graphics device to save the file
dev.off()

# Print a message
cat("Bar plot saved as 'barplot_output.png'\n")
cat("Categories:", categories, "\n")
cat("Values:", values, "\n")