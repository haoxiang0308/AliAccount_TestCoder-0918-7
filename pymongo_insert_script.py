import pymongo
import random
import string

# Create a random collection name
def generate_random_name():
    return ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))

# Connect to MongoDB (assumes MongoDB is running locally)
try:
    client = pymongo.MongoClient("mongodb://localhost:27017/")
    
    # Create database and collection with random names
    db_name = f"test_db_{generate_random_name()}"
    collection_name = f"test_collection_{generate_random_name()}"
    
    db = client[db_name]
    collection = db[collection_name]
    
    # Create a sample document to insert
    document = {
        "name": "John Doe",
        "email": f"john.doe.{generate_random_name()}@example.com",
        "age": random.randint(18, 65),
        "city": random.choice(["New York", "Los Angeles", "Chicago", "Houston", "Phoenix"]),
        "timestamp": pymongo.MongoClient().server_info()['localTime'] if client.server_info() else None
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