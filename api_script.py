#!/usr/bin/env python3
"""
A Python script that uses Requests to call a REST API
"""

import requests
import json
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"

def fetch_api_data(url):
    """Fetch data from the provided API URL"""
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raises an HTTPError for bad responses
        return response.json()
    except requests.exceptions.RequestException as e:
        print(f"Error fetching data from API: {e}")
        return None

def save_to_random_file(content):
    """Save content to a randomly named .py file"""
    random_filename = generate_random_filename()
    
    with open(random_filename, 'w') as file:
        file.write(content)
    
    print(f"Content saved to {random_filename}")
    return random_filename

if __name__ == "__main__":
    # Example API endpoint (JSONPlaceholder is a common test API)
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    print(f"Fetching data from {api_url}...")
    api_data = fetch_api_data(api_url)
    
    if api_data:
        # Convert the API response to a string format for saving
        content = f"# API Response Data\n\napi_response = {json.dumps(api_data, indent=2)}\n"
        
        # Save to a randomly named .py file
        saved_filename = save_to_random_file(content)
        
        print(f"API data successfully saved to {saved_filename}")
    else:
        print("Failed to fetch API data")