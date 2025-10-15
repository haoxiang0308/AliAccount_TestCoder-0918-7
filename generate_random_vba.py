import random
import string
import os
import shutil

def generate_random_vba():
    # Read the content of our VBA macro
    with open('format_excel_sheet.bas', 'r') as f:
        vba_content = f.read()
    
    # Generate a random filename with .vba extension
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10)) + '.vba'
    
    # Write the VBA content to the randomly named file
    with open(random_name, 'w') as f:
        f.write(vba_content)
    
    print(f"VBA macro saved to: {random_name}")
    return random_name

if __name__ == "__main__":
    generate_random_vba()