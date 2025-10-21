import pymongo
from pymongo import MongoClient

# Connect to MongoDB (assuming it's running locally on default port 27017)
client = MongoClient('mongodb://localhost:27017/')

# Create or connect to a database
db = client['sample_database']

# Create or connect to a collection
collection = db['sample_collection']

# Create a sample document to insert
document = {
    'name': 'John Doe',
    'age': 30,
    'email': 'john.doe@example.com',
    'city': 'New York',
    'timestamp': '2023-01-01'
}

# Insert the document into the collection
result = collection.insert_one(document)

# Print the inserted document's ID
print(f'Document inserted with ID: {result.inserted_id}')

# Verify the insertion by finding the document
retrieved_doc = collection.find_one({'_id': result.inserted_id})
print(f'Retrieved document: {retrieved_doc}')

# Close the connection
client.close()
