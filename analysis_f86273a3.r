# Load a CSV file and print summary statistics

# Load the CSV file (replace 'data.csv' with your actual file path)
# The header parameter assumes the first row contains column names
data <- read.csv("data.csv", header = TRUE)

# Print the structure of the data
print("Data Structure:")
str(data)

# Print summary statistics
print("Summary Statistics:")
summary_stats <- summary(data)
print(summary_stats)

# Print dimensions of the dataset
print(paste("Dataset dimensions:", nrow(data), "rows and", ncol(data), "columns"))

# Print column names
print("Column names:")
print(names(data))