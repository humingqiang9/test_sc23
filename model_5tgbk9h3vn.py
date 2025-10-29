import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers

# Create a Keras model with one dense layer
model = keras.Sequential([
    layers.Dense(32, activation='relu', input_shape=(20,))  # Single dense layer with 32 units
])

# Compile the model
model.compile(optimizer='adam',
              loss='sparse_categorical_crossentropy',
              metrics=['accuracy'])

# Display model information
model.summary()

print("Keras model with one dense layer created successfully!")