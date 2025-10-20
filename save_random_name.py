#!/usr/bin/env python3
"""
A Python script that saves the REST API script to a randomly named .py file.
"""

import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .py extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def main():
    # Read the content of the REST API script
    with open('/workspace/rest_api_script.py', 'r') as source_file:
        script_content = source_file.read()
    
    # Generate a random filename
    random_filename = generate_random_filename()
    random_filepath = f"/workspace/{random_filename}"
    
    # Write the content to the randomly named file
    with open(random_filepath, 'w') as dest_file:
        dest_file.write(script_content)
    
    print(f"Script saved to randomly named file: {random_filepath}")

if __name__ == "__main__":
    main()