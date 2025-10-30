import random
import string
import os
from datetime import datetime

def generate_random_filename(extension='txt'):
    """Generate a random filename with the specified extension."""
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_string}.{extension}"

def process_form_data(form_data):
    """Process form data and save to a randomly named file."""
    # Generate random filename
    random_filename = generate_random_filename('php')
    
    # Create content for the new file
    file_content = f"""<?php
/*
 * Auto-generated PHP file from form processing
 * Generated on: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}
 */

// Form submission data:
"""
    
    for key, value in form_data.items():
        file_content += f"${key} = '{value}';\n"
    
    file_content += "?>\n"
    
    # Write the content to the randomly named file
    with open(random_filename, 'w', encoding='utf-8') as f:
        f.write(file_content)
    
    print(f"Form processed successfully!")
    print(f"Created file: {random_filename}")
    print(f"Form data: {form_data}")
    
    return random_filename

def main():
    # Sample form data (in a real scenario, this would come from an HTTP request)
    sample_form_data = {
        'name': 'John Doe',
        'email': 'john@example.com',
        'message': 'This is a test message from the form.',
        'subject': 'General Inquiry'
    }
    
    # Process the form data
    created_file = process_form_data(sample_form_data)
    
    print(f"\nThe script has created a PHP file with a random name: {created_file}")
    print("This file contains the processed form data.")

if __name__ == "__main__":
    main()