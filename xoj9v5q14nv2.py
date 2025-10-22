import cv2
import numpy as np
import os
import random
import string

def load_and_display_image(image_path):
    """
    Load an image, display it, and save the processed image with a random filename
    """
    # Load the image
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    print("Image loaded successfully with dimensions:", image.shape)
    # Skip GUI display in headless environment
    # cv2.imshow('Original Image', image)
    # cv2.waitKey(0)  # Wait for a key press
    # cv2.destroyAllWindows()  # Close the window
    
    # Generate a random filename for the saved image
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    output_filename = f"{random_name}.jpg"
    
    # Save the image with the random filename
    success = cv2.imwrite(output_filename, image)
    
    if success:
        print(f"Image saved as: {output_filename}")
    else:
        print("Error saving image")
    
    return output_filename

# Example usage
if __name__ == "__main__":
    # For this example, we'll create a simple test image if one doesn't exist
    test_image_path = "test_image.jpg"
    
    # Create a sample image if it doesn't exist
    if not os.path.exists(test_image_path):
        sample_img = np.zeros((300, 300, 3), dtype=np.uint8)
        sample_img[:] = [255, 100, 50]  # Fill with orange color
        cv2.rectangle(sample_img, (50, 50), (250, 250), (0, 255, 0), 3)  # Green rectangle
        cv2.putText(sample_img, 'TEST', (100, 150), cv2.FONT_HERSHEY_SIMPLEX, 2, (255, 255, 255), 3)
        cv2.imwrite(test_image_path, sample_img)
        print(f"Created test image: {test_image_path}")
    
    # Process the image
    load_and_display_image(test_image_path)