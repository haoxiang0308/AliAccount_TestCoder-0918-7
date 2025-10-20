import tensorflow as tf
import numpy as np

# Generate sample data
X = np.random.randn(100, 1).astype(np.float32)
y = 2 * X + 1 + 0.1 * np.random.randn(100, 1).astype(np.float32)

# Define model parameters
W = tf.Variable(tf.random.normal([1, 1]), name='weight')
b = tf.Variable(tf.zeros([1]), name='bias')

# Define the linear regression model
def linear_regression(x):
    return tf.matmul(x, W) + b

# Define the loss function
def mean_square_loss(y_pred, y_true):
    return tf.reduce_mean(tf.square(y_pred - y_true))

# Define the optimizer
optimizer = tf.optimizers.Adam(learning_rate=0.01)

# Training loop
print('Training the model...')
for epoch in range(50):
    with tf.GradientTape() as tape:
        predictions = linear_regression(X)
        loss = mean_square_loss(predictions, y)
    
    gradients = tape.gradient(loss, [W, b])
    optimizer.apply_gradients(zip(gradients, [W, b]))
    
    if epoch % 10 == 0:
        print(f'Epoch {epoch}, Loss: {loss:.4f}')

# Final results
final_loss = mean_square_loss(linear_regression(X), y)
print(f'Final loss: {final_loss:.4f}')
print(f'Learned weight: {W.numpy()[0][0]:.4f}')
print(f'Learned bias: {b.numpy()[0]:.4f}')

print('Model training completed successfully!')
