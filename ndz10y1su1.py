#!/usr/bin/env python3
"""
A Python script that uses the Requests library to call a REST API.
This script fetches data from a public API and displays the results.
"""

import requests
import json
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def fetch_api_data(url):
    """Fetch data from the specified API URL."""
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raises an HTTPError for bad responses
        return response.json()
    except requests.exceptions.RequestException as e:
        print(f"Error fetching data from API: {e}")
        return None

def main():
    # Using JSONPlaceholder as a sample API
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    print("Fetching data from REST API...")
    data = fetch_api_data(api_url)
    
    if data:
        print("Data retrieved successfully:")
        print(json.dumps(data, indent=2))
        
        # Generate a random filename
        random_filename = generate_random_filename()
        print(f"\nSaving this script to a randomly named file: {random_filename}")
        
        # Read the current script content
        with open(__file__, 'r') as source_file:
            script_content = source_file.read()
        
        # Write the script content to the randomly named file
        with open(random_filename, 'w') as dest_file:
            dest_file.write(script_content)
        
        print(f"Script successfully saved as {random_filename}")

if __name__ == "__main__":
    main()