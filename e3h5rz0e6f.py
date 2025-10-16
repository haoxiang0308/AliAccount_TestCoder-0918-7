import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(extension=".jpg"):
    """Generate a random filename with the specified extension."""
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(10))
    return random_name + extension

def load_display_save_image(input_path):
    """
    Load an image, display it (if possible), and save it with a random filename.
    """
    # Load the image
    img = cv2.imread(input_path)
    
    if img is None:
        print(f"Error: Could not load image from {input_path}")
        return
    
    print(f"Image loaded successfully with shape: {img.shape}")
    
    # Check if we're in a headless environment before attempting to display
    import os
    if os.getenv('DISPLAY'):
        # Display the image
        cv2.imshow('Loaded Image', img)
        
        # Wait for a key press
        print("Press any key to close the image window...")
        cv2.waitKey(0)
        cv2.destroyAllWindows()
        print("Image displayed successfully")
    else:
        print("Running in headless environment, skipping image display")
    
    # Generate a random filename
    random_filename = generate_random_filename(".jpg")
    
    # Save the image with the random filename
    success = cv2.imwrite(random_filename, img)
    
    if success:
        print(f"Image saved successfully as: {random_filename}")
    else:
        print("Error: Could not save the image")
    
    return random_filename

# Example usage
if __name__ == "__main__":
    # Use the test image we created
    input_image_path = "test_image.jpg"
    
    if os.path.exists(input_image_path):
        saved_filename = load_display_save_image(input_image_path)
        print(f"Process completed. Image saved as: {saved_filename}")
    else:
        print(f"Input image {input_image_path} not found!")