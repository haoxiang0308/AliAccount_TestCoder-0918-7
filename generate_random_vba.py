import os
import random
import string
import shutil

def generate_random_vba_filename():
    """Generate a random .vba filename"""
    # Generate a random string of 10 characters
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_name}.vba"

def create_random_vba_file():
    """Create a randomly named .vba file with the macro content"""
    # Read the content of the original macro file
    with open('format_excel_sheet.bas', 'r') as original_file:
        macro_content = original_file.read()
    
    # Generate a random filename
    random_filename = generate_random_vba_filename()
    
    # Write the content to the new randomly named file
    with open(random_filename, 'w') as new_file:
        new_file.write(macro_content)
    
    print(f"Created randomly named VBA file: {random_filename}")
    return random_filename

if __name__ == "__main__":
    create_random_vba_file()