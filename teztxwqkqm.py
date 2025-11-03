#!/usr/bin/env python3
"""
Selenium test to open Google and perform basic verification
"""

from selenium import webdriver
from selenium.webdriver.chrome.options import Options
from selenium.webdriver.common.by import By
import time
import random
import string

def create_random_filename():
    """Create a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def main():
    # Set up Chrome options
    chrome_options = Options()
    chrome_options.add_argument("--headless")  # Run in headless mode (no GUI)
    chrome_options.add_argument("--no-sandbox")
    chrome_options.add_argument("--disable-dev-shm-usage")
    
    # Initialize the driver
    driver = webdriver.Chrome(options=chrome_options)
    
    try:
        # Open Google
        driver.get("https://www.google.com")
        
        # Verify we're on the Google page
        assert "Google" in driver.title
        
        print("Successfully opened Google and verified the page title")
        
        # Wait a bit to see the page
        time.sleep(2)
        
        # Find the search box to verify page elements are accessible
        search_box = driver.find_element(By.NAME, "q")
        print(f"Found Google search box with name: {search_box.get_attribute('name')}")
        
    except Exception as e:
        print(f"An error occurred: {e}")
        
    finally:
        # Close the browser
        driver.quit()
        print("Browser closed")

if __name__ == "__main__":
    main()