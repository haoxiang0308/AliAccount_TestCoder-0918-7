import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(extension=".py"):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

def load_and_display_image(image_path):
    """Load an image, display it, and save this script with a random name."""
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    # Display the image
    cv2.imshow('Image', img)
    print("Press any key to close the image window...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    # Create the OpenCV script content
    script_content = '''import cv2
import numpy as np

def main():
    # Load an image (you can change the path to any image you want)
    img = cv2.imread('sample_image.jpg')  # Replace with your image path
    
    if img is None:
        print("Could not load image")
        return
    
    # Display the image
    cv2.imshow('Loaded Image', img)
    print("Press any key to close the image window...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()

if __name__ == "__main__":
    main()
'''
    
    # Generate a random filename
    random_filename = generate_random_filename(".py")
    
    # Write the script to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved as: {random_filename}")

if __name__ == "__main__":
    # For demonstration purposes, we'll create a simple image to work with
    # In a real scenario, you'd provide an actual image path
    sample_img = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_img[:] = [255, 100, 0]  # Blue color
    
    # Save the sample image
    cv2.imwrite('sample_image.jpg', sample_img)
    
    # Process the image
    load_and_display_image('sample_image.jpg')
    
    # Clean up the sample image after use
    if os.path.exists('sample_image.jpg'):
        os.remove('sample_image.jpg')