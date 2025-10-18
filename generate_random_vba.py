import random
import string
import os

def generate_random_vba_filename():
    """Generate a random .vba filename"""
    # Generate a random string of 10 characters
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"macro_{random_string}.vba"

def main():
    # Read the content of the original VBA macro
    with open('/workspace/format_excel_macro.vba', 'r') as f:
        vba_content = f.read()
    
    # Generate a random filename
    random_filename = generate_random_vba_filename()
    
    # Write the content to the new file with the random name
    with open(f'/workspace/{random_filename}', 'w') as f:
        f.write(vba_content)
    
    print(f"VBA macro saved to: /workspace/{random_filename}")
    return random_filename

if __name__ == "__main__":
    main()