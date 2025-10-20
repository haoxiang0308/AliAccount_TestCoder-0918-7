import tensorflow as tf
import numpy as np
import matplotlib.pyplot as plt

# Generate sample data
X = np.random.randn(100, 1).astype(np.float32)
y = 2 * X + 1 + 0.1 * np.random.randn(100, 1).astype(np.float32)

# Create a simple linear regression model
model = tf.keras.Sequential([
    tf.keras.layers.Input(shape=(1,)),
    tf.keras.layers.Dense(1)
])

# Compile the model
model.compile(optimizer='adam', loss='mean_squared_error', metrics=['mae'])

# Train the model
print('Training the model...')
history = model.fit(X, y, epochs=50, verbose=0)

# Print final loss
print(f'Final loss: {history.history["loss"][-1]:.4f}')

# Get the learned parameters
weights, bias = model.layers[1].get_weights()  # Index 1 because of the Input layer
print(f'Learned weight: {weights[0][0]:.4f}')
print(f'Learned bias: {bias[0]:.4f}')

print('Model training completed successfully!')
