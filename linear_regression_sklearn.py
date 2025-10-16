import numpy as np
import random
from sklearn.linear_model import LinearRegression
from sklearn.model_selection import train_test_split
from sklearn.metrics import mean_squared_error, mean_absolute_error
import joblib

# Set random seed for reproducibility
random_seed = random.randint(1, 10000)
np.random.seed(random_seed)
random.seed(random_seed)

# Generate sample data for linear regression
num_samples = 1000
X = np.random.randn(num_samples, 1).astype(np.float32)
true_weights = 2.5
true_bias = 0.5
y = true_weights * X + true_bias + 0.1 * np.random.randn(num_samples, 1).astype(np.float32)

# Split the data into training and testing sets
X_train, X_test, y_train, y_test = train_test_split(X, y, test_size=0.2, random_state=random_seed)

# Build the linear regression model
model = LinearRegression()

# Train the model
print("Training the model...")
model.fit(X_train, y_train)

# Evaluate the model
print("Evaluating the model...")
y_pred = model.predict(X_test)
mse = mean_squared_error(y_test, y_pred)
mae = mean_absolute_error(y_test, y_pred)

print(f"Test MSE: {mse}")
print(f"Test MAE: {mae}")

# Make predictions
print("\nMaking predictions...")
predictions = model.predict(X_test[:5])
print("First 5 predictions vs actual values:")
for i in range(5):
    print(f"X: {X_test[i][0]:.3f}, Predicted: {predictions[i][0]:.3f}, Actual: {y_test[i][0]:.3f}")

# Print learned parameters
learned_weight = model.coef_[0][0]
learned_bias = model.intercept_[0]
print(f"\nLearned weight: {learned_weight:.3f} (true: {true_weights})")
print(f"Learned bias: {learned_bias:.3f} (true: {true_bias})")

# Save the model with a random name
model_filename = f"linear_model_{random.randint(1000, 9999)}.joblib"
joblib.dump(model, model_filename)
print(f"\nModel saved successfully as {model_filename} with random seed: {random_seed}")