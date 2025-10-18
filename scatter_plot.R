#!/usr/bin/env Rscript

# Generate random data for scatter plot
set.seed(Sys.time())
x <- rnorm(100, mean = 50, sd = 15)
y <- rnorm(100, mean = 50, sd = 15)

# Create a random filename
random_name <- paste0("scatter_plot_", sample(1000:9999, 1), ".png")

# Create the scatter plot
plot(x, y, 
     main = "Scatter Plot", 
     xlab = "X Values", 
     ylab = "Y Values",
     pch = 19,  # solid circles
     col = rgb(0.2, 0.4, 0.8, alpha = 0.6),  # semi-transparent blue
     cex = 1.2  # size of points
)

# Add a trend line
abline(lm(y ~ x), col = "red", lwd = 2)

# Save the plot with the random filename
png(random_name, width = 800, height = 600)
plot(x, y, 
     main = "Scatter Plot", 
     xlab = "X Values", 
     ylab = "Y Values",
     pch = 19,
     col = rgb(0.2, 0.4, 0.8, alpha = 0.6),
     cex = 1.2
)
abline(lm(y ~ x), col = "red", lwd = 2)
dev.off()

cat("Scatter plot saved as:", random_name, "\n")