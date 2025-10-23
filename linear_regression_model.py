import tensorflow as tf
import numpy as np
import random
import string

# Generate random data for demonstration
def generate_sample_data():
    # Generate random x values
    x = np.random.randn(100, 1).astype(np.float32)
    # Generate y = 2*x + 1 + noise
    y = 2 * x + 1 + 0.1 * np.random.randn(100, 1).astype(np.float32)
    return x, y

# Create the model
def create_linear_model():
    model = tf.keras.Sequential([
        tf.keras.layers.Dense(1, input_shape=(1,))
    ])
    return model

# Main execution
if __name__ == "__main__":
    # Generate sample data
    x_train, y_train = generate_sample_data()
    
    # Create the model
    model = create_linear_model()
    
    # Compile the model
    model.compile(optimizer='sgd', loss='mean_squared_error', metrics=['mae'])
    
    # Print model summary
    print("Model Summary:")
    model.summary()
    
    # Train the model
    print("\nTraining the model...")
    history = model.fit(x_train, y_train, epochs=50, verbose=0)
    
    # Print final loss
    print(f"Final loss: {history.history['loss'][-1]:.4f}")
    
    # Test with a sample prediction
    sample_x = np.array([[1.0]], dtype=np.float32)
    prediction = model.predict(sample_x)
    print(f"Prediction for x=1.0: {prediction[0][0]:.4f}")
    print(f"Expected value (2*1.0 + 1 = 3.0): 3.0")