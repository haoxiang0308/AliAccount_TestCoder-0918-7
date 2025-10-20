#!/usr/bin/env python3
"""
Python script to call a REST API using the Requests library
"""

import requests
import json
import random
import string

def call_rest_api():
    """
    Function to call a REST API and return the response
    """
    # Using JSONPlaceholder as a sample API
    url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        # Make a GET request to the API
        response = requests.get(url)
        
        # Check if the request was successful
        if response.status_code == 200:
            print("API call successful!")
            print(f"Status Code: {response.status_code}")
            
            # Parse the JSON response
            data = response.json()
            print(f"Response Data: {json.dumps(data, indent=2)}")
            
            return data
        else:
            print(f"API call failed with status code: {response.status_code}")
            return None
            
    except requests.exceptions.RequestException as e:
        print(f"An error occurred while making the API call: {e}")
        return None

def generate_random_filename():
    """
    Generate a random filename with .py extension
    """
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

if __name__ == "__main__":
    # Call the REST API
    api_data = call_rest_api()
    
    # Generate a random filename
    random_filename = generate_random_filename()
    print(f"Saving this script to: {random_filename}")
    
    # Read the current script content
    with open(__file__, 'r') as f:
        script_content = f.read()
    
    # Write the script content to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script successfully saved as {random_filename}")