import torch
import torch.nn as nn
import torch.nn.functional as F
import torch.optim as optim
import numpy as np

class BinaryClassifier(nn.Module):
    """
    A simple neural network for binary classification using PyTorch.
    """
    def __init__(self, input_size=10, hidden_size=64, dropout_rate=0.2):
        super(BinaryClassifier, self).__init__()
        
        # Define the layers
        self.fc1 = nn.Linear(input_size, hidden_size)
        self.fc2 = nn.Linear(hidden_size, hidden_size // 2)
        self.fc3 = nn.Linear(hidden_size // 2, 1)
        
        # Dropout layer to prevent overfitting
        self.dropout = nn.Dropout(dropout_rate)
        
        # Batch normalization
        self.bn1 = nn.BatchNorm1d(hidden_size)
        self.bn2 = nn.BatchNorm1d(hidden_size // 2)
    
    def forward(self, x):
        # First layer with ReLU activation and batch normalization
        x = F.relu(self.bn1(self.fc1(x)))
        x = self.dropout(x)
        
        # Second layer with ReLU activation and batch normalization
        x = F.relu(self.bn2(self.fc2(x)))
        x = self.dropout(x)
        
        # Output layer with sigmoid activation for binary classification
        x = torch.sigmoid(self.fc3(x))
        
        return x

# Example usage and training loop
if __name__ == "__main__":
    # Define model parameters
    INPUT_SIZE = 20  # Number of input features
    HIDDEN_SIZE = 128
    LEARNING_RATE = 0.001
    EPOCHS = 100
    
    # Initialize the model
    model = BinaryClassifier(input_size=INPUT_SIZE, hidden_size=HIDDEN_SIZE)
    
    # Define loss function and optimizer
    criterion = nn.BCELoss()  # Binary Cross Entropy Loss
    optimizer = optim.Adam(model.parameters(), lr=LEARNING_RATE)
    
    # Example data (replace with your actual data loading)
    # Creating dummy data for demonstration
    batch_size = 32
    X = torch.randn(batch_size, INPUT_SIZE)
    y = torch.randint(0, 2, (batch_size, 1)).float()  # Binary labels (0 or 1)
    
    print("Model Architecture:")
    print(model)
    print(f"\nTotal parameters: {sum(p.numel() for p in model.parameters())}")
    
    # Training loop example
    model.train()
    for epoch in range(EPOCHS):
        # Forward pass
        outputs = model(X)
        loss = criterion(outputs, y)
        
        # Backward pass and optimization
        optimizer.zero_grad()
        loss.backward()
        optimizer.step()
        
        if (epoch + 1) % 20 == 0:
            print(f'Epoch [{epoch+1}/{EPOCHS}], Loss: {loss.item():.4f}')
    
    print(f'Final Loss: {loss.item():.4f}')
    
    # Example of making predictions
    model.eval()
    with torch.no_grad():
        test_data = torch.randn(5, INPUT_SIZE)
        predictions = model(test_data)
        predicted_classes = (predictions > 0.5).float()
        
        print(f"\nSample predictions: {predictions.flatten()}")
        print(f"Predicted classes: {predicted_classes.flatten()}")
    
    # Save the model
    torch.save(model.state_dict(), "binary_classifier_model.pth")
    print("\nModel saved as 'binary_classifier_model.pth'")