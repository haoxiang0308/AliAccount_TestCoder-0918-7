import cv2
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
