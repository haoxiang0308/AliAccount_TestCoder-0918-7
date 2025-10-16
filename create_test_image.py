import cv2
import numpy as np

# Create a simple test image
img = np.zeros((300, 300, 3), dtype=np.uint8)
img[:] = [255, 0, 0]  # Blue background

# Add some shapes to make it more interesting
cv2.rectangle(img, (50, 50), (250, 250), (0, 255, 0), 3)  # Green rectangle
cv2.circle(img, (150, 150), 50, (0, 0, 255), -1)  # Red circle

# Save the image
cv2.imwrite('test_image.jpg', img)
print("Test image created successfully!")