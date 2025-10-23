import tensorflow as tf
import numpy as np
import matplotlib.pyplot as plt

# Generate random data for linear regression
def generate_data(n_samples=100):
    """Generate sample data for linear regression: y = 3*x + 2 + noise"""
    X = np.random.randn(n_samples, 1).astype(np.float32)
    y = 3 * X + 2 + 0.5 * np.random.randn(n_samples, 1).astype(np.float32)
    return X, y

# Build the linear regression model
def build_model():
    """Create a simple linear regression model using TensorFlow/Keras"""
    model = tf.keras.Sequential([
        tf.keras.layers.Dense(1, input_shape=(1,), name='linear_layer')
    ])
    
    # Compile the model
    model.compile(
        optimizer='adam',
        loss='mean_squared_error',
        metrics=['mae']
    )
    
    return model

def main():
    # Generate training data
    X_train, y_train = generate_data(200)
    
    # Build the model
    model = build_model()
    
    # Print model summary
    print("Model Architecture:")
    model.summary()
    
    # Train the model
    print("\nTraining the model...")
    history = model.fit(
        X_train, y_train,
        epochs=100,
        batch_size=32,
        validation_split=0.2,
        verbose=0
    )
    
    print(f"Training completed! Final loss: {history.history['loss'][-1]:.4f}")
    
    # Test the model
    test_x = np.array([[1.0], [2.0], [3.0]], dtype=np.float32)
    predictions = model.predict(test_x)
    
    print("\nTest predictions:")
    for i in range(len(test_x)):
        expected = 3 * test_x[i][0] + 2  # True relationship: y = 3*x + 2
        print(f"x={test_x[i][0]:.1f}, predicted y={predictions[i][0]:.2f}, expected y={expected:.2f}")
    
    # Get the learned parameters
    weights, bias = model.layers[0].get_weights()
    print(f"\nLearned parameters: weight={weights[0][0]:.3f}, bias={bias[0]:.3f}")
    print(f"True parameters: weight=3.0, bias=2.0")

if __name__ == "__main__":
    main()