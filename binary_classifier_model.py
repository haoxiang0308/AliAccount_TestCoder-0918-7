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
        x = torch.sigmoid(self.fc3(x))
        return x

def save_model_to_random_file(input_size, hidden_size=64):
    """
    Creates a binary classifier model and saves the code to a randomly named file.
    """
    # Generate a random filename
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
    
    model_code = f'''import torch
import torch.nn as nn
import torch.nn.functional as F

class BinaryClassifier(nn.Module):
    """
    A neural network for binary classification.
    Input size: {input_size}
    Hidden size: {hidden_size}
    """
    def __init__(self, input_size={input_size}, hidden_size={hidden_size}):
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
        x = torch.sigmoid(self.fc3(x))
        return x

# Example usage:
if __name__ == "__main__":
    # Create model instance
    model = BinaryClassifier(input_size={input_size}, hidden_size={hidden_size})
    
    # Example input tensor (CPU only)
    example_input = torch.randn(1, {input_size})
    
    # Forward pass
    output = model(example_input)
    print(f"Model output: {{output.item():.4f}}")
    print(f"Model prediction (rounded): {{round(output.item())}}")
'''
    
    with open(random_name, 'w') as f:
        f.write(model_code)
    
    print(f"Binary classification model saved to: {random_name}")
    return random_name

if __name__ == "__main__":
    # Example: Create a model for input size of 10 features
    random_file_name = save_model_to_random_file(input_size=10)
    
    # Create an instance of the model
    model = BinaryClassifier(input_size=10)
    
    # Example input tensor
    example_input = torch.randn(1, 10)
    
    # Forward pass
    output = model(example_input)
    print(f"Model output: {output.item():.4f}")
    print(f"Model prediction (rounded): {round(output.item())}")