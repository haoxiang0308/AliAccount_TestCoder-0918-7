import tensorflow as tf
import numpy as np

# Simple linear regression model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='sgd', loss='mean_squared_error')

# Sample data
X = np.array([[1.0], [2.0], [3.0], [4.0], [5.0]], dtype=np.float32)
y = np.array([[2.0], [4.0], [6.0], [8.0], [10.0]], dtype=np.float32)  # y = 2*x

# Train the model
print("Training model...")
model.fit(X, y, epochs=10, verbose=0)

# Make a prediction
prediction = model.predict([[6.0]])[0][0]
print(f"Prediction for input 6.0: {prediction}")
print("Expected value is approximately 12.0")
