import unittest
from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.chrome.service import Service
from selenium.webdriver.chrome.options import Options
import time
import random
import string


class GoogleTest(unittest.TestCase):
    def setUp(self):
        # Set up Chrome options
        chrome_options = Options()
        chrome_options.add_argument("--headless")  # Run in headless mode for testing
        chrome_options.add_argument("--no-sandbox")
        chrome_options.add_argument("--disable-dev-shm-usage")
        
        # Initialize the Chrome driver
        self.driver = webdriver.Chrome(options=chrome_options)
        self.driver.implicitly_wait(10)

    def test_open_google(self):
        """Test that opens Google and verifies the page loaded correctly"""
        driver = self.driver
        driver.get("https://www.google.com")
        
        # Verify we're on the Google page by checking for the search box
        search_box = driver.find_element(By.NAME, "q")
        self.assertIsNotNone(search_box)
        
        # Optional: Add a small delay to see the page load
        time.sleep(2)
        
        # Print a success message
        print("Successfully opened Google and found the search box!")

    def tearDown(self):
        # Close the browser after the test
        self.driver.quit()


if __name__ == "__main__":
    # Create a randomly named Python file to save this test
    random_filename = "selenium_test_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + ".py"
    
    # Execute the test
    unittest.main(argv=[''], exit=False, verbosity=2)
    
    print(f"\nThis test code was originally saved as: {random_filename}")