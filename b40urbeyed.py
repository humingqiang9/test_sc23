import torch
import torch.nn as nn
import torch.nn.functional as F
import torch.optim as optim

class BinaryClassifier(nn.Module):
    """
    A simple neural network for binary classification.
    This model consists of an input layer, two hidden layers, and an output layer.
    ReLU activation is used for hidden layers and sigmoid for the output.
    """
    
    def __init__(self, input_size, hidden_size1=64, hidden_size2=32, dropout_rate=0.2):
        """
        Initialize the neural network layers.
        
        Args:
            input_size (int): Number of input features
            hidden_size1 (int): Size of first hidden layer
            hidden_size2 (int): Size of second hidden layer
            dropout_rate (float): Dropout rate for regularization
        """
        super(BinaryClassifier, self).__init__()
        
        # Define the layers
        self.fc1 = nn.Linear(input_size, hidden_size1)  # First hidden layer
        self.fc2 = nn.Linear(hidden_size1, hidden_size2)  # Second hidden layer
        self.fc3 = nn.Linear(hidden_size2, 1)  # Output layer (1 output for binary classification)
        
        # Dropout layer for regularization
        self.dropout = nn.Dropout(dropout_rate)
        
        # Batch normalization layers
        self.bn1 = nn.BatchNorm1d(hidden_size1)
        self.bn2 = nn.BatchNorm1d(hidden_size2)
    
    def forward(self, x):
        """
        Forward pass through the network.
        
        Args:
            x (torch.Tensor): Input tensor of shape (batch_size, input_size)
            
        Returns:
            torch.Tensor: Output tensor of shape (batch_size, 1) with sigmoid activation
        """
        # First hidden layer with ReLU activation and batch normalization
        x = F.relu(self.bn1(self.fc1(x)))
        x = self.dropout(x)
        
        # Second hidden layer with ReLU activation and batch normalization
        x = F.relu(self.bn2(self.fc2(x)))
        x = self.dropout(x)
        
        # Output layer with sigmoid activation for binary classification
        x = torch.sigmoid(self.fc3(x))
        
        return x

def train_model(model, train_loader, criterion, optimizer, num_epochs=10, device='cpu'):
    """
    Train the binary classifier model.
    
    Args:
        model (nn.Module): The model to train
        train_loader (DataLoader): Training data loader
        criterion: Loss function
        optimizer: Optimization algorithm
        num_epochs (int): Number of training epochs
        device (str): Device to train on ('cpu' or 'cuda')
    """
    model.train()
    for epoch in range(num_epochs):
        total_loss = 0
        for batch_idx, (data, target) in enumerate(train_loader):
            data, target = data.to(device), target.to(device)
            
            optimizer.zero_grad()  # Clear gradients
            output = model(data)   # Forward pass
            loss = criterion(output, target.unsqueeze(1).float())  # Calculate loss
            loss.backward()        # Backward pass
            optimizer.step()       # Update weights
            
            total_loss += loss.item()
        
        avg_loss = total_loss / len(train_loader)
        print(f'Epoch [{epoch+1}/{num_epochs}], Loss: {avg_loss:.4f}')

def evaluate_model(model, test_loader, device='cpu'):
    """
    Evaluate the model on test data.
    
    Args:
        model (nn.Module): Trained model
        test_loader (DataLoader): Test data loader
        device (str): Device to evaluate on
        
    Returns:
        float: Accuracy of the model
    """
    model.eval()
    correct = 0
    total = 0
    
    with torch.no_grad():
        for data, target in test_loader:
            data, target = data.to(device), target.to(device)
            outputs = model(data)
            predicted = (outputs > 0.5).float()  # Apply threshold for binary classification
            total += target.size(0)
            correct += (predicted.squeeze() == target.float()).sum().item()
    
    accuracy = 100 * correct / total
    return accuracy

# Example usage:
if __name__ == "__main__":
    # Example: Create a model for binary classification with 10 input features
    input_size = 10
    model = BinaryClassifier(input_size=input_size)
    
    print("Model Architecture:")
    print(model)
    
    # Example of how to initialize optimizer and loss function
    criterion = nn.BCELoss()  # Binary Cross Entropy Loss
    optimizer = optim.Adam(model.parameters(), lr=0.001)  # Adam optimizer
    
    print("\nModel is ready for training!")
    print(f"Input size: {input_size}")
    print(f"Criterion: {criterion}")
    print(f"Optimizer: {optimizer}")