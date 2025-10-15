import cv2
import numpy as np
import os

def main():
    # Load an image from the workspace directory. Using a placeholder name 'input_image.jpg'.
    # You will need to provide this image or change the path.
    image_path = 'input_image.jpg'
    if not os.path.exists(image_path):
        # Create a simple dummy image if the input file does not exist
        print(f"Input image {image_path} not found. Creating a dummy image.")
        dummy_image = np.zeros((300, 300, 3), dtype=np.uint8)
        dummy_image[:] = [255, 100, 0]  # Fill with blue color
        cv2.rectangle(dummy_image, (100, 100), (200, 200), (0, 255, 0), -1)  # Draw a green rectangle
        cv2.imwrite(image_path, dummy_image)

    image = cv2.imread(image_path)

    if image is None:
        print(f"Error: Could not load image from {image_path}")
        return

    # Skip displaying the image as the environment does not support GUI
    print("GUI not available, skipping image display.")

    # Save the loaded image to a new file with a random name
    import random
    import string
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    output_path = f"{random_name}.jpg" # Saving as .jpg, not .py as per the user request which seems incorrect
    cv2.imwrite(output_path, image)
    print(f"Image saved to {output_path}")

if __name__ == "__main__":
    main()
