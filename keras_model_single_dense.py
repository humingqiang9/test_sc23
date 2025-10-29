import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers
import numpy as np

# Create a model with only one dense layer
model = keras.Sequential([
    layers.Dense(64, activation='relu', input_shape=(10,))  # Single dense layer with 64 units
])

# Compile the model
model.compile(optimizer='adam',
              loss='mse',  # Using mean squared error for a regression task
              metrics=['mae'])  # Mean absolute error as metric

# Display model summary
model.summary()

print("Keras model with single dense layer created successfully!")