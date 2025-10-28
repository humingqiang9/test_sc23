import tensorflow as tf
import numpy as np
import random

# Set random seed for reproducibility
random.seed(42)
np.random.seed(42)
tf.random.set_seed(42)

def create_linear_regression_model():
    """
    Creates a simple linear regression model using TensorFlow
    """
    # Create a Sequential model with one Dense layer
    model = tf.keras.Sequential([
        tf.keras.layers.Dense(units=1, input_shape=[1])
    ])
    
    # Compile the model with optimizer, loss function, and metrics
    model.compile(
        optimizer='sgd',  # Stochastic Gradient Descent
        loss='mean_squared_error',
        metrics=['mae']  # Mean Absolute Error
    )
    
    return model

def generate_sample_data(num_samples=100):
    """
    Generate sample data for linear regression: y = 2x + 1 + noise
    """
    X = np.random.randn(num_samples, 1).astype(np.float32)
    y = 2 * X + 1 + 0.1 * np.random.randn(num_samples, 1).astype(np.float32)
    
    return X, y

def main():
    print("Creating linear regression model...")
    model = create_linear_regression_model()
    
    print("Model architecture:")
    model.summary()
    
    print("\nGenerating sample data...")
    X_train, y_train = generate_sample_data(1000)
    X_test, y_test = generate_sample_data(200)
    
    print(f"Training data shape: X={X_train.shape}, y={y_train.shape}")
    
    print("\nTraining the model...")
    history = model.fit(
        X_train, y_train,
        epochs=50,
        validation_data=(X_test, y_test),
        verbose=1
    )
    
    print("\nTraining completed!")
    
    print("\nEvaluating the model...")
    test_loss, test_mae = model.evaluate(X_test, y_test, verbose=0)
    print(f"Test Loss (MSE): {test_loss:.4f}")
    print(f"Test MAE: {test_mae:.4f}")
    
    # Make a prediction on a new sample
    sample_input = np.array([[1.0]], dtype=np.float32)
    prediction = model.predict(sample_input, verbose=0)
    print(f"\nPrediction for input {sample_input[0][0]}: {prediction[0][0]:.4f}")
    print(f"Expected value (2*x + 1): {2 * sample_input[0][0] + 1:.4f}")
    
    # Save the trained model
    model.save('linear_regression_trained_model.h5')
    print("\nModel saved as 'linear_regression_trained_model.h5'")

if __name__ == "__main__":
    main()