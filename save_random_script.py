#!/usr/bin/env python3
"""
Script to save the REST API script to a randomly named .py file.
"""

import random
import string
import os

def generate_random_filename():
    """
    Generates a random filename with .py extension.
    """
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def get_api_script_content():
    """
    Returns the content of the REST API script.
    """
    return '''#!/usr/bin/env python3
"""
Python script to call a REST API using the Requests library.
This script demonstrates making a GET request to a public API and handling the response.
"""

import requests
import json
import random
import string

def make_api_call():
    """
    Makes a GET request to a public REST API and prints the response.
    """
    try:
        # Using JSONPlaceholder API which is a free testing API
        url = "https://jsonplaceholder.typicode.com/posts/1"
        
        print(f"Making GET request to: {url}")
        
        # Make the API call
        response = requests.get(url)
        
        # Check if the request was successful
        if response.status_code == 200:
            print(f"Success! Status code: {response.status_code}")
            
            # Parse the JSON response
            data = response.json()
            
            print("API Response:")
            print(json.dumps(data, indent=2))
            
            # Save the response to a file
            filename = "api_response.json"
            with open(filename, 'w') as f:
                json.dump(data, f, indent=2)
            
            print(f"Response saved to {filename}")
            
        else:
            print(f"Error: Received status code {response.status_code}")
            
    except requests.exceptions.RequestException as e:
        print(f"An error occurred during the API request: {e}")
    except json.JSONDecodeError:
        print("Error: Could not parse JSON response")
    except Exception as e:
        print(f"An unexpected error occurred: {e}")

def generate_random_filename():
    """
    Generates a random filename with .py extension.
    """
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

if __name__ == "__main__":
    # Make the API call
    make_api_call()
    
    # Generate a random filename
    random_filename = generate_random_filename()
    print(f"\\nGenerating random filename: {random_filename}")
    
    # This script will be saved with the random name by the main process
    print("This script would normally save itself with the random filename.")
'''

def main():
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Get the API script content
    script_content = get_api_script_content()
    
    # Write the content to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"REST API script saved to: {random_filename}")

if __name__ == "__main__":
    main()