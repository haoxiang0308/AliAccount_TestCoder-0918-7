import json
import random
import string
import os

# JSON data for a book
book_data = {
    "title": "Pride and Prejudice",
    "author": "Jane Austen",
    "year": 1813,
    "isbn": "978-0-14-143951-8"
}

# Get list of existing files in /workspace
existing_files = os.listdir('/workspace')

# Generate a random filename that doesn't already exist
random_filename = None
while random_filename is None or random_filename in existing_files:
    random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.json'

# Write the JSON data to the file
with open(f'/workspace/{random_filename}', 'w', encoding='utf-8') as f:
    json.dump(book_data, f, ensure_ascii=False, indent=2)

print(f'Book data saved to {random_filename}')