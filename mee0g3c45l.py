import cv2
import numpy as np

# This script demonstrates loading and saving an image using OpenCV
print("Loading image...")

# In a real scenario, you would load an actual image file
# For this example, we'll create a simple image
image = np.zeros((100, 100, 3), dtype=np.uint8)
cv2.rectangle(image, (20, 20), (80, 80), (255, 0, 0), -1)  # Blue square

# Save the image with a random name
import random
import string
letters = string.ascii_lowercase + string.digits
random_name = ''.join(random.choice(letters) for i in range(10))
output_filename = f"{random_name}.png"
cv2.imwrite(output_filename, image)
print(f"Image saved as: {output_filename}")
print("OpenCV operations completed successfully!")
