import json
import random
import string

# JSON data for a book
book_data = {
    "title": "To Kill a Mockingbird",
    "author": "Harper Lee",
    "year": 1960,
    "isbn": "978-0-06-112008-4"
}

# Generate a random filename
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.json'

# Write the JSON data to the file
with open(f'/workspace/{random_filename}', 'w', encoding='utf-8') as f:
    json.dump(book_data, f, ensure_ascii=False, indent=2)

print(f'Book data saved to {random_filename}')