import pymongo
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
