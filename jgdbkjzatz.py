#!/usr/bin/env python3
"""
PyMongo script to insert a document into a MongoDB collection
"""

from pymongo import MongoClient
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"

def insert_document():
    # Connect to MongoDB (assuming default localhost connection)
    try:
        client = MongoClient('mongodb://localhost:27017/', serverSelectionTimeoutMS=3000)  # 3 second timeout
        
        # Test connection
        client.admin.command('ping')
        
        # Create/access database
        db = client['test_database']
        
        # Create/access collection
        collection = db['test_collection']
        
        # Document to insert
        document = {
            "name": "John Doe",
            "email": "john.doe@example.com",
            "age": 30,
            "city": "New York",
            "timestamp": "2023-01-01T00:00:00Z",
            "random_id": random.randint(1000, 9999)  # Adding a random element
        }
        
        # Insert the document
        result = collection.insert_one(document)
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Close the connection
        client.close()
        return result.inserted_id
        
    except Exception as e:
        print(f"Error connecting to MongoDB or inserting document: {e}")
        print("Note: Make sure MongoDB is running on localhost:27017")
        return None

if __name__ == "__main__":
    inserted_id = insert_document()
    
    # Generate a random filename and save this script to it
    random_filename = generate_random_filename()
    
    # Read the current script content
    with open(__file__, 'r') as f:
        script_content = f.read()
    
    # Write to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved to randomly named file: {random_filename}")