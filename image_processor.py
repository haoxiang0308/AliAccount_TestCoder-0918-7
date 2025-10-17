import cv2
import numpy as np
import os
import random
import string

def generate_random_filename():
    """Generate a random Python filename"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def process_image():
    # Create a sample image (since we don't have a specific image to load)
    # In a real scenario, you would load an image with cv2.imread()
    sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 50]  # Fill with orange color
    
    # Draw some shapes to make it more interesting
    cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 2)
    cv2.putText(sample_image, 'OpenCV', (100, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    # Display the image
    cv2.imshow('Sample Image', sample_image)
    cv2.waitKey(0)  # Wait for a key press
    cv2.destroyAllWindows()  # Close the window
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Save the script to the randomly named file
    script_content = '''import cv2
import numpy as np

# Load and display an image
# Create a sample image
sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
sample_image[:] = [255, 100, 50]  # Fill with orange color

# Draw some shapes to make it more interesting
cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 2)
cv2.putText(sample_image, 'OpenCV', (100, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)

# Display the image
cv2.imshow('Sample Image', sample_image)
cv2.waitKey(0)  # Wait for a key press
cv2.destroyAllWindows()  # Close the window

print("Image displayed and window closed.")
'''
    
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved to {random_filename}")
    print("Image processing completed!")

if __name__ == "__main__":
    process_image()