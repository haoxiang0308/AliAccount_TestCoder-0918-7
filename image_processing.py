import cv2
import numpy as np
import random
import string
import os

def load_display_save_image(image_path):
    """
    Loads an image, displays it, and saves it with a random filename
    """
    # Load the image
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    # Display the image
    cv2.imshow('Loaded Image', image)
    print("Press any key to close the image window...")
    cv2.waitKey(0)  # Wait for a key press
    cv2.destroyAllWindows()  # Close the window
    
    # Generate a random filename
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    output_filename = f"{random_name}.jpg"
    
    # Save the image with the random filename
    success = cv2.imwrite(output_filename, image)
    
    if success:
        print(f"Image saved as: {output_filename}")
    else:
        print("Error saving image")

# Example usage
if __name__ == "__main__":
    # For this example, we'll create a simple image since we don't know what images are available
    # Create a simple colored image
    sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 50]  # Blue, Green, Red values
    
    # Add some shapes to make it more interesting
    cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), -1)  # Green rectangle
    cv2.circle(sample_image, (150, 150), 50, (0, 0, 255), -1)  # Red circle
    
    # Save the sample image temporarily
    temp_filename = "temp_sample.jpg"
    cv2.imwrite(temp_filename, sample_image)
    
    # Now process the image
    load_display_save_image(temp_filename)
    
    # Clean up the temporary file
    if os.path.exists(temp_filename):
        os.remove(temp_filename)