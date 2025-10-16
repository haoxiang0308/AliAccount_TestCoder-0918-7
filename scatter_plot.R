# Script to create a scatter plot and save it as an image file

# Generate some random data
set.seed(123)  # for reproducible results
x <- rnorm(100)
y <- 2 * x + rnorm(100, sd = 0.5)

# Create a scatter plot
plot(x, y, main = "Scatter Plot", xlab = "X Variable", ylab = "Y Variable")

# Save the plot as a PNG file
filename <- paste0("scatter_plot_", sample(10000:99999, 1), ".png")
png(filename)
plot(x, y, main = "Scatter Plot", xlab = "X Variable", ylab = "Y Variable")
dev.off()

cat("Scatter plot saved as:", filename, "\n")