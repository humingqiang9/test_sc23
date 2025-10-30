import pymongo
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def create_pymongo_insert_script():
    """Create a Python script that uses PyMongo to insert a document"""
    script_content = '''import pymongo
from datetime import datetime

# Connect to MongoDB (assuming local installation, change connection string as needed)
try:
    client = pymongo.MongoClient("mongodb://localhost:27017/")
    
    # Create/access database and collection
    db = client["sample_database"]
    collection = db["sample_collection"]
    
    # Create a document to insert
    sample_document = {
        "name": "John Doe",
        "email": "john.doe@example.com",
        "age": 30,
        "created_at": datetime.now(),
        "status": "active"
    }
    
    # Insert the document
    result = collection.insert_one(sample_document)
    
    print(f"Document inserted with ID: {result.inserted_id}")
    print("Document inserted successfully!")
    
except pymongo.errors.ConnectionFailure:
    print("Could not connect to MongoDB. Please ensure MongoDB is running.")
except Exception as e:
    print(f"An error occurred: {e}")
finally:
    # Close the connection
    try:
        client.close()
    except:
        pass
'''
    
    # Generate random filename
    random_filename = generate_random_filename()
    
    # Write the script to the randomly named file
    with open(random_filename, 'w') as file:
        file.write(script_content)
    
    print(f"PyMongo insert script saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    created_file = create_pymongo_insert_script()