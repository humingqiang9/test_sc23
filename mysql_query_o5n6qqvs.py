import mysql.connector
from mysql.connector import Error
import os
from dotenv import load_dotenv

# Load environment variables if a .env file exists
load_dotenv()

def execute_select_query():
    """
    Executes a SELECT query on a MySQL database and prints the results.
    """
    connection = None
    try:
        # Database connection parameters - these can be configured via environment variables
        connection = mysql.connector.connect(
            host=os.getenv('DB_HOST', 'localhost'),
            database=os.getenv('DB_NAME', 'your_database'),
            user=os.getenv('DB_USER', 'your_username'),
            password=os.getenv('DB_PASSWORD', 'your_password'),
            port=os.getenv('DB_PORT', 3306)
        )
        
        if connection.is_connected():
            print("Successfully connected to MySQL database")
            
            # Create a cursor object to execute SQL queries
            cursor = connection.cursor()
            
            # Example SELECT query - modify this according to your needs
            select_query = "SELECT * FROM your_table LIMIT 10;"  # Change this query as needed
            cursor.execute(select_query)
            
            # Fetch all records from the executed query
            records = cursor.fetchall()
            
            # Get column names
            column_names = [desc[0] for desc in cursor.description]
            print("Column names:", column_names)
            
            print(f"Total number of rows: {cursor.rowcount}")
            print("\nRecords:")
            for row in records:
                print(row)
                
    except Error as e:
        print(f"Error while connecting to MySQL: {e}")
        
    finally:
        # Close the connection
        if connection and connection.is_connected():
            cursor.close()
            connection.close()
            print("\nMySQL connection is closed")

if __name__ == "__main__":
    print("Starting MySQL SELECT query execution...")
    execute_select_query()