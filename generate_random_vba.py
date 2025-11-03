import os
import random
import string

def generate_random_filename(extension=".vba"):
    """Generate a random filename with the given extension."""
    # Generate a random string of 10 characters
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_string}{extension}"

def copy_vba_macro_with_random_name():
    """Copy the VBA macro with a random filename."""
    # Read the original VBA macro
    with open('/workspace/format_excel_macro.vba', 'r') as original_file:
        vba_content = original_file.read()
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Create the full path for the new file
    random_filepath = f'/workspace/{random_filename}'
    
    # Write the VBA content to the new file with random name
    with open(random_filepath, 'w') as new_file:
        new_file.write(vba_content)
    
    print(f"VBA macro saved to: {random_filepath}")
    return random_filepath

# Run the function
random_file_path = copy_vba_macro_with_random_name()