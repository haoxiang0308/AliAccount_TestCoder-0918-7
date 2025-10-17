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
    
    # Instead of displaying in a window (which requires GUI), we'll just process the image
    print("Processing image (simulating display)...")
    
    # Generate a random filename for saving the script
    random_filename = generate_random_py_filename()
    
    # Create the content for the script file
    script_content = f'''import cv2
import numpy as np

# This is the image processing script saved to a randomly named .py file
def process_image():
    # Load an image from file
    image_path = '{image_path}'
    
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Failed to load image from {{image_path}}")
        return
    
    print(f"Image loaded successfully with shape: {{image.shape}}")
    
    # In a headless environment, we can't display the image in a window
    # So we'll just simulate the display process
    print("Image processed successfully in headless mode!")
    
    # Save the processed image to a new file
    output_path = "/workspace/processed_image.jpg"
    success = cv2.imwrite(output_path, image)
    
    if success:
        print(f"Processed image saved as: {{output_path}}")
    else:
        print(f"Failed to save processed image")

if __name__ == "__main__":
    process_image()
'''
    
    # Save the script content to the randomly named .py file
    try:
        with open(random_filename, 'w') as f:
            f.write(script_content)
        print(f"Python script saved successfully as: {random_filename}")
        
        # Verify the file was created
        if os.path.exists(random_filename):
            print(f"Verification: File {random_filename} exists and contains {os.path.getsize(random_filename)} bytes")
        else:
            print("Error: File was not created successfully")
    except Exception as e:
        print(f"Failed to save script: {e}")

if __name__ == "__main__":
    main()