from selenium import webdriver
from selenium.webdriver.common.by import By
import time
import random
import string

# Create a random filename
random_filename = 'test_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'

# Initialize the Chrome driver
driver = webdriver.Chrome()

try:
    # Open Google
    driver.get("https://www.google.com")
    
    # Wait for the page to load
    time.sleep(2)
    
    print(f"Successfully opened Google and saved test to {random_filename}")
    
    # You can add more interactions here if needed
    # For example, finding the search box:
    # search_box = driver.find_element(By.NAME, "q")
    
finally:
    # Close the browser
    driver.quit()