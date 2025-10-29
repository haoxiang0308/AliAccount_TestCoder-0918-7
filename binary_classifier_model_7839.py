import torch
import torch.nn as nn
import torch.nn.functional as F

class BinaryClassifier(nn.Module):
    """
    A PyTorch neural network model for binary classification.
    """
    def __init__(self, input_size, hidden_sizes=[64, 32], dropout_rate=0.2):
        """
        Initialize the neural network.
        
        Args:
            input_size (int): Number of input features
            hidden_sizes (list): List of hidden layer sizes
            dropout_rate (float): Dropout rate for regularization
        """
        super(BinaryClassifier, self).__init__()
        
        layers = []
        prev_size = input_size
        
        # Create hidden layers
        for hidden_size in hidden_sizes:
            layers.append(nn.Linear(prev_size, hidden_size))
            layers.append(nn.ReLU())
            layers.append(nn.Dropout(dropout_rate))
            prev_size = hidden_size
        
        # Output layer for binary classification
        layers.append(nn.Linear(prev_size, 1))
        layers.append(nn.Sigmoid())  # Sigmoid for binary classification output
        
        self.network = nn.Sequential(*layers)
    
    def forward(self, x):
        """
        Forward pass of the network.
        
        Args:
            x (torch.Tensor): Input tensor
            
        Returns:
            torch.Tensor: Output probabilities for binary classification
        """
        return self.network(x)

# Example usage
if __name__ == "__main__":
    # Create a model instance for a dataset with 10 features
    model = BinaryClassifier(input_size=10, hidden_sizes=[64, 32, 16], dropout_rate=0.3)
    
    # Print model architecture
    print("Model Architecture:")
    print(model)
    
    # Example forward pass with dummy data
    dummy_input = torch.randn(5, 10)  # 5 samples, 10 features each
    output = model(dummy_input)
    print(f"\nInput shape: {dummy_input.shape}")
    print(f"Output shape: {output.shape}")
    print(f"Output (probabilities): {output.flatten()}")
    
    # Save the model's state dict
    torch.save(model.state_dict(), 'binary_classifier_model.pth')
    print("\nModel state dictionary saved to 'binary_classifier_model.pth'")
    
    # Example of how to load the model
    new_model = BinaryClassifier(input_size=10, hidden_sizes=[64, 32, 16], dropout_rate=0.3)
    new_model.load_state_dict(torch.load('binary_classifier_model.pth'))
    new_model.eval()
    print("Model loaded successfully!")