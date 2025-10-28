import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers
import numpy as np

# Create a simple model with one dense layer
model = keras.Sequential([
    layers.Input(shape=(5,)),  # Input layer
    layers.Dense(10, activation='relu')  # Dense layer with 10 neurons
])

# Display model summary
model.summary()

# Save the model in HDF5 format
model.save('simple_dense_model.h5')

print("Model created and saved successfully!")