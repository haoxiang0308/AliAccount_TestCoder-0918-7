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
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def fetch_api_data(url):
    """Fetch data from the provided API URL"""
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raises an HTTPError for bad responses
        return response.json()
    except requests.exceptions.RequestException as e:
        print(f"Error fetching data from API: {e}")
        return None

def save_script_to_random_file():
    """Save this script to a randomly named .py file"""
    # Get the current script content
    script_content = '''#!/usr/bin/env python3
"""
A Python script that uses Requests to call a REST API
"""

import requests
import json

def fetch_api_data(url):
    """Fetch data from the provided API URL"""
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raises an HTTPError for bad responses
        return response.json()
    except requests.exceptions.RequestException as e:
        print(f"Error fetching data from API: {e}")
        return None

def main():
    # Example API call to JSONPlaceholder
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    print(f"Calling API: {api_url}")
    
    data = fetch_api_data(api_url)
    if data:
        print("API Response:")
        print(json.dumps(data, indent=2))
    else:
        print("Failed to get data from API")

if __name__ == "__main__":
    main()
'''
    
    # Generate random filename
    random_filename = generate_random_filename()
    
    # Write the script content to the random filename
    with open(random_filename, 'w') as file:
        file.write(script_content)
    
    print(f"Script saved to: {random_filename}")
    return random_filename

def main():
    # Example API call to JSONPlaceholder
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    print(f"Calling API: {api_url}")
    
    data = fetch_api_data(api_url)
    if data:
        print("API Response:")
        print(json.dumps(data, indent=2))
    else:
        print("Failed to get data from API")
    
    # Save this script to a randomly named file
    random_file = save_script_to_random_file()
    print(f"Current script also saved to: {random_file}")

if __name__ == "__main__":
    main()