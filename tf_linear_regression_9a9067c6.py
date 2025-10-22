import tensorflow as tf
import numpy as np
import matplotlib.pyplot as plt
from sklearn.model_selection import train_test_split

def create_linear_regression_model(input_dim):
    """
    Creates a simple linear regression model using TensorFlow
    """
    model = tf.keras.Sequential([
        tf.keras.layers.Dense(1, input_shape=(input_dim,), activation='linear')
    ])
    
    model.compile(
        optimizer='adam',
        loss='mean_squared_error',
        metrics=['mae']
    )
    
    return model

def generate_sample_data(n_samples=1000, n_features=1, noise=0.1):
    """
    Generate sample data for linear regression
    """
    X = np.random.randn(n_samples, n_features)
    # Create a linear relationship: y = 2*x + 1 + noise
    y = 2 * X + 1 + noise * np.random.randn(n_samples, 1)
    
    return X, y

def main():
    print("Building a simple linear regression model with TensorFlow")
    
    # Generate sample data
    X, y = generate_sample_data(n_samples=1000, n_features=1)
    
    # Split the data into training and testing sets
    X_train, X_test, y_train, y_test = train_test_split(X, y, test_size=0.2, random_state=42)
    
    # Create the model
    model = create_linear_regression_model(input_dim=X_train.shape[1])
    
    # Display model architecture
    print("\nModel Architecture:")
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
    
    # Evaluate the model
    print("\nEvaluating the model...")
    train_loss, train_mae = model.evaluate(X_train, y_train, verbose=0)
    test_loss, test_mae = model.evaluate(X_test, y_test, verbose=0)
    
    print(f"Training Loss (MSE): {train_loss:.4f}")
    print(f"Training MAE: {train_mae:.4f}")
    print(f"Test Loss (MSE): {test_loss:.4f}")
    print(f"Test MAE: {test_mae:.4f}")
    
    # Make predictions
    y_pred = model.predict(X_test)
    
    # Print first few predictions vs actual values
    print("\nFirst 10 predictions vs actual values:")
    for i in range(10):
        print(f"Predicted: {y_pred[i][0]:.4f}, Actual: {y_test[i][0]:.4f}")
    
    # Plot training history
    plt.figure(figsize=(12, 4))
    
    plt.subplot(1, 2, 1)
    plt.plot(history.history['loss'], label='Training Loss')
    plt.plot(history.history['val_loss'], label='Validation Loss')
    plt.title('Model Loss')
    plt.xlabel('Epoch')
    plt.ylabel('Loss')
    plt.legend()
    
    plt.subplot(1, 2, 2)
    plt.scatter(y_test, y_pred, alpha=0.5)
    plt.plot([y_test.min(), y_test.max()], [y_test.min(), y_test.max()], 'r--', lw=2)
    plt.xlabel('Actual Values')
    plt.ylabel('Predicted Values')
    plt.title('Actual vs Predicted Values')
    
    plt.tight_layout()
    plt.show()
    
    # Save the model
    model.save('linear_regression_model.h5')
    print("\nModel saved as 'linear_regression_model.h5'")

if __name__ == "__main__":
    main()