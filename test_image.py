import cv2
import numpy as np
import random
import string

# Create a simple test image with shapes
def create_test_image():
    # Create a white background image
    img = 255 * np.ones((400, 600, 3), dtype=np.uint8)
    
    # Draw some shapes to make the image interesting
    # Draw a rectangle
    cv2.rectangle(img, (50, 50), (200, 150), (0, 255, 0), -1)  # Green filled rectangle
    
    # Draw a circle
    cv2.circle(img, (300, 100), 50, (255, 0, 0), -1)  # Blue circle
    
    # Draw a line
    cv2.line(img, (100, 200), (500, 300), (0, 0, 255), 5)  # Red line
    
    # Add some text
    cv2.putText(img, 'Test Image', (200, 350), cv2.FONT_HERSHEY_SIMPLEX, 2, (0, 0, 0), 3)
    
    return img

# Function to generate a random filename
def generate_random_filename():
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.png"

# Main execution
if __name__ == "__main__":
    # Create a test image
    image = create_test_image()
    
    # Generate a random filename for the original image
    original_filename = generate_random_filename()
    print(f"Saving original image as: {original_filename}")
    
    # Save the original image
    cv2.imwrite(original_filename, image)
    
    # Load the image using OpenCV
    loaded_image = cv2.imread(original_filename)
    
    # Check if image was loaded successfully
    if loaded_image is not None:
        # Display the image
        cv2.imshow('Loaded Image', loaded_image)
        
        # Wait for a key press and then close the window
        print("Press any key on the image window to continue...")
        cv2.waitKey(0)
        cv2.destroyAllWindows()
        
        # Generate another random filename to save the loaded image
        saved_filename = generate_random_filename()
        print(f"Saving loaded image as: {saved_filename}")
        
        # Save the loaded image with a different random name
        cv2.imwrite(saved_filename, loaded_image)
        
        print("Image processing completed successfully!")
    else:
        print(f"Error: Could not load image {original_filename}")