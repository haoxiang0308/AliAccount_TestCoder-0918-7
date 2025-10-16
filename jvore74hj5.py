import cv2
import numpy as np

# This script was randomly generated
def process_image(image_path="sample_image.jpg"):
    """Load and display an image."""
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    print('Image processed in the randomly generated script')
    print(f'Image shape: {image.shape}')

if __name__ == "__main__":
    # Using the same image path as the original
    process_image()
