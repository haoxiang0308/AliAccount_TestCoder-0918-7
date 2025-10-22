import unittest
from selenium import webdriver
from selenium.webdriver.chrome.service import Service
from selenium.webdriver.common.by import By
from selenium.webdriver.chrome.options import Options
from webdriver_manager.chrome import ChromeDriverManager
import random
import string

class GoogleTest(unittest.TestCase):
    
    def setUp(self):
        # Set up Chrome options
        chrome_options = Options()
        chrome_options.add_argument("--headless")  # Run in headless mode
        chrome_options.add_argument("--no-sandbox")
        chrome_options.add_argument("--disable-dev-shm-usage")
        
        # Set up the ChromeDriver service using webdriver-manager
        service = Service(ChromeDriverManager().install())
        
        # Initialize the Chrome driver
        self.driver = webdriver.Chrome(service=service, options=chrome_options)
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