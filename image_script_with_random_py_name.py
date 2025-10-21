import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(ext=".py"):
    """Generate a random filename with specified extension"""
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}{ext}"

def main():
    # Load the image
    img = cv2.imread('sample_image.jpg')
    
    if img is None:
        print("Error: Could not load image 'sample_image.jpg'")
        return
    
    print("Image loaded successfully!")
    print(f"Image shape: {img.shape}")
    
    # Since we're in a headless environment, we'll skip the display
    # In a real environment with display, you would use:
    # cv2.imshow('Loaded Image', img)
    # cv2.waitKey(0)
    # cv2.destroyAllWindows()
    print("Skipping image display (headless environment)")
    
    # Generate a random filename with .py extension as requested
    random_filename = generate_random_filename(".py")
    
    # Write a Python script that contains the image data
    with open(random_filename, 'w') as f:
        f.write("# Python script generated with OpenCV image data\n")
        f.write("import cv2\nimport numpy as np\n\n")
        f.write("# Image array data\n")
        f.write(f"image_data = np.{repr(img)}\n\n")
        f.write("# Display the image\n")
        f.write("cv2.imshow('Saved Image', image_data)\n")
        f.write("cv2.waitKey(0)\n")
        f.write("cv2.destroyAllWindows()\n")
    
    if os.path.exists(random_filename):
        print(f"Python script saved successfully as: {random_filename}")
    else:
        print("Error: Could not save Python script")

if __name__ == "__main__":
    main()