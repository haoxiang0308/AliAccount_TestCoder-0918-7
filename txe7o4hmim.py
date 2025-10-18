import cv2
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
