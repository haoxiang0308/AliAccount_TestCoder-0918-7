import tensorflow as tf
import numpy as np
import random
import os

# Set random seed for reproducibility
seed = random.randint(1, 10000)
tf.random.set_seed(seed)
np.random.seed(seed)
random.seed(seed)

# Generate random filename
random_filename = f"linear_model_{seed}.py"

# Create synthetic data for linear regression
num_samples = 1000
X = np.random.randn(num_samples, 1).astype(np.float32)
true_weight = 2.5
true_bias = 0.7
y = true_weight * X + true_bias + 0.1 * np.random.randn(num_samples, 1).astype(np.float32)

# Define the model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='adam',
              loss='mean_squared_error',
              metrics=['mae'])

# Train the model
print("Training the model...")
history = model.fit(X, y, epochs=50, verbose=0)

# Print final loss
print(f"Final loss: {history.history['loss'][-1]:.4f}")

# Print the learned parameters
learned_weight, learned_bias = model.layers[0].get_weights()
print(f"True weight: {true_weight}, Learned weight: {learned_weight[0][0]:.4f}")
print(f"True bias: {true_bias}, Learned bias: {learned_bias[0]:.4f}")

# Save the model
model.save('linear_regression_trained_model.h5')
print("Model saved as 'linear_regression_trained_model.h5'")

# Create the script content
script_content = f'''import tensorflow as tf
import numpy as np

# Simple linear regression model using TensorFlow
# Generated with random seed {seed}

# Create synthetic data
num_samples = 1000
X = np.random.randn(num_samples, 1).astype(np.float32)
true_weight = 2.5
true_bias = 0.7
y = true_weight * X + true_bias + 0.1 * np.random.randn(num_samples, 1).astype(np.float32)

# Define the model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='adam',
              loss='mean_squared_error',
              metrics=['mae'])

# Train the model
print("Training the model...")
history = model.fit(X, y, epochs=50, verbose=0)

# Print final loss
print(f"Final loss: {{history.history['loss'][-1]:.4f}}")

# Print the learned parameters
learned_weight, learned_bias = model.layers[0].get_weights()
print(f"True weight: {{true_weight}}, Learned weight: {{learned_weight[0][0]:.4f}}")
print(f"True bias: {{true_bias}}, Learned bias: {{learned_bias[0]:.4f}}")

# Save the model
model.save('linear_regression_trained_model.h5')
print("Model saved as 'linear_regression_trained_model.h5'")
'''

# Write the script to the randomly named file
with open(random_filename, 'w') as f:
    f.write(script_content)

print(f"TensorFlow linear regression script saved to {random_filename}")