import unittest
from selenium import webdriver
from selenium.webdriver.firefox.service import Service
from selenium.webdriver.common.by import By
from selenium.webdriver.firefox.options import Options
from webdriver_manager.firefox import GeckoDriverManager
import random
import string

class GoogleTest(unittest.TestCase):
    
    def setUp(self):
        # Set up Firefox options
        firefox_options = Options()
        firefox_options.add_argument("--headless")  # Run in headless mode
        firefox_options.add_argument("--no-sandbox")
        firefox_options.add_argument("--disable-dev-shm-usage")
        firefox_options.add_argument("--disable-gpu")
        firefox_options.add_argument("--remote-debugging-port=9222")
        
        # Set up the GeckoDriver service using webdriver-manager
        service = Service(GeckoDriverManager().install())
        
        # Initialize the Firefox driver
        self.driver = webdriver.Firefox(service=service, options=firefox_options)
        self.driver.implicitly_wait(10)
    
    def test_open_google(self):
        # Open Google
        self.driver.get("https://www.google.com")
        
        # Verify that the page title contains 'Google'
        self.assertIn("Google", self.driver.title)
        
        # Print current URL to confirm
        print(f"Successfully opened: {self.driver.current_url}")
    
    def tearDown(self):
        # Close the browser
        self.driver.quit()

def generate_random_filename():
    """Generate a random Python filename"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def save_test_to_random_file():
    """Save this test to a randomly named Python file"""
    # Get the current script content
    with open(__file__, 'r') as f:
        content = f.read()
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Write the content to the new file
    with open(random_filename, 'w') as f:
        f.write(content)
    
    print(f"Test saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    # Save the test to a randomly named file first
    random_file = save_test_to_random_file()
    
    # Run the test
    unittest.main(argv=[''], exit=False, verbosity=2)