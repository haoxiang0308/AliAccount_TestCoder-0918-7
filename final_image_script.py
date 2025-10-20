import cv2
import numpy as np
import os
import sys
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def main():
    # Create a sample image in memory (since we don't know if a specific image exists)
    # This creates a 300x300 RGB image with a gradient pattern
    height, width = 300, 300
    image = np.zeros((height, width, 3), dtype=np.uint8)
    
    # Create a simple pattern
    for i in range(height):
        for j in range(width):
            image[i, j] = [(i * 255) // height, (j * 255) // width, 128]
    
    print("Image created in memory successfully.")
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Save a Python script with OpenCV functionality to the random filename
    script_content = '''import cv2
import numpy as np
import random
import string

def load_and_display_image():
    # Create a sample image in memory
    height, width = 300, 300
    image = np.zeros((height, width, 3), dtype=np.uint8)
    
    # Create a simple pattern
    for i in range(height):
        for j in range(width):
            image[i, j] = [(i * 255) // height, (j * 255) // width, 128]
    
    print("Image loaded successfully in memory.")

if __name__ == "__main__":
    load_and_display_image()
'''
    
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"New Python script saved to: {random_filename}")

if __name__ == "__main__":
    main()