import cv2
import numpy as np

# Create a sample image with shapes and colors
width, height = 400, 300
sample_image = np.zeros((height, width, 3), dtype=np.uint8)

# Add some colored shapes to make the image visually interesting
cv2.rectangle(sample_image, (50, 50), (150, 150), (255, 0, 0), -1)  # Blue rectangle
cv2.circle(sample_image, (200, 100), 40, (0, 255, 0), -1)  # Green circle
cv2.line(sample_image, (0, 0), (width, height), (0, 0, 255), 5)  # Red diagonal line
cv2.putText(sample_image, 'Sample Image', (10, 30), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)

# Save the sample image
cv2.imwrite('sample_image.jpg', sample_image)
print("Sample image created: sample_image.jpg")