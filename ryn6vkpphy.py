import cv2
import numpy as np

def main():
    # Load an image (you can change the path to any image you want)
    img = cv2.imread('test_image.jpg')  # Replace with your image path
    
    if img is None:
        print("Could not load image")
        return
    
    print(f"Image loaded successfully. Shape: {img.shape}")
    
    # Display basic image info
    height, width, channels = img.shape
    print(f"Image dimensions: {width}x{height}, Channels: {channels}")

if __name__ == "__main__":
    main()
