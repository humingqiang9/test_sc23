from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.chrome.service import Service
from webdriver_manager.chrome import ChromeDriverManager
import time

# Initialize the Chrome driver with automatic driver management
service = Service(ChromeDriverManager().install())
driver = webdriver.Chrome(service=service)
try:
    # Open Google
    driver.get("https://www.google.com")
    
    # Wait for page to load
    time.sleep(3)
    
    # Verify we're on the Google page by checking the title
    assert "Google" in driver.title
    
    print("Successfully opened Google!")
    
finally:
    # Close the browser
    driver.quit()
