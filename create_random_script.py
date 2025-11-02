import random
import string
import os

def generate_random_filename():
    """Generate a random Python filename"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def get_pymongo_script():
    """Return the PyMongo script content"""
    return '''import pymongo
import random
import string

# Create a random collection name
def generate_random_name(length=10):
    return ''.join(random.choices(string.ascii_lowercase + string.digits, k=length))

# Connect to MongoDB (assumes MongoDB is running locally on default port)
try:
    client = pymongo.MongoClient("mongodb://localhost:27017/")
    
    # Create database and collection with random names
    db_name = f"test_db_{generate_random_name()}"
    collection_name = f"test_collection_{generate_random_name()}"
    
    db = client[db_name]
    collection = db[collection_name]
    
    # Document to insert
    document = {
        "name": "John Doe",
        "age": 30,
        "city": "New York",
        "random_id": generate_random_name(8)
    }
    
    # Insert the document
    result = collection.insert_one(document)
    
    print(f"Document inserted with ID: {result.inserted_id}")
    print(f"Database: {db_name}")
    print(f"Collection: {collection_name}")
    
    # Verify the insertion by finding the document
    inserted_doc = collection.find_one({"_id": result.inserted_id})
    print(f"Inserted document: {inserted_doc}")
    
except pymongo.errors.ConnectionFailure:
    print("Could not connect to MongoDB. Please make sure MongoDB is running.")
except Exception as e:
    print(f"An error occurred: {e}")
'''

# Generate a random filename
random_filename = generate_random_filename()
full_path = os.path.join("/workspace", random_filename)

# Write the PyMongo script to the randomly named file
with open(full_path, 'w') as f:
    f.write(get_pymongo_script())

print(f"PyMongo script saved to: {full_path}")