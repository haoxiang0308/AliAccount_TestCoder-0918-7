import random
import string
import os
from shutil import copyfile

def generate_random_filename(ext=".vba", length=10):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=length))
    return f"{random_name}{ext}"

# Read the original VBA macro content
with open('/workspace/format_excel_macro.vba', 'r') as source_file:
    vba_content = source_file.read()

# Generate a random filename with .vba extension
random_filename = generate_random_filename(ext=".vba")

# Create the full path for the new file
random_file_path = os.path.join('/workspace', random_filename)

# Write the VBA content to the new randomly named file
with open(random_file_path, 'w') as dest_file:
    dest_file.write(vba_content)

print(f"VBA macro saved to randomly named file: {random_filename}")