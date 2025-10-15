import cv2
import numpy as np
import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def main():
    # Load an image (we'll create a sample image since we don't know if any exists)
    # Create a sample image with OpenCV
    sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 0]  # Blue background
    
    # Draw some shapes to make it more interesting
    cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 2)
    cv2.putText(sample_image, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    # Try to display the image, but handle headless environments
    # Check if we're in a headless environment by checking for display
    import os
    display = os.environ.get('DISPLAY')
    
    if display:
        # We have a display available
        cv2.imshow('Sample Image', sample_image)
        cv2.waitKey(0)  # Wait for a key press
        cv2.destroyAllWindows()  # Close the window
    else:
        # In headless environments, save the image to a file instead of displaying
        cv2.imwrite('sample_image.png', sample_image)
        print("Running in headless environment. Image saved as 'sample_image.png'.")
    
    # Save the script to a randomly named .py file
    random_filename = generate_random_filename()
    
    # Read the current script
    with open(__file__, 'r') as f:
        script_content = f.read()
    
    # Write the script to the new random filename
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved to: {random_filename}")

if __name__ == "__main__":
    main()