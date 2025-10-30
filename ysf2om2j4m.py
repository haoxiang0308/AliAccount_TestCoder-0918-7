import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(ext='.py'):
    """Generate a random filename with the given extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{ext}"

def main():
    # Load an image (using a placeholder path - in a real scenario you'd have an actual image)
    # For this example, we'll create a simple synthetic image if no image exists
    img_path = "sample_image.jpg"
    
    # Check if sample image exists, if not create one
    if os.path.exists(img_path):
        image = cv2.imread(img_path)
        if image is None:
            print(f"Could not load image from {img_path}")
            # Create a sample image
            image = np.zeros((300, 300, 3), dtype=np.uint8)
            image[:] = [255, 100, 0]  # Blue color
            cv2.rectangle(image, (50, 50), (250, 250), (0, 255, 0), 2)  # Green rectangle
            cv2.putText(image, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    else:
        # Create a sample image
        image = np.zeros((300, 300, 3), dtype=np.uint8)
        image[:] = [255, 100, 0]  # Blue color
        cv2.rectangle(image, (50, 50), (250, 250), (0, 255, 0), 2)  # Green rectangle
        cv2.putText(image, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
        print(f"Sample image created as image does not exist at {img_path}")

    # Since we're in a headless environment, skip displaying the image
    print("Image loaded successfully (skipping display in headless environment)")
    # Optionally, we can save the image to verify it was loaded
    cv2.imwrite('loaded_image_output.jpg', image)
    print("Image saved as 'loaded_image_output.jpg' for verification")

    # Generate a random filename
    random_filename = generate_random_filename('.py')
    
    # Read the current script's content and save it to the new file
    with open(__file__, 'r') as f:
        script_content = f.read()
    
    # Write the content to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved to {random_filename}")

if __name__ == "__main__":
    main()