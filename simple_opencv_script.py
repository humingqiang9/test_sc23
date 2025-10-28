import cv2
import numpy as np
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    letters = string.ascii_lowercase
    return ''.join(random.choice(letters) for i in range(10)) + '.py'

def main():
    # Create a sample image
    img = np.zeros((300, 300, 3), dtype=np.uint8)
    img[:] = [255, 100, 0]  # Blue background
    cv2.rectangle(img, (50, 50), (250, 250), (0, 255, 0), 3)
    cv2.putText(img, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    # Instead of displaying the image (to avoid GUI issues), we'll just save it
    cv2.imwrite('sample_output.jpg', img)
    print("Image created and saved as 'sample_output.jpg'")
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Save this script to the randomly named file
    script_content = '''import cv2
import numpy as np
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    letters = string.ascii_lowercase
    return ''.join(random.choice(letters) for i in range(10)) + '.py'

def main():
    # Create a sample image
    img = np.zeros((300, 300, 3), dtype=np.uint8)
    img[:] = [255, 100, 0]  # Blue background
    cv2.rectangle(img, (50, 50), (250, 250), (0, 255, 0), 3)
    cv2.putText(img, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    # Instead of displaying the image (to avoid GUI issues), we'll just save it
    cv2.imwrite('sample_output.jpg', img)
    print("Image created and saved as 'sample_output.jpg'")
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Save this script to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(__doc__)
    
    print(f"Script saved to: {random_filename}")

if __name__ == "__main__":
    main()
'''
    
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved to: {random_filename}")

if __name__ == "__main__":
    main()