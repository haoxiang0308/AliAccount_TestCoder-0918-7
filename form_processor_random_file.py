#!/usr/bin/env python3
"""
Script to simulate form processing and save data to a file with a random name
"""

import random
import string
import os
from datetime import datetime

def generate_random_filename(extension='txt'):
    """Generate a random filename with the given extension"""
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_string}.{extension}"

def process_form_data(form_data):
    """Process form data and save to a file with random name"""
    # Generate random filename
    random_filename = generate_random_filename('txt')
    filepath = os.path.join('/workspace', random_filename)
    
    # Prepare content to save
    content = "Form Submission Data:\n"
    content += f"Timestamp: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}\n"
    content += "------------------------\n"
    
    for field, value in form_data.items():
        content += f"{field}: {value}\n"
    
    content += "------------------------\n"
    
    # Write to file
    with open(filepath, 'w') as f:
        f.write(content)
    
    return filepath

def main():
    # Simulate form data (in real scenario, this would come from POST request)
    form_data = {
        'name': 'Test User',
        'email': 'test@example.com',
        'message': 'This is a test message from the form processor'
    }
    
    # Process the form data
    saved_file = process_form_data(form_data)
    
    print(f"Form processed successfully!")
    print(f"Data saved to file: {saved_file}")
    
    # Show the content of the generated file
    print("\nFile content:")
    print("-" * 40)
    with open(saved_file, 'r') as f:
        print(f.read())

if __name__ == "__main__":
    main()