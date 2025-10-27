import tensorflow as tf
from tensorflow import keras

# Keras model with one dense layer
model = keras.Sequential([
    keras.layers.Dense(10, activation='relu', input_shape=(784,))
])

# Print model summary
model.summary()
