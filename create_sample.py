from PIL import Image
import numpy as np

# Create a simple colored image
width, height = 300, 200
image_array = np.zeros((height, width, 3), dtype=np.uint8)

# Create a simple pattern
for y in range(height):
    for x in range(width):
        image_array[y, x] = [(x % 256), (y % 256), ((x + y) % 256)]

# Create image from array
image = Image.fromarray(image_array)
image.save('/workspace/sample_image.jpg')
print("Sample image created successfully!")