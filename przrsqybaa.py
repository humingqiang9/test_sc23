import tensorflow as tf
import numpy as np
import random
import string

# Generate random data for demonstration
num_samples = 1000
X = np.random.randn(num_samples, 1).astype(np.float32)
true_weight = 2.5
true_bias = 1.0
y = true_weight * X + true_bias + 0.1 * np.random.randn(num_samples, 1).astype(np.float32)

# Create a simple linear regression model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Compile the model
model.compile(
    optimizer='adam',
    loss='mean_squared_error',
    metrics=['mae']
)

# Train the model
print("Training the model...")
history = model.fit(X, y, epochs=50, verbose=1, validation_split=0.2)

# Print final metrics
print(f"Final training loss: {history.history['loss'][-1]:.4f}")
print(f"Final validation loss: {history.history['val_loss'][-1]:.4f}")

# Example prediction
sample_input = np.array([[1.0], [2.0], [3.0]], dtype=np.float32)
predictions = model.predict(sample_input)
print(f"Sample predictions for inputs {sample_input.flatten()}: {predictions.flatten()}")

print("Model summary:")
model.summary()

# Save the model
model.save('linear_regression_trained_model.h5')
print("Model saved as 'linear_regression_trained_model.h5'")