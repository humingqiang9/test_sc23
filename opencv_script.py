import cv2
import numpy as np
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    letters = string.ascii_lowercase
    return ''.join(random.choice(letters) for i in range(10)) + '.py'

def main():
    # Load an image (using a placeholder path - you can change this to any image path)
    # If no image exists at the path, we'll create a simple colored image instead
    image_path = 'sample_image.jpg'  # You can replace this with your actual image path
    
    try:
        img = cv2.imread(image_path)
        if img is None:
            # Create a sample image if the file doesn't exist
            print(f"Image file {image_path} not found. Creating a sample image...")
            img = np.zeros((300, 300, 3), dtype=np.uint8)
            img[:] = [255, 100, 0]  # Blue background
            # Add some shapes to make it more interesting
            cv2.rectangle(img, (50, 50), (250, 250), (0, 255, 0), 3)
            cv2.putText(img, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    except Exception as e:
        print(f"Error loading image: {e}")
        # Create a sample image if there's an error
        img = np.zeros((300, 300, 3), dtype=np.uint8)
        img[:] = [255, 100, 0]  # Blue background
        cv2.rectangle(img, (50, 50), (250, 250), (0, 255, 0), 3)
        cv2.putText(img, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)

    # Display the image
    cv2.imshow('Image', img)
    
    print("Press any key to close the image window and continue...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Save this script to the randomly named file
    with open(random_filename, 'w') as f:
        f.write('''import cv2
import numpy as np
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    letters = string.ascii_lowercase
    return ''.join(random.choice(letters) for i in range(10)) + '.py'

def main():
    # Load an image (using a placeholder path - you can change this to any image path)
    # If no image exists at the path, we'll create a simple colored image instead
    image_path = 'sample_image.jpg'  # You can replace this with your actual image path
    
    try:
        img = cv2.imread(image_path)
        if img is None:
            # Create a sample image if the file doesn't exist
            print(f"Image file {image_path} not found. Creating a sample image...")
            img = np.zeros((300, 300, 3), dtype=np.uint8)
            img[:] = [255, 100, 0]  # Blue background
            # Add some shapes to make it more interesting
            cv2.rectangle(img, (50, 50), (250, 250), (0, 255, 0), 3)
            cv2.putText(img, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    except Exception as e:
        print(f"Error loading image: {e}")
        # Create a sample image if there's an error
        img = np.zeros((300, 300, 3), dtype=np.uint8)
        img[:] = [255, 100, 0]  # Blue background
        cv2.rectangle(img, (50, 50), (250, 250), (0, 255, 0), 3)
        cv2.putText(img, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)

    # Display the image
    cv2.imshow('Image', img)
    
    print("Press any key to close the image window and continue...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Save this script to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(__doc__)
    
    print(f"Script saved to: {random_filename}")

if __name__ == "__main__":
    main()
''')
    
    print(f"Script saved to: {random_filename}")

if __name__ == "__main__":
    main()