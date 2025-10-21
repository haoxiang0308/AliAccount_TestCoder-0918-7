import cv2
import numpy as np
import random
import string

def generate_random_filename():
    """Generate a random filename with .jpg extension"""
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.jpg"

def main():
    # Load the image
    img = cv2.imread('sample_image.jpg')
    
    if img is None:
        print("Error: Could not load image 'sample_image.jpg'")
        return
    
    print("Image loaded successfully!")
    print(f"Image shape: {img.shape}")
    
    # Display the image
    cv2.imshow('Loaded Image', img)
    
    # Wait for a key press (0 means wait indefinitely)
    print("Press any key to continue...")
    cv2.waitKey(0)
    
    # Close the display window
    cv2.destroyAllWindows()
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Save the image with the random filename
    success = cv2.imwrite(random_filename, img)
    
    if success:
        print(f"Image saved successfully as: {random_filename}")
    else:
        print("Error: Could not save image")

if __name__ == "__main__":
    main()