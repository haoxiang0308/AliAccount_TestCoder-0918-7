import pymongo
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
