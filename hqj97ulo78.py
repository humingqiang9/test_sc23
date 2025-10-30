import cv2
import numpy as np

# This OpenCV script was saved to a randomly named file: hqj97ulo78.py

def load_and_display_image(image_path):
    """Load and display an image using OpenCV."""
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Could not load image: {image_path}")
        return
    
    print(f"Image loaded successfully: {image_path}")
    print(f"Shape: {img.shape}")
    print(f"Data type: {img.dtype}")
    
    # In headless environment, just show properties instead of displaying
    print("Image properties displayed (display skipped in headless environment)")

# Example usage
if __name__ == "__main__":
    print("OpenCV script in randomly named file: hqj97ulo78.py")
    print("To use this script, call: load_and_display_image(\"path_to_image\")")
