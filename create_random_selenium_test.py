from selenium import webdriver
from selenium.webdriver.common.by import By
from webdriver_manager.chrome import ChromeDriverManager
from selenium.webdriver.chrome.service import Service
import time
import random
import string
import os

# Create a random filename
random_filename = 'selenium_test_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'

# Define the Selenium test code
selenium_test_code = f'''from selenium import webdriver
from selenium.webdriver.common.by import By
from webdriver_manager.chrome import ChromeDriverManager
from selenium.webdriver.chrome.service import Service
import time

# Setup Chrome driver with webdriver-manager
service = Service(ChromeDriverManager().install())
driver = webdriver.Chrome(service=service)

try:
    # Open Google
    driver.get("https://www.google.com")
    
    # Wait for the page to load
    time.sleep(2)
    
    print("Successfully opened Google")
    
    # You can add more interactions here if needed
    # For example, finding the search box:
    # search_box = driver.find_element(By.NAME, "q")
    
finally:
    # Close the browser
    driver.quit()
'''

# Write the test code to the randomly named file
with open(random_filename, 'w') as f:
    f.write(selenium_test_code)

print(f"Selenium test saved to {random_filename}")