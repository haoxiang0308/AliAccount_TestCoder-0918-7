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
    # Create a sample image (since we don't know if a specific image exists)
    # This creates a 300x300 RGB image with a gradient
    height, width = 300, 300
    image = np.zeros((height, width, 3), dtype=np.uint8)
    
    # Create a simple pattern for visualization
    for i in range(height):
        for j in range(width):
            image[i, j] = [(i * 255) // height, (j * 255) // width, 128]
    
    # Try to display the image, but handle the case where display is not available
    try:
        cv2.imshow('Generated Image', image)
        print("Displaying image. Press any key to continue...")
        cv2.waitKey(0)
        cv2.destroyAllWindows()
    except cv2.error as e:
        print(f"Could not display image (this is expected in headless environments): {e}")
        print("Image was created successfully in memory.")
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Save the script itself to the random filename
    script_content = '''import cv2
import numpy as np
import random
import string

def main():
    # Create a sample image (since we don't know if a specific image exists)
    # This creates a 300x300 RGB image with a gradient
    height, width = 300, 300
    image = np.zeros((height, width, 3), dtype=np.uint8)
    
    # Create a simple pattern for visualization
    for i in range(height):
        for j in range(width):
            image[i, j] = [(i * 255) // height, (j * 255) // width, 128]
    
    # Try to display the image, but handle the case where display is not available
    try:
        cv2.imshow('Generated Image', image)
        print("Displaying image. Press any key to continue...")
        cv2.waitKey(0)
        cv2.destroyAllWindows()
    except cv2.error as e:
        print(f"Could not display image (this is expected in headless environments): {e}")
        print("Image was created successfully in memory.")

if __name__ == "__main__":
    main()
'''
    
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved to: {random_filename}")

if __name__ == "__main__":
    main()