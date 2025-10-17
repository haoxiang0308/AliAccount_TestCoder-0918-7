import cv2
import numpy as np

# This is the image processing script saved to a randomly named .py file
def process_image():
    # Load an image from file
    image_path = '/workspace/sample_image.jpg'
    
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Failed to load image from {image_path}")
        return
    
    print(f"Image loaded successfully with shape: {image.shape}")
    
    # In a headless environment, we can't display the image in a window
    # So we'll just simulate the display process
    print("Image processed successfully in headless mode!")
    
    # Save the processed image to a new file
    output_path = "/workspace/processed_image.jpg"
    success = cv2.imwrite(output_path, image)
    
    if success:
        print(f"Processed image saved as: {output_path}")
    else:
        print(f"Failed to save processed image")

if __name__ == "__main__":
    process_image()
