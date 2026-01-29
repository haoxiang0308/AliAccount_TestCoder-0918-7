# R Script: Load CSV and Print Summary Statistics
# Generated automatically

# Load the CSV file (replace 'data.csv' with your actual file path)
data <- read.csv("data.csv")

# Print summary statistics
cat("=== Summary Statistics ===\n")
print(summary(data))

# Print additional information
cat("\n=== Data Structure ===\n")
print(str(data))

cat("\n=== First 6 Rows ===\n")
print(head(data))
