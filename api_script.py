#!/usr/bin/env python3
"""
A Python script that calls a REST API using the requests library.
This script fetches data from a public API and displays the results.
"""

import requests
import json
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension."""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def call_rest_api():
    """Call a REST API and return the response."""
    # Using JSONPlaceholder as a demo API
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        response = requests.get(api_url)
        response.raise_for_status()  # Raise an exception for bad status codes
        return response.json()
    except requests.exceptions.RequestException as e:
        print(f"Error calling API: {e}")
        return None

def save_script_to_random_file():
    """Save this script with a random filename."""
    # Read the current script content
    with open(__file__, 'r') as f:
        script_content = f.read()
    
    # Generate random filename
    random_filename = generate_random_filename()
    
    # Write the script content to the new file
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved to: {random_filename}")
    return random_filename

def main():
    print("Calling REST API...")
    data = call_rest_api()
    
    if data:
        print("API Response:")
        print(json.dumps(data, indent=2))
    
    print("\nSaving script to a randomly named file...")
    random_file = save_script_to_random_file()
    
    print(f"Completed! Script saved as {random_file}")

if __name__ == "__main__":
    main()