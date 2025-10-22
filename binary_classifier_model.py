import torch
import torch.nn as nn
import torch.nn.functional as F
import random
import string

class BinaryClassifier(nn.Module):
    """
    A PyTorch neural network model for binary classification.
    This model consists of an input layer, two hidden layers, and an output layer.
    The final layer uses a sigmoid activation to output a probability for binary classification.
    """
    
    def __init__(self, input_size, hidden_size1=64, hidden_size2=32, dropout_rate=0.2):
        """
        Initialize the binary classifier model.
        
        Args:
            input_size (int): Number of input features
            hidden_size1 (int): Number of neurons in the first hidden layer
            hidden_size2 (int): Number of neurons in the second hidden layer
            dropout_rate (float): Dropout rate for regularization
        """
        super(BinaryClassifier, self).__init__()
        
        # Define the layers
        self.fc1 = nn.Linear(input_size, hidden_size1)
        self.fc2 = nn.Linear(hidden_size1, hidden_size2)
        self.fc3 = nn.Linear(hidden_size2, 1)  # Output layer for binary classification
        
        # Define dropout for regularization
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

def create_model(input_size, hidden_size1=64, hidden_size2=32, dropout_rate=0.2):
    """
    Factory function to create and return a binary classifier model.
    
    Args:
        input_size (int): Number of input features
        hidden_size1 (int): Number of neurons in the first hidden layer
        hidden_size2 (int): Number of neurons in the second hidden layer
        dropout_rate (float): Dropout rate for regularization
        
    Returns:
        BinaryClassifier: The initialized model
    """
    model = BinaryClassifier(
        input_size=input_size,
        hidden_size1=hidden_size1,
        hidden_size2=hidden_size2,
        dropout_rate=dropout_rate
    )
    return model

# Example usage
if __name__ == "__main__":
    # Create a model for binary classification with 10 input features
    input_size = 10
    model = create_model(input_size)
    
    print(f"Model architecture:\n{model}")
    
    # Test with a random input tensor
    test_input = torch.randn(5, input_size)  # 5 samples, 10 features each
    output = model(test_input)
    
    print(f"\nInput shape: {test_input.shape}")
    print(f"Output shape: {output.shape}")
    print(f"Output values: {output.flatten()}")
    
    # Example of how to save the model
    # Generate a random filename
    random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.pth'
    torch.save(model.state_dict(), random_filename)
    print(f"\nModel saved to: {random_filename}")
    
    # Example of how to load the model
    new_model = create_model(input_size)
    new_model.load_state_dict(torch.load(random_filename))
    new_model.eval()
    print("Model loaded successfully!")