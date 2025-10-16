#!/usr/bin/env python3
"""
Script to save the API call script to a randomly named .py file
"""
import os
import random
import string

# Read the content of the API call script
with open('/workspace/api_call_script.py', 'r') as source_file:
    script_content = source_file.read()

# Generate a random filename with .py extension
random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
random_file_path = os.path.join('/workspace', random_name)

# Write the content to the randomly named file
with open(random_file_path, 'w') as dest_file:
    dest_file.write(script_content)

print(f"API call script saved to: {random_file_path}")