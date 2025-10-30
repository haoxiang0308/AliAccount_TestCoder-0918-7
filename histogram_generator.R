# Function to generate a histogram and save it with a random filename
generate_histogram <- function(data = NULL, n = 100, bins = 30, output_dir = ".") {
  # Load ggplot2 if not already loaded
  if (!require(ggplot2)) {
    install.packages("ggplot2")
    library(ggplot2)
  }
  
  # Generate sample data if none provided
  if (is.null(data)) {
    data <- rnorm(n)
  }
  
  # Create a random filename
  random_name <- paste0(sample(c(letters, LETTERS, 0:9), 10, replace = TRUE), collapse = "")
  filename <- file.path(output_dir, paste0("histogram_", random_name, ".png"))
  
  # Create the histogram using ggplot2
  p <- ggplot(data.frame(x = data), aes(x = x)) +
    geom_histogram(bins = bins, fill = "skyblue", color = "black", alpha = 0.7) +
    labs(title = "Histogram", x = "Value", y = "Frequency") +
    theme_minimal()
  
  # Save the plot
  ggsave(filename, plot = p, width = 8, height = 6)
  
  # Return the filename
  cat("Histogram saved as:", filename, "\n")
  return(filename)
}

# Example usage:
# generate_histogram()
# generate_histogram(rnorm(200), bins = 20)