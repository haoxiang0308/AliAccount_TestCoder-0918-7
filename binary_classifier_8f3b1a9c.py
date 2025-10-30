import torch
import torch.nn as nn
import torch.nn.functional as F
import torch.optim as optim

class BinaryClassifier(nn.Module):
    """
    A simple neural network for binary classification.
    """
    def __init__(self, input_size, hidden_size=64):
        super(BinaryClassifier, self).__init__()
        # Define the layers
        self.fc1 = nn.Linear(input_size, hidden_size)
        self.fc2 = nn.Linear(hidden_size, hidden_size // 2)
        self.fc3 = nn.Linear(hidden_size // 2, 1)  # Output layer for binary classification
        self.dropout = nn.Dropout(0.2)
        
    def forward(self, x):
        # Forward pass through the network
        x = F.relu(self.fc1(x))
        x = self.dropout(x)
        x = F.relu(self.fc2(x))
        x = self.dropout(x)
        x = torch.sigmoid(self.fc3(x))  # Sigmoid activation for binary classification
        return x

# Example usage:
if __name__ == "__main__":
    # Example: creating a model for a dataset with 10 features
    model = BinaryClassifier(input_size=10, hidden_size=64)
    
    # Example input tensor (batch_size=5, input_size=10)
    example_input = torch.randn(5, 10)
    
    # Forward pass
    output = model(example_input)
    print(f"Model output shape: {output.shape}")
    print(f"Model output (probabilities): {output.flatten()}")
    
    # Example loss function and optimizer
    criterion = nn.BCELoss()  # Binary Cross Entropy Loss
    optimizer = optim.Adam(model.parameters(), lr=0.001)
    
    print("\nModel architecture:")
    print(model)