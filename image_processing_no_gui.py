import cv2
import numpy as np
import random
import string
import os

def load_and_save_image_random_name(image_path):
    """
    Loads an image and saves it with a randomly generated filename
    """
    # Load the image
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Error: Could not load image from {image_path}")
        return None
    
    # Generate a random filename
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    output_filename = f"{random_name}.jpg"
    
    # Save the image with the random filename
    success = cv2.imwrite(output_filename, image)
    
    if success:
        print(f"Image loaded from {image_path} and saved as: {output_filename}")
        return output_filename
    else:
        print("Error saving image")
        return None

# Example usage
if __name__ == "__main__":
    # Create a simple sample image since we don't know what images are available
    sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 50]  # Blue, Green, Red values
    
    # Add some shapes to make it more interesting
    cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), -1)  # Green rectangle
    cv2.circle(sample_image, (150, 150), 50, (0, 0, 255), -1)  # Red circle
    
    # Save the sample image temporarily
    temp_filename = "temp_sample.jpg"
    cv2.imwrite(temp_filename, sample_image)
    
    # Process the image - load and save with random name
    result = load_and_save_image_random_name(temp_filename)
    
    # Clean up the temporary file
    if os.path.exists(temp_filename):
        os.remove(temp_filename)
    
    # If we successfully created a random-named file, we can clean it up too
    if result and os.path.exists(result):
        print(f"Created random-named file: {result}")
        # Optionally keep it or remove it
        # os.remove(result)  # Uncomment this line if you want to clean up the random-named file as well