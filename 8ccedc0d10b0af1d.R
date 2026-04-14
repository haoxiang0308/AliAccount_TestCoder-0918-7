# Load required libraries (base R is sufficient for this task)

# Function to load CSV and print summary statistics
print_summary_stats <- function(file_path) {
  # Check if file exists
  if (!file.exists(file_path)) {
    stop(paste("File not found:", file_path))
  }
  
  # Load the CSV file
  data <- read.csv(file_path, stringsAsFactors = FALSE)
  
  # Print basic information
  cat("=== Dataset Summary ===\n")
  cat("Number of rows:", nrow(data), "\n")
  cat("Number of columns:", ncol(data), "\n")
  cat("Column names:", paste(names(data), collapse = ", "), "\n\n")
  
  # Print summary statistics
  cat("=== Summary Statistics ===\n")
  print(summary(data))
  
  # Print structure
  cat("\n=== Data Structure ===\n")
  str(data)
  
  # Print first few rows
  cat("\n=== First 6 Rows ===\n")
  print(head(data))
}

# Main execution
if (!interactive()) {
  args <- commandArgs(trailingOnly = TRUE)
  if (length(args) >= 1) {
    print_summary_stats(args[1])
  } else {
    cat("Usage: Rscript script_name.R <csv_file_path>\n")
    cat("Example: Rscript script_name.R data.csv\n")
  }
}
