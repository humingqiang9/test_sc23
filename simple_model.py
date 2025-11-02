import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers

# Create a simple model with one dense layer
model = keras.Sequential([
    layers.Input(shape=(784,)),
    layers.Dense(10, activation='relu')
])

print("Keras model with one dense layer created successfully!")
print("Model summary:")
print(model.summary())