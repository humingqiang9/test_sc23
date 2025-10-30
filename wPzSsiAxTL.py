import tensorflow as tf
import numpy as np
import matplotlib.pyplot as plt

# Generate synthetic data for linear regression
np.random.seed(42)
X = np.random.randn(1000, 1).astype(np.float32)
true_slope = 2.5
true_intercept = 1.0
noise = 0.1 * np.random.randn(1000, 1).astype(np.float32)
y = true_slope * X + true_intercept + noise

# Create the model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='adam',
              loss='mean_squared_error',
              metrics=['mae'])

# Display model summary
model.summary()

# Train the model
history = model.fit(X, y, epochs=100, verbose=0)

# Get the learned parameters
slope, intercept = model.layers[0].get_weights()
print(f"Learned slope: {slope[0][0]:.3f}")
print(f"Learned intercept: {intercept[0]:.3f}")
print(f"True slope: {true_slope}, True intercept: {true_intercept}")

# Make predictions
predictions = model.predict(X)

# Plot the results
plt.figure(figsize=(10, 6))
plt.scatter(X, y, alpha=0.5, label='Data')
plt.plot(X, predictions, color='red', label='Fitted line')
plt.xlabel('X')
plt.ylabel('y')
plt.title('Linear Regression with TensorFlow')
plt.legend()
plt.grid(True)
plt.show()

# Print final loss
final_loss = history.history['loss'][-1]
print(f"Final loss: {final_loss:.6f}")