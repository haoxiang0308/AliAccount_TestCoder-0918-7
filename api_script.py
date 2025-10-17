#!/usr/bin/env python3
"""
A Python script that uses the Requests library to call a REST API
and saves the response to a file.
"""

import requests
import json
import random
import string


def call_rest_api(url):
    """
    Calls a REST API and returns the response.
    
    Args:
        url (str): The URL of the REST API to call
        
    Returns:
        dict: The JSON response from the API
    """
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raise an exception for bad status codes
        return response.json()
    except requests.exceptions.RequestException as e:
        print(f"Error making API request: {e}")
        return None


def generate_random_filename(extension=".py"):
    """
    Generates a random filename with the given extension.
    
    Args:
        extension (str): The file extension to use
        
    Returns:
        str: A random filename
    """
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}{extension}"


def save_data_to_file(data, filename):
    """
    Saves data to a file.
    
    Args:
        data: The data to save
        filename (str): The name of the file to save to
    """
    try:
        with open(filename, 'w') as file:
            if isinstance(data, dict) or isinstance(data, list):
                json.dump(data, file, indent=2)
            else:
                file.write(str(data))
        print(f"Data saved to {filename}")
    except IOError as e:
        print(f"Error saving data to file: {e}")


def main():
    # Example API - JSONPlaceholder (a fake REST API for testing)
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    print(f"Calling REST API: {api_url}")
    
    # Call the API
    api_response = call_rest_api(api_url)
    
    if api_response:
        # Generate a random filename
        random_filename = generate_random_filename(".py")
        
        print(f"Saving response to randomly named file: {random_filename}")
        
        # Save the response to the randomly named file
        save_data_to_file(api_response, random_filename)
        
        print(f"Successfully saved API response to {random_filename}")
    else:
        print("Failed to retrieve data from the API")


if __name__ == "__main__":
    main()