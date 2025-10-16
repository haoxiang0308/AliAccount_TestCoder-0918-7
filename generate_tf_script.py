import random
import string
import os
from datetime import datetime

def generate_random_filename():
    """Generate a random filename with timestamp"""
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    random_suffix = ''.join(random.choices(string.ascii_lowercase + string.digits, k=6))
    return f"tf_linear_model_{timestamp}_{random_suffix}.py"

def create_tensorflow_script():
    """Create the TensorFlow linear regression script content"""
    script_content = '''import tensorflow as tf
import numpy as np
import os
from datetime import datetime

def create_linear_regression_model():
    """
    Creates a simple linear regression model using TensorFlow
    """
    # Generate sample data for linear regression (y = 2x + 1 + noise)
    num_samples = 1000
    x_train = np.random.randn(num_samples, 1).astype(np.float32)
    y_train = 2 * x_train + 1 + 0.1 * np.random.randn(num_samples, 1).astype(np.float32)
    
    # Define the model
    model = tf.keras.Sequential([
        tf.keras.layers.Dense(units=1, input_shape=(1,))
    ])
    
    # Compile the model
    model.compile(
        optimizer='sgd',  # Stochastic Gradient Descent
        loss='mean_squared_error',
        metrics=['mae']  # Mean Absolute Error
    )
    
    # Train the model
    print("Training the model...")
    history = model.fit(x_train, y_train, epochs=100, verbose=0)
    
    # Print final loss
    final_loss = history.history['loss'][-1]
    print(f"Final training loss: {final_loss}")
    
    # Test the model with a sample
    sample_input = np.array([[1.0]], dtype=np.float32)
    prediction = model.predict(sample_input)
    expected = 2 * 1.0 + 1  # y = 2x + 1
    print(f"Sample prediction for x=1.0: {prediction[0][0]:.2f}, expected: {expected:.2f}")
    
    return model

def save_model_with_random_name(model):
    """
    Save the model to a file with a random name
    """
    # Generate a random filename with timestamp
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    random_suffix = np.random.randint(10000, 99999)
    filename = f"tf_trained_model_{timestamp}_{random_suffix}.h5"
    
    filepath = os.path.join(".", filename)
    model.save(filepath)
    print(f"Model saved as: {filepath}")
    
    return filepath

if __name__ == "__main__":
    # Check if TensorFlow is available
    try:
        # Create the model
        model = create_linear_regression_model()
        
        # Save the model with a random name
        saved_path = save_model_with_random_name(model)
        
        print("Linear regression model created and saved successfully!")
    except ImportError:
        print("TensorFlow not available. Install with: pip install tensorflow")
    except Exception as e:
        print(f"An error occurred: {e}")
'''
    return script_content

def main():
    # Generate the TensorFlow script content
    script_content = create_tensorflow_script()
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Write the script to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"TensorFlow script saved as: {random_filename}")
    print("To run this script, you'll need to install TensorFlow first:")
    print("pip install tensorflow")
    print("Then run:")
    print(f"python {random_filename}")

if __name__ == "__main__":
    main()