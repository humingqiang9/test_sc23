import cv2
import numpy as np
import os
import random
import string

def generate_random_filename(ext='.py'):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{ext}"

# Create a sample image to work with
img = np.zeros((300, 300, 3), dtype=np.uint8)
img[:] = [255, 100, 0]  # Blue color background
cv2.rectangle(img, (50, 50), (250, 250), (0, 255, 0), 2)
cv2.circle(img, (150, 150), 50, (0, 0, 255), -1)

# Save the image temporarily to demonstrate loading
temp_image_path = "temp_display_image.jpg"
cv2.imwrite(temp_image_path, img)

# Load the image using OpenCV
loaded_img = cv2.imread(temp_image_path)

if loaded_img is not None:
    print("Image loaded successfully!")
    print(f"Image shape: {loaded_img.shape}")
    
    # In a headless environment, we'll skip the display but in a normal environment it would show the image
    try:
        cv2.imshow('Loaded Image', loaded_img)
        cv2.waitKey(0)
        cv2.destroyAllWindows()
        print("Image displayed successfully")
    except:
        print("Display not available in this environment (headless), but image was loaded")
    
    # Generate random filename and save a Python script with OpenCV functionality
    random_filename = generate_random_filename('.py')
    
    # Content for the randomly named Python file
    script_content = f'''import cv2
import numpy as np

# This OpenCV script was saved to a randomly named file: {random_filename}

def load_and_process_image(image_path):
    """Load and process an image using OpenCV."""
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Could not load image: {{image_path}}")
        return
    
    print(f"Image loaded successfully!")
    print(f"Shape: {{img.shape}}")
    print(f"Data type: {{img.dtype}}")
    
    # Process the image (example: convert to grayscale)
    gray = cv2.cvtColor(img, cv2.COLOR_BGR2GRAY)
    print("Image converted to grayscale")
    
    # In a headless environment, just print info instead of displaying
    print("Image processing completed (display skipped in headless environment)")

# Example usage
if __name__ == "__main__":
    print("OpenCV script running from randomly named file: {random_filename}")
    # To use, call: load_and_process_image("your_image.jpg")
'''
    
    # Save the script with the random filename
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"OpenCV Python script saved to randomly named file: {random_filename}")
    
    # Clean up the temporary image
    if os.path.exists(temp_image_path):
        os.remove(temp_image_path)
        print(f"Cleaned up temporary image: {temp_image_path}")
else:
    print("Failed to load the image")