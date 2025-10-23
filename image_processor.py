import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(extension='.jpg'):
    """Generate a random filename with the given extension."""
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_string}{extension}"

def process_image(image_path):
    """Load, display, and save an image with a random name."""
    # Load the image
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    # Print information about the image instead of displaying it (since we're in a headless environment)
    print(f"Loaded image with shape: {image.shape}")
    print("Skipping image display (headless environment)...")
    
    # Generate a random filename for saving
    random_filename = generate_random_filename('.jpg')
    
    # Save the image with the random filename
    success = cv2.imwrite(random_filename, image)
    
    if success:
        print(f"Image saved successfully as {random_filename}")
    else:
        print("Error: Could not save the image")

if __name__ == "__main__":
    # For demonstration purposes, we'll create a sample image
    # since we don't know if there's an image in the workspace
    sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 50]  # Fill with orange color
    
    # Draw some shapes to make it more interesting
    cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 3)
    cv2.circle(sample_image, (150, 150), 50, (0, 0, 255), -1)
    cv2.putText(sample_image, 'Sample Image', (60, 100), cv2.FONT_HERSHEY_SIMPLEX, 0.8, (255, 255, 255), 2)
    
    # Save the sample image temporarily
    temp_filename = "temp_sample_image.jpg"
    cv2.imwrite(temp_filename, sample_image)
    
    # Process the sample image
    process_image(temp_filename)
    
    # Clean up the temporary file
    if os.path.exists(temp_filename):
        os.remove(temp_filename)