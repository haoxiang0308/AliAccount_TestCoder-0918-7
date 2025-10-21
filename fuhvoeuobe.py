import random
import string
from pymongo import MongoClient

def insert_document():
    """Connect to MongoDB and insert a sample document"""
    try:
        # Connect to MongoDB (assumes MongoDB is running locally)
        client = MongoClient('mongodb://localhost:27017/', serverSelectionTimeoutMS=5000)
        
        # Create or connect to a database
        db = client['sample_db']
        
        # Create or connect to a collection
        collection = db['sample_collection']
        
        # Document to insert
        sample_document = {
            "name": "John Doe",
            "age": 30,
            "email": "john.doe@example.com",
            "city": "New York",
            "timestamp": "2023-01-01"
        }
        
        # Insert the document
        result = collection.insert_one(sample_document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Close the connection
        client.close()
        
        return result.inserted_id
    except Exception as e:
        print(f"Could not connect to MongoDB: {{e}}")
        return None

if __name__ == "__main__":
    result = insert_document()
    if result:
        print(f"Successfully inserted document with ID: {{result}}")
    else:
        print("Failed to insert document due to MongoDB connection issues")
