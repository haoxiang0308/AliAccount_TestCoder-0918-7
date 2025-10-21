# R script to load a CSV file and print summary statistics

# Load CSV file
# Note: Replace 'your_file.csv' with the actual path to your CSV file
data <- read.csv("your_file.csv")

# Print basic summary statistics
print("Summary Statistics:")
print(summary(data))

# Additional statistics
print("Structure of the data:")
str(data)

print("First few rows:")
print(head(data))

print("Dimensions of the data:")
print(dim(data))