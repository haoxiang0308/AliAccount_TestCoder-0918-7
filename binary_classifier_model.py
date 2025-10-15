import torch
import torch.nn as nn
import torch.nn.functional as F
import random
import string

class BinaryClassifier(nn.Module):
    """
    A simple neural network for binary classification.
    """
    def __init__(self, input_size, hidden_size=64):
        super(BinaryClassifier, self).__init__()
        self.fc1 = nn.Linear(input_size, hidden_size)
        self.fc2 = nn.Linear(hidden_size, hidden_size // 2)
        self.fc3 = nn.Linear(hidden_size // 2, 1)
        self.dropout = nn.Dropout(0.2)
        
    def forward(self, x):
        x = F.relu(self.fc1(x))
        x = self.dropout(x)
        x = F.relu(self.fc2(x))
        x = self.dropout(x)
        x = torch.sigmoid(self.fc3(x))  # Sigmoid for binary classification
        return x

def create_random_filename():
    """Generate a random filename with .py extension."""
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"

# Example usage
if __name__ == "__main__":
    # Create a model with 10 input features
    model = BinaryClassifier(input_size=10)
    
    # Generate random input tensor
    sample_input = torch.randn(5, 10)  # Batch size of 5, 10 features
    output = model(sample_input)
    
    print("Model output shape:", output.shape)
    print("Sample output:", output.squeeze())
    
    # Save the model to a randomly named file
    random_filename = create_random_filename()
    torch.save(model.state_dict(), random_filename)
    print(f"Model saved to {random_filename}")
    
    # To save the model architecture as well, we can save the entire model
    full_model_filename = create_random_filename()
    torch.save(model, full_model_filename)
    print(f"Full model (architecture + weights) saved to {full_model_filename}")