import random
import string
from pymongo import MongoClient

def generate_random_filename():
    """Generate a random filename with .py extension"""
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"

def insert_document():
    """Connect to MongoDB and insert a sample document"""
    # Connect to MongoDB (assumes MongoDB is running locally)
    client = MongoClient('mongodb://localhost:27017/')
    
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

def save_script_to_random_file():
    """Save this script to a randomly named .py file"""
    # Get the content of this script
    script_content = '''import random
import string
from pymongo import MongoClient

def insert_document():
    """Connect to MongoDB and insert a sample document"""
    # Connect to MongoDB (assumes MongoDB is running locally)
    client = MongoClient(\'mongodb://localhost:27017/\')
    
    # Create or connect to a database
    db = client[\'sample_db\']
    
    # Create or connect to a collection
    collection = db[\'sample_collection\']
    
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

if __name__ == "__main__":
    insert_document()
'''
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Write the script content to the randomly named file
    with open(random_filename, 'w') as file:
        file.write(script_content)
    
    print(f"Script saved to {random_filename}")
    
    return random_filename

if __name__ == "__main__":
    # Insert a document first
    inserted_id = insert_document()
    
    # Then save the script to a randomly named file
    random_file = save_script_to_random_file()
    
    print(f"Completed: Document inserted and script saved to {random_file}")