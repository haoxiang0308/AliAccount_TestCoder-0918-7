import requests
import random
import string
import os

def call_rest_api():
    """
    Function to call a REST API and display the response
    """
    # Using JSONPlaceholder API for demonstration
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        # Make GET request to the API
        response = requests.get(api_url)
        
        # Check if request was successful
        if response.status_code == 200:
            print("API call successful!")
            print("Response data:")
            print(response.json())
            return response.json()
        else:
            print(f"API call failed with status code: {response.status_code}")
            return None
            
    except requests.exceptions.RequestException as e:
        print(f"An error occurred while making the API call: {e}")
        return None

def save_script_to_random_file():
    """
    Function to save this script to a randomly named .py file
    """
    # Generate a random filename
    random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
    
    # Read the current script content
    with open(__file__, 'r') as original_file:
        script_content = original_file.read()
    
    # Write to the randomly named file
    with open(random_filename, 'w') as new_file:
        new_file.write(script_content)
    
    print(f"Script saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    print("Calling REST API...")
    api_data = call_rest_api()
    
    print("\nSaving script to random .py file...")
    random_file = save_script_to_random_file()
    
    print(f"Process completed. API data retrieved and script saved as {random_file}")