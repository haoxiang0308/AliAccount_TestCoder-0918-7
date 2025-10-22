import random
import string
import os

# The OpenCV script content
opencv_script_content = '''
import cv2
import numpy as np
import random
import string
import os

def load_display_save_image(image_path):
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
    result = load_display_save_image(temp_filename)
    
    # Clean up the temporary file
    if os.path.exists(temp_filename):
        os.remove(temp_filename)
    
    print(f"Created random-named file: {result}")
'''

# Generate a random filename for the Python script
random_script_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'

# Write the OpenCV script to the randomly named file
with open(random_script_name, 'w') as f:
    f.write(opencv_script_content)

print(f"OpenCV script saved to randomly named file: {random_script_name}")

# Optionally, run the newly created script
import subprocess
result = subprocess.run(['python', random_script_name], capture_output=True, text=True)
print("Output from the randomly named script:")
print(result.stdout)
if result.stderr:
    print("Errors:")
    print(result.stderr)