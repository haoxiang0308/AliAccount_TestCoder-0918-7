import torch
import torch.nn as nn
import torch.nn.functional as F
import random
import string

class BinaryClassifier(nn.Module):
    """
    A neural network model for binary classification using PyTorch.
    """
    def __init__(self, input_size, hidden_size1=64, hidden_size2=32, dropout_rate=0.2):
        super(BinaryClassifier, self).__init__()
        
        # Define the layers
        self.fc1 = nn.Linear(input_size, hidden_size1)  # First fully connected layer
        self.fc2 = nn.Linear(hidden_size1, hidden_size2)  # Second fully connected layer
        self.fc3 = nn.Linear(hidden_size2, 1)  # Output layer (1 output for binary classification)
        
        # Dropout for regularization
        self.dropout = nn.Dropout(dropout_rate)
        
        # Batch normalization
        self.bn1 = nn.BatchNorm1d(hidden_size1)
        self.bn2 = nn.BatchNorm1d(hidden_size2)
    
    def forward(self, x):
        # Forward pass through the network
        x = F.relu(self.bn1(self.fc1(x)))  # Apply ReLU activation after batch norm and linear transformation
        x = self.dropout(x)  # Apply dropout
        
        x = F.relu(self.bn2(self.fc2(x)))  # Apply ReLU activation after batch norm and linear transformation
        x = self.dropout(x)  # Apply dropout
        
        x = torch.sigmoid(self.fc3(x))  # Sigmoid activation for binary classification output (0-1)
        
        return x

def create_random_filename():
    """Generate a random filename with .py extension"""
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"

def save_model_to_random_file(input_size=10):
    """Create the model and save it to a randomly named file"""
    model = BinaryClassifier(input_size)
    
    # Generate random filename
    random_filename = create_random_filename()
    
    # Create the model code as a string
    model_code = f'''import torch
import torch.nn as nn
import torch.nn.functional as F

class BinaryClassifier(nn.Module):
    """
    A neural network model for binary classification using PyTorch.
    """
    def __init__(self, input_size, hidden_size1=64, hidden_size2=32, dropout_rate=0.2):
        super(BinaryClassifier, self).__init__()
        
        # Define the layers
        self.fc1 = nn.Linear(input_size, hidden_size1)
        self.fc2 = nn.Linear(hidden_size1, hidden_size2)
        self.fc3 = nn.Linear(hidden_size2, 1)
        
        # Dropout for regularization
        self.dropout = nn.Dropout(dropout_rate)
        
        # Batch normalization
        self.bn1 = nn.BatchNorm1d(hidden_size1)
        self.bn2 = nn.BatchNorm1d(hidden_size2)
    
    def forward(self, x):
        # Forward pass through the network
        x = F.relu(self.bn1(self.fc1(x)))
        x = self.dropout(x)
        
        x = F.relu(self.bn2(self.fc2(x)))
        x = self.dropout(x)
        
        x = torch.sigmoid(self.fc3(x))  # Sigmoid activation for binary classification output (0-1)
        
        return x

# Example usage:
# model = BinaryClassifier(input_size={input_size})
'''
    
    # Write the model code to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(model_code)
    
    print(f"Binary classification model saved to {random_filename}")
    return random_filename

if __name__ == "__main__":
    # Set PyTorch to use CPU to avoid CUDA-related issues
    torch.set_default_tensor_type('torch.cuda.FloatTensor' if torch.cuda.is_available() else 'torch.FloatTensor')
    
    # Create and save the model to a randomly named file
    filename = save_model_to_random_file(input_size=10)
    print(f"Model successfully saved as: {filename}")