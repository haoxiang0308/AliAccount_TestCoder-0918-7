#!/usr/bin/env python3
"""
Python script to insert a document using PyMongo
"""

from pymongo import MongoClient
import random
import string

def generate_random_document():
    """Generate a random document to insert into MongoDB"""
    # Generate random string for document fields
    random_id = ''.join(random.choices(string.ascii_letters + string.digits, k=8))
    random_name = ''.join(random.choices(string.ascii_letters, k=6))
    random_age = random.randint(18, 80)
    
    document = {
        "name": f"User_{random_name}", 
        "age": random_age,
        "id": f"ID_{random_id}", 
        "email": f"{random_name.lower()}@example.com",
        "created_at": "2023-10-18"
    }
    return document

def insert_document():
    """Connect to MongoDB and insert a document"""
    try:
        # Connect to MongoDB (assuming default localhost:27017)
        client = MongoClient('mongodb://localhost:27017/')
        
        # Create/use a database
        db = client['test_database']
        
        # Create/use a collection
        collection = db['users']
        
        # Generate and insert a random document
        document = generate_random_document()
        result = collection.insert_one(document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        print(f"Inserted document: {document}")
        
        # Close the connection
        client.close()
        
    except Exception as e:
        print(f"An error occurred: {e}")
        
if __name__ == "__main__":
    insert_document()