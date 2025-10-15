import cv2
import numpy as np
import os
import random
import string

def generate_random_filename():
    """Generate a random filename with .png extension"""
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.png"

def main():
    # Create a sample image to work with
    width, height = 400, 300
    sample_image = np.zeros((height, width, 3), dtype=np.uint8)
    
    # Add some color patterns to the image
    sample_image[50:150, 50:150] = [255, 0, 0]  # Blue square
    sample_image[100:200, 200:300] = [0, 255, 0]  # Green square
    sample_image[150:250, 100:200] = [0, 0, 255]  # Red square
    
    # Save the sample image
    sample_filename = "sample_input.jpg"
    cv2.imwrite(sample_filename, sample_image)
    print(f"Created sample image: {sample_filename}")
    
    # Load the image using OpenCV
    image = cv2.imread(sample_filename)
    
    if image is None:
        print("Error: Could not load image")
        return
    
    print(f"Loaded image with shape: {image.shape}")
    
    print("Image loaded successfully (skipping display in headless environment)")
    
    # Generate a random filename for saving
    output_filename = generate_random_filename()
    
    # Save the image with the random filename
    success = cv2.imwrite(output_filename, image)
    
    if success:
        print(f"Image saved successfully as: {output_filename}")
    else:
        print("Error: Could not save image")

if __name__ == "__main__":
    main()