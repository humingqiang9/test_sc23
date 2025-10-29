import mysql.connector
from mysql.connector import Error
import os

def execute_mysql_select():
    """
    Connects to MySQL and executes a SELECT query
    """
    connection = None
    try:
        # Get database credentials from environment variables or use defaults
        host = os.getenv('DB_HOST', 'localhost')
        database = os.getenv('DB_NAME', 'testdb')
        user = os.getenv('DB_USER', 'root')
        password = os.getenv('DB_PASSWORD', 'password')
        port = int(os.getenv('DB_PORT', 3306))

        # Establish connection
        connection = mysql.connector.connect(
            host=host,
            port=port,
            database=database,
            user=user,
            password=password
        )

        if connection.is_connected():
            print(f"Successfully connected to MySQL database: {database}")

            # Create cursor
            cursor = connection.cursor()

            # Execute SELECT query - example with a generic table
            select_query = "SELECT * FROM information_schema.tables LIMIT 10;"
            cursor.execute(select_query)

            # Fetch all records
            records = cursor.fetchall()
            
            print(f"Total number of records: {cursor.rowcount}")
            print("\nRecords:")
            for row in records:
                print(row)

            # Get column names
            column_names = [i[0] for i in cursor.description]
            print(f"\nColumn names: {column_names}")

    except Error as e:
        print(f"Error while connecting to MySQL: {e}")
    
    finally:
        # Close connections
        if connection and connection.is_connected():
            cursor.close()
            connection.close()
            print("\nMySQL connection is closed")

if __name__ == "__main__":
    execute_mysql_select()