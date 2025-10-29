import cv2
import numpy as np
import os
import sys
import random
import string

def generate_random_filename(extension='.py'):
    """Generate a random filename with the specified extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

def main():
    # Load an image (using a placeholder - in real usage, provide an actual image path)
    # For demonstration purposes, we'll create a simple image if no image is provided
    if len(sys.argv) > 1:
        image_path = sys.argv[1]
        image = cv2.imread(image_path)
        if image is None:
            print(f"Could not load image from {image_path}. Creating a sample image instead.")
            # Create a sample image
            image = np.zeros((300, 300, 3), dtype=np.uint8)
            image[:] = [255, 100, 0]  # Blue color background
            cv2.rectangle(image, (50, 50), (250, 250), (0, 255, 0), 2)  # Green rectangle
            cv2.putText(image, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 0.7, (255, 255, 255), 2)
        else:
            print(f"Loaded image from {image_path}")
    else:
        # Create a sample image if no path provided
        image = np.zeros((300, 300, 3), dtype=np.uint8)
        image[:] = [255, 100, 0]  # Blue color background
        cv2.rectangle(image, (50, 50), (250, 250), (0, 255, 0), 2)  # Green rectangle
        cv2.putText(image, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 0.7, (255, 255, 255), 2)
        print("Created a sample image")

    # Display the image (only if display is available)
    try:
        cv2.imshow('Image', image)
        print("Displaying image. Press any key to continue...")
        cv2.waitKey(0)
        cv2.destroyAllWindows()
    except cv2.error as e:
        print(f"Could not display image (running in headless environment): {e}")

    # Generate a random filename and save the image
    random_filename = generate_random_filename('.jpg')
    print(f"Saving image as {random_filename}")
    cv2.imwrite(random_filename, image)
    print(f"Saved image to {random_filename}")
    
    # Now save this script itself to a randomly named .py file
    script_content = '''import cv2
import numpy as np
import os
import sys
import random
import string

def generate_random_filename(extension='.py'):
    """Generate a random filename with the specified extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

def main():
    # Load an image (using a placeholder - in real usage, provide an actual image path)
    # For demonstration purposes, we'll create a simple image if no image is provided
    if len(sys.argv) > 1:
        image_path = sys.argv[1]
        image = cv2.imread(image_path)
        if image is None:
            print(f"Could not load image from {image_path}. Creating a sample image instead.")
            # Create a sample image
            image = np.zeros((300, 300, 3), dtype=np.uint8)
            image[:] = [255, 100, 0]  # Blue color background
            cv2.rectangle(image, (50, 50), (250, 250), (0, 255, 0), 2)  # Green rectangle
            cv2.putText(image, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 0.7, (255, 255, 255), 2)
        else:
            print(f"Loaded image from {image_path}")
    else:
        # Create a sample image if no path provided
        image = np.zeros((300, 300, 3), dtype=np.uint8)
        image[:] = [255, 100, 0]  # Blue color background
        cv2.rectangle(image, (50, 50), (250, 250), (0, 255, 0), 2)  # Green rectangle
        cv2.putText(image, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 0.7, (255, 255, 255), 2)
        print("Created a sample image")

    # Display the image (only if display is available)
    try:
        cv2.imshow('Image', image)
        print("Displaying image. Press any key to continue...")
        cv2.waitKey(0)
        cv2.destroyAllWindows()
    except cv2.error as e:
        print(f"Could not display image (running in headless environment): {e}")

    # Generate a random filename and save the image
    random_filename = generate_random_filename('.jpg')
    print(f"Saving image as {random_filename}")
    cv2.imwrite(random_filename, image)
    print(f"Saved image to {random_filename}")
    
    # Now save this script itself to a randomly named .py file
    random_script_filename = generate_random_filename('.py')
    with open(random_script_filename, 'w') as f:
        f.write(script_content)
    print(f"Saved this script to {random_script_filename}")

if __name__ == "__main__":
    main()
'''
    
    random_script_filename = generate_random_filename('.py')
    with open(random_script_filename, 'w') as f:
        f.write(script_content)
    print(f"Saved this script to {random_script_filename}")

if __name__ == "__main__":
    main()