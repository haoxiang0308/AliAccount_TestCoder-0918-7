from pymongo import MongoClient

# Connect to MongoDB (adjust the connection string as needed)
client = MongoClient("mongodb://localhost:27017/")

# Select database and collection
db = client["test_database"]
collection = db["test_collection"]

# Create a document to insert
document = {
    "name": "John Doe",
    "age": 30,
    "city": "New York"
}

# Insert the document
result = collection.insert_one(document)

# Print the inserted document ID
print(f"Inserted document with ID: {result.inserted_id}")

# Close the connection
client.close()
