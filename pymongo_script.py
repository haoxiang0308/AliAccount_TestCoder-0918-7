#!/usr/bin/env python3
"""
PyMongo script to insert a document into MongoDB
"""

from pymongo import MongoClient
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def insert_document():
    """
    Connect to MongoDB and insert a sample document
    """
    # Connect to MongoDB (assumes MongoDB is running locally on default port)
    client = MongoClient('mongodb://localhost:27017/')
    
    # Create/access a database
    db = client['sample_db']
    
    # Create/access a collection
    collection = db['sample_collection']
    
    # Sample document to insert
    document = {
        'name': 'John Doe',
        'email': 'john.doe@example.com',
        'age': 30,
        'city': 'New York',
        'timestamp': '2023-01-01T00:00:00Z'
    }
    
    # Insert the document
    result = collection.insert_one(document)
    
    print(f"Document inserted with ID: {result.inserted_id}")
    
    # Close the connection
    client.close()
    
    return result.inserted_id

if __name__ == "__main__":
    try:
        inserted_id = insert_document()
        print("Document inserted successfully!")
    except Exception as e:
        print(f"Could not insert document due to: {e}")
        print("This is likely because MongoDB is not running on localhost.")
        print("However, we'll still save this script to a randomly named file.")
    
    # Generate a random filename and save this script to it
    random_filename = generate_random_filename()
    
    # Read the current script content
    with open(__file__, 'r') as original_file:
        script_content = original_file.read()
    
    # Write the content to the randomly named file
    with open(random_filename, 'w') as new_file:
        new_file.write(script_content)
    
    print(f"Script saved to randomly named file: {random_filename}")