import cv2
import numpy as np

# Load and display an image
# Create a sample image
sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
sample_image[:] = [255, 100, 50]  # Fill with orange color

# Draw some shapes to make it more interesting
cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 2)
cv2.putText(sample_image, 'OpenCV', (100, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)

# In a headless environment, we just save the image instead of displaying it
cv2.imwrite('output_image.png', sample_image)
print("Image processed and saved as output_image.png")
