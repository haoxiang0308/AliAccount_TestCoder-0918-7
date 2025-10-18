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

def create_and_save_random_opencv_script():
    """Create and save the main OpenCV script with random filename."""
    
    # Create a simple test image
    print("Creating a test image...")
    img = np.zeros((200, 200, 3), dtype=np.uint8)
    cv2.rectangle(img, (50, 50), (150, 150), (0, 255, 0), -1)  # Green square
    cv2.circle(img, (100, 100), 30, (255, 0, 0), -1)  # Red circle
    
    # Save the test image
    test_image_name = "test_image.png"
    cv2.imwrite(test_image_name, img)
    print(f"Test image saved as: {test_image_name}")
    
    # Load the image using OpenCV (as required by the task)
    loaded_image = cv2.imread(test_image_name)
    
    if loaded_image is not None:
        print(f"Image loaded successfully from: {test_image_name}")
        
        # Generate a random filename for the Python script
        random_script_name = generate_random_filename(".py")
        
        # Create the content for the Python script that uses OpenCV
        script_content = '''import cv2
import numpy as np
import random
import string

def generate_random_filename(extension=".png"):
    """Generate a random filename with the given extension."""
    letters = string.ascii_lowercase + string.digits
    random_name = "".join(random.choice(letters) for i in range(10))
    return f"{random_name}{extension}"

print("OpenCV script is running...")

# Create a simple test image
image = np.zeros((200, 200, 3), dtype=np.uint8)
cv2.rectangle(image, (50, 50), (150, 150), (0, 255, 0), -1)  # Green square
cv2.circle(image, (100, 100), 30, (255, 0, 0), -1)  # Red circle

# Save the image with a random filename
random_image_name = generate_random_filename()
cv2.imwrite(random_image_name, image)
print(f"Image created and saved as: {random_image_name}")

# Load the image using OpenCV
loaded_img = cv2.imread(random_image_name)
if loaded_img is not None:
    print(f"Image loaded successfully from: {random_image_name}")
    print(f"Image shape: {loaded_img.shape}")
    
    # Save the loaded image with another random filename
    final_random_name = generate_random_filename()
    cv2.imwrite(final_random_name, loaded_img)
    print(f"Loaded image saved as: {final_random_name}")
    
    print("OpenCV operations completed successfully!")
else:
    print(f"Failed to load image from: {random_image_name}")
'''
        
        # Write the Python script to a file with random name
        with open(random_script_name, 'w') as f:
            f.write(script_content)
        
        print(f"OpenCV Python script saved with random name: {random_script_name}")
        
        # Verify the file exists
        if os.path.exists(random_script_name):
            print(f"Verification: {random_script_name} was successfully created")
            
            # Run the generated script to demonstrate it works
            print(f"Running the generated script: {random_script_name}")
            exec(open(random_script_name).read())
            
            # Clean up the temporary test image
            if os.path.exists(test_image_name):
                os.remove(test_image_name)
                print(f"Cleaned up: {test_image_name}")
            
            print("Task completed successfully!")
        else:
            print(f"Error: Failed to create {random_script_name}")
    else:
        print(f"Error: Failed to load image from {test_image_name}")

if __name__ == "__main__":
    create_and_save_random_opencv_script()