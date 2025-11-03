import random
import string
import os

def generate_random_filename():
    """Generate a random Python filename"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def create_pymongo_script_content():
    """Create the content for the PyMongo script"""
    script_content = '''import pymongo
import random
import string

# Connect to MongoDB (assumes MongoDB is running locally)
try:
    client = pymongo.MongoClient("mongodb://localhost:27017/")
    
    # Create database and collection with random names
    db_name = f"test_db_{''.join(random.choices(string.ascii_lowercase + string.digits, k=8))}"
    collection_name = f"test_collection_{''.join(random.choices(string.ascii_lowercase + string.digits, k=8))}"
    
    db = client[db_name]
    collection = db[collection_name]
    
    # Create a sample document to insert
    document = {
        "name": "John Doe",
        "email": f"john.doe.{''.join(random.choices(string.ascii_lowercase + string.digits, k=6))}@example.com",
        "age": random.randint(18, 65),
        "city": random.choice(["New York", "Los Angeles", "Chicago", "Houston", "Phoenix"]),
        "created_at": "2023-01-01"
    }
    
    # Insert the document
    result = collection.insert_one(document)
    
    print(f"Document inserted with ID: {result.inserted_id}")
    print(f"Database: {db_name}")
    print(f"Collection: {collection_name}")
    print(f"Document: {document}")
    
except pymongo.errors.ConnectionFailure:
    print("Could not connect to MongoDB. Please ensure MongoDB is running.")
except Exception as e:
    print(f"An error occurred: {e}")
'''
    return script_content

# Generate a random filename
random_filename = generate_random_filename()

# Create the PyMongo script content
script_content = create_pymongo_script_content()

# Write the script to the randomly named file
with open(random_filename, 'w') as file:
    file.write(script_content)

print(f"PyMongo script created successfully: {random_filename}")
print("The script contains code to insert a document using PyMongo.")