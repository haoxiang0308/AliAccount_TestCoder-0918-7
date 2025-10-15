import pymongo
import random
import string

# Connect to MongoDB (assuming local instance)
client = pymongo.MongoClient("mongodb://localhost:27017/")

# Create or connect to a database
db = client["sample_database"]

# Create or connect to a collection
collection = db["sample_collection"]

# Generate a random document to insert
random_document = {
    "name": "Sample Document",
    "value": random.randint(1, 100),
    "description": "This is a randomly generated document",
    "timestamp": pymongo.MongoClient().server_info()['localTime'] if client.admin.command('ping')['ok'] else None,
    "random_id": ''.join(random.choices(string.ascii_letters + string.digits, k=10))
}

# Insert the document
result = collection.insert_one(random_document)

print(f"Document inserted with ID: {result.inserted_id}")
print(f"Inserted document: {random_document}")

# Close the connection
client.close()
