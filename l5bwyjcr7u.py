#!/usr/bin/env python3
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
