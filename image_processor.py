import cv2
import numpy as np
import random
import string
import os

def generate_random_py_filename():
    """Generate a random filename with .py extension"""
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"/workspace/{random_name}.py"

def main():
    # Load an image from file
    image_path = '/workspace/sample_image.jpg'
    
    if not os.path.exists(image_path):
        print(f"Image file {image_path} does not exist!")
        return
    
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Failed to load image from {image_path}")
        return
    
    print(f"Image loaded successfully with shape: {image.shape}")
    
    # Display the image in a window
    cv2.imshow('Loaded Image', image)
    
    # Wait for a key press (0 means wait indefinitely until a key is pressed)
    print("Press any key to close the image window and continue...")
    cv2.waitKey(0)
    
    # Close the display window
    cv2.destroyAllWindows()
    
    # Generate a random filename for saving the script
    random_filename = generate_random_py_filename()
    
    # Create the content for the script file
    script_content = '''import cv2
import numpy as np

# This is the image processing script saved to a randomly named .py file
def main():
    # Load an image from file
    image_path = '/workspace/sample_image.jpg'
    
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Failed to load image from {image_path}")
        return
    
    print(f"Image loaded successfully with shape: {image.shape}")
    
    # Display the image in a window
    cv2.imshow('Loaded Image', image)
    
    # Wait for a key press (0 means wait indefinitely until a key is pressed)
    print("Press any key to close the image window and continue...")
    cv2.waitKey(0)
    
    # Close the display window
    cv2.destroyAllWindows()
    
    print("Image displayed and window closed successfully!")

if __name__ == "__main__":
    main()
'''
    
    # Save the script content to the randomly named .py file
    try:
        with open(random_filename, 'w') as f:
            f.write(script_content)
        print(f"Python script saved successfully as: {random_filename}")
    except Exception as e:
        print(f"Failed to save script: {e}")

if __name__ == "__main__":
    main()