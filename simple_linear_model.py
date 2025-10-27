import tensorflow as tf
import numpy as np
import random
import string

# Generate a random filename
def generate_random_filename():
    letters = string.ascii_lowercase
    random_string = ''.join(random.choice(letters) for i in range(10))
    return f"linear_model_{random_string}.py"

# Create sample data for linear regression
X = np.array([[1.0], [2.0], [3.0], [4.0], [5.0]], dtype=np.float32)
y = np.array([[2.0], [4.0], [6.0], [8.0], [10.0]], dtype=np.float32)  # y = 2*x

# Create a simple linear regression model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='sgd', loss='mean_squared_error')

# Train the model for fewer epochs to make it faster
print("Training the model...")
model.fit(X, y, epochs=10, verbose=1)

# Print model summary
print("\nModel Summary:")
model.summary()

# Make a prediction
print(f"\nPrediction for input 6.0: {model.predict([[6.0]])[0][0]}")
print("Expected value is approximately 12.0 (since y = 2*x)")

# Save the model code to a randomly named .py file
random_filename = generate_random_filename()

# Create the content for the new file
script_content = f'''import tensorflow as tf
import numpy as np

# Simple linear regression model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='sgd', loss='mean_squared_error')

# Sample data
X = np.array({X.tolist()}, dtype=np.float32)
y = np.array({y.tolist()}, dtype=np.float32)

# Train the model
print("Training model...")
model.fit(X, y, epochs=10, verbose=0)

# Make a prediction
prediction = model.predict([[6.0]])[0][0]
print(f"Prediction for input 6.0: {{prediction}}")
print("Expected value is approximately 12.0")
'''

# Write the content to the randomly named file
with open(random_filename, 'w') as f:
    f.write(script_content)

print(f"\nA new file '{random_filename}' has been created with the linear regression model code.")