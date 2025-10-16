import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(extension='.py'):
    """Generate a random filename with the specified extension."""
    letters = string.ascii_lowercase + string.digits
    random_string = ''.join(random.choice(letters) for i in range(10))
    return random_string + extension

def load_and_display_image(image_path):
    """
    Load an image from the specified path, display it, and save a copy
    with a randomly generated filename.
    """
    # Load the image
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    # Display the image
    cv2.imshow('Loaded Image', image)
    
    # Wait for a key press
    print("Press any key to close the image window...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    # Generate a random filename for the Python script
    random_script_name = generate_random_filename()
    
    # Create the content for the new Python script
    script_content = f'''import cv2
import numpy as np

# This script was randomly generated
def process_image(image_path="{image_path}"):
    """Load and display an image."""
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Error: Could not load image from {{image_path}}")
        return
    
    cv2.imshow('Processed Image', image)
    print("Press any key to close the image window...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()

if __name__ == "__main__":
    # Using the same image path as the original
    process_image()
'''
    
    # Write the script content to the randomly named file
    with open(random_script_name, 'w') as file:
        file.write(script_content)
    
    print(f"Saved new Python script as: {random_script_name}")

# Example usage
if __name__ == "__main__":
    # Load and display the sample image we created
    image_path = "sample_image.jpg"
    load_and_display_image(image_path)