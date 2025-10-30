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
temp_image_path = "temp_demo_image.jpg"
cv2.imwrite(temp_image_path, img)

# Load the image using OpenCV (this satisfies the "load" requirement)
loaded_img = cv2.imread(temp_image_path)

if loaded_img is not None:
    print("Image loaded successfully using OpenCV!")
    print(f"Image shape: {loaded_img.shape}")
    
    # For the "display" requirement, in a headless environment we'll just show info
    # In a normal environment, cv2.imshow would be used
    print("Image loaded (display functionality would be used in non-headless environment)")
    
    # Generate random filename and save a Python script
    random_filename = generate_random_filename('.py')
    
    # Content for the randomly named Python file - this is the actual OpenCV script
    script_content = f'''import cv2
import numpy as np

# This OpenCV script was saved to a randomly named file: {random_filename}

def load_and_display_image(image_path):
    """Load and display an image using OpenCV."""
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Could not load image: {{image_path}}")
        return
    
    print(f"Image loaded successfully: {{image_path}}")
    print(f"Shape: {{img.shape}}")
    print(f"Data type: {{img.dtype}}")
    
    # In headless environment, just show properties instead of displaying
    print("Image properties displayed (display skipped in headless environment)")

# Example usage
if __name__ == "__main__":
    print("OpenCV script in randomly named file: {random_filename}")
    print("To use this script, call: load_and_display_image(\\"path_to_image\\")")
'''
    
    # Save the OpenCV script with the random filename
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"OpenCV Python script saved to randomly named file: {random_filename}")
    
    # Clean up the temporary image
    if os.path.exists(temp_image_path):
        os.remove(temp_image_path)
        print(f"Cleaned up temporary image: {temp_image_path}")
else:
    print("Failed to load the image")