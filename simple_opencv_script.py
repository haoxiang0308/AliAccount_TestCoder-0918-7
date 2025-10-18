import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(extension=".py"):
    """Generate a random filename with the given extension."""
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}{extension}"

def create_test_image():
    """Create a simple test image."""
    # Create a small test image to avoid memory issues
    img = np.zeros((100, 100, 3), dtype=np.uint8)
    # Draw a simple shape
    cv2.rectangle(img, (20, 20), (80, 80), (0, 255, 0), -1)  # Green square
    return img

def main():
    print("Creating and saving test image...")
    
    # Create a test image
    image = create_test_image()
    
    # Save the original image as a regular image file first
    original_image_name = "temp_test_image.png"
    cv2.imwrite(original_image_name, image)
    print(f"Original image saved as: {original_image_name}")
    
    # Load the image using OpenCV
    loaded_image = cv2.imread(original_image_name)
    
    if loaded_image is not None:
        print(f"Image loaded successfully from: {original_image_name}")
        
        # Generate a random .py filename
        random_py_filename = generate_random_filename(".py")
        print(f"Creating OpenCV script with random name: {random_py_filename}")
        
        # Create a Python script that loads and saves an image
        script_content = f'''import cv2
import numpy as np

# This script demonstrates loading and saving an image using OpenCV
print("Loading image...")

# In a real scenario, you would load an actual image file
# For this example, we'll create a simple image
image = np.zeros((100, 100, 3), dtype=np.uint8)
cv2.rectangle(image, (20, 20), (80, 80), (255, 0, 0), -1)  # Blue square

# Save the image with a random name
import random
import string
letters = string.ascii_lowercase + string.digits
random_name = ''.join(random.choice(letters) for i in range(10))
output_filename = f"{{random_name}}.png"
cv2.imwrite(output_filename, image)
print(f"Image saved as: {{output_filename}}")
print("OpenCV operations completed successfully!")
'''
        
        # Write the Python script
        with open(random_py_filename, 'w') as f:
            f.write(script_content)
        
        print(f"Python script saved as: {random_py_filename}")
        
        # Verify the file was created
        if os.path.exists(random_py_filename):
            print(f"Verification: {random_py_filename} exists and contains OpenCV code")
            
            # Create another random .py file that demonstrates loading the original image
            second_random_py = generate_random_filename(".py")
            print(f"Creating second OpenCV script: {second_random_py}")
            
            second_script_content = f'''import cv2
import numpy as np
import os

# Load the original image
original_file = "{original_image_name}"
if os.path.exists(original_file):
    image = cv2.imread(original_file)
    if image is not None:
        print(f"Successfully loaded image from: {{original_file}}")
        print(f"Image shape: {{image.shape}}")
        
        # Save with random filename
        import random
        import string
        letters = string.ascii_lowercase + string.digits
        random_name = ''.join(random.choice(letters) for i in range(10))
        output_file = f"{{random_name}}.png"
        
        cv2.imwrite(output_file, image)
        print(f"Image saved as: {{output_file}}")
        print("OpenCV operations completed successfully!")
    else:
        print("Failed to load image")
else:
    print(f"Original file {{original_file}} does not exist")
'''
            
            with open(second_random_py, 'w') as f:
                f.write(second_script_content)
                
            print(f"Second Python script saved as: {second_random_py}")
            
            # Clean up the temporary image file
            if os.path.exists(original_image_name):
                os.remove(original_image_name)
                print(f"Cleaned up temporary file: {original_image_name}")
                
            print("All operations completed successfully!")
        else:
            print(f"Error: Could not create {random_py_filename}")
    else:
        print(f"Error: Could not load image from {original_image_name}")

if __name__ == "__main__":
    main()