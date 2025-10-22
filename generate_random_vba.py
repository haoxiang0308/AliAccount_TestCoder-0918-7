import os
import random
import string
from datetime import datetime

def generate_random_vba_filename():
    """Generate a random .vba filename"""
    # Create a random string for the filename
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    filename = f"macro_{random_string}_{timestamp}.vba"
    return filename

def main():
    # Read the original VBA macro content
    with open('/workspace/format_excel_macro.vba', 'r') as f:
        macro_content = f.read()
    
    # Generate a random filename
    random_filename = generate_random_vba_filename()
    random_filepath = os.path.join('/workspace', random_filename)
    
    # Write the macro content to the randomly named file
    with open(random_filepath, 'w') as f:
        f.write(macro_content)
    
    print(f"VBA macro saved to: {random_filepath}")
    return random_filepath

if __name__ == "__main__":
    main()