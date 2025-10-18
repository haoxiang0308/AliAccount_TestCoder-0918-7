import cv2
import numpy as np
import os

# Load the original image
original_file = "temp_test_image.png"
if os.path.exists(original_file):
    image = cv2.imread(original_file)
    if image is not None:
        print(f"Successfully loaded image from: {original_file}")
        print(f"Image shape: {image.shape}")
        
        # Save with random filename
        import random
        import string
        letters = string.ascii_lowercase + string.digits
        random_name = ''.join(random.choice(letters) for i in range(10))
        output_file = f"{random_name}.png"
        
        cv2.imwrite(output_file, image)
        print(f"Image saved as: {output_file}")
        print("OpenCV operations completed successfully!")
    else:
        print("Failed to load image")
else:
    print(f"Original file {original_file} does not exist")
