import cv2
import numpy as np
import random
import string
import os

# Create a simple test image with shapes
def create_test_image():
    # Create a white background image
    img = 255 * np.ones((400, 600, 3), dtype=np.uint8)
    
    # Draw some shapes to make the image interesting
    # Draw a rectangle
    cv2.rectangle(img, (50, 50), (200, 150), (0, 255, 0), -1)  # Green filled rectangle
    
    # Draw a circle
    cv2.circle(img, (300, 100), 50, (255, 0, 0), -1)  # Blue circle
    
    # Draw a line
    cv2.line(img, (100, 200), (500, 300), (0, 0, 255), 5)  # Red line
    
    # Add some text
    cv2.putText(img, 'Test Image', (200, 350), cv2.FONT_HERSHEY_SIMPLEX, 2, (0, 0, 0), 3)
    
    return img

# Function to generate a random filename with .py extension
def generate_random_py_filename():
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"

# Main execution
if __name__ == "__main__":
    # Create a test image
    image = create_test_image()
    
    # Generate a random filename with .py extension
    py_filename = generate_random_py_filename()
    print(f"Creating OpenCV script as: {py_filename}")
    
    # Instead of saving the image directly as .py, we'll create a Python script that contains the image data
    # This script will be able to recreate and save the image when executed
    script_content = f'''import cv2
import numpy as np

# Image data as numpy array (this is a simplified representation)
# In a real scenario, you'd save the actual image data
image = {repr(image.tolist())}
image = np.array(image, dtype=np.uint8)

# Save the image from the script
cv2.imwrite("recreated_image.png", image)
print("Image recreated and saved as recreated_image.png")
'''
    
    # Write the Python script with the image data
    with open(py_filename, 'w') as f:
        f.write(script_content)
    
    # Check if the .py file was created successfully
    if os.path.exists(py_filename):
        print(f"Python script saved successfully: {py_filename}")
        
        # Now, let's also create a simple image file that we can load and then save as a random .py file
        # First, save the original image as a regular image file
        temp_image_name = "temp_image.png"
        cv2.imwrite(temp_image_name, image)
        
        # Load the image using OpenCV
        loaded_image = cv2.imread(temp_image_name)
        
        if loaded_image is not None:
            print(f"Image loaded successfully from: {temp_image_name}")
            
            # Generate another random .py filename to save the loaded image data
            final_py_filename = generate_random_py_filename()
            print(f"Saving image data as Python script: {final_py_filename}")
            
            # Create a Python script that contains the loaded image data
            final_script_content = f'''import cv2
import numpy as np

# Loaded image data
image = {repr(loaded_image.tolist())}
image = np.array(image, dtype=np.uint8)

# Save the loaded image from this script
cv2.imwrite("loaded_image_output.png", image)
print("Loaded image saved from script as loaded_image_output.png")
'''
            
            # Write the final Python script
            with open(final_py_filename, 'w') as f:
                f.write(final_script_content)
            
            if os.path.exists(final_py_filename):
                print(f"Final Python script with loaded image data saved: {final_py_filename}")
                print("OpenCV script creation completed successfully!")
            else:
                print(f"Error: Could not create final Python script: {final_py_filename}")
                
            # Clean up temporary image file
            if os.path.exists(temp_image_name):
                os.remove(temp_image_name)
                print(f"Cleaned up temporary file: {temp_image_name}")
        else:
            print(f"Error: Could not load image from: {temp_image_name}")
    else:
        print(f"Error: Could not create Python script: {py_filename}")