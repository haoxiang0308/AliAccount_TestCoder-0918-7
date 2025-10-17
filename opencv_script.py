import cv2
import numpy as np
import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .jpg extension"""
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.jpg"

def main():
    # Load an image from file
    image_path = '/workspace/sample_image.jpg'
    
    if not os.path.exists(image_path):
        print(f"Image file {image_path} does not exist!")
        return
    
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Failed to load image from {image_path}")
        return
    
    print(f"Image loaded successfully with shape: {image.shape}")
    
    # Display the image in a window
    cv2.imshow('Loaded Image', image)
    
    # Wait for a key press (0 means wait indefinitely until a key is pressed)
    print("Press any key to close the image window and continue...")
    cv2.waitKey(0)
    
    # Close the display window
    cv2.destroyAllWindows()
    
    # Generate a random filename for saving
    random_filename = generate_random_filename()
    
    # Save the image with the random filename
    success = cv2.imwrite(random_filename, image)
    
    if success:
        print(f"Image saved successfully as: {random_filename}")
    else:
        print(f"Failed to save image as: {random_filename}")

if __name__ == "__main__":
    main()