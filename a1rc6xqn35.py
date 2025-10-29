import pymongo
from pymongo import MongoClient
import random
import string

# Connect to MongoDB (assumes MongoDB is running locally)
client = MongoClient('mongodb://localhost:27017/')

# Create/use a database
db = client['test_database']

# Create/use a collection
collection = db['test_collection']

# Create a random document to insert
random_id = ''.join(random.choices(string.ascii_letters + string.digits, k=8))
document = {
    'name': f'Example Document {random_id}',
    'value': random.randint(1, 100),
    'description': 'This is a randomly generated document inserted via PyMongo',
    'timestamp': 'N/A'
}

# Insert the document
result = collection.insert_one(document)

print(f'Document inserted with ID: {result.inserted_id}')
print(f'Document content: {document}')

# Close the connection
client.close()
