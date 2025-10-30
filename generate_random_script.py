import os
import random
import string
import shutil

# Read the content of the original script
with open('/workspace/mysql_select_script.py', 'r') as original_file:
    script_content = original_file.read()

# Generate a random filename with .py extension
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
random_filepath = f'/workspace/{random_filename}'

# Write the content to the new file with the random name
with open(random_filepath, 'w') as random_file:
    random_file.write(script_content)

print(f"Python script with MySQL SELECT query has been saved to: {random_filepath}")