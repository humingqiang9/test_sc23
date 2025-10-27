import psycopg2
from psycopg2 import sql
import sys

def connect_to_postgres():
    """
    Connect to PostgreSQL database using psycopg2
    """
    try:
        # Database connection parameters
        connection = psycopg2.connect(
            host="localhost",          # Replace with your host
            database="your_database",  # Replace with your database name
            user="your_username",      # Replace with your username
            password="your_password",  # Replace with your password
            port="5432"               # Default PostgreSQL port
        )
        
        # Create a cursor object
        cursor = connection.cursor()
        
        # Execute a simple query to test the connection
        cursor.execute("SELECT version();")
        db_version = cursor.fetchone()
        print("Connected to PostgreSQL database!")
        print(f"PostgreSQL database version: {db_version[0]}")
        
        return connection, cursor
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        sys.exit(1)

def close_connection(connection, cursor):
    """
    Close the database connection and cursor
    """
    if cursor:
        cursor.close()
    if connection:
        connection.close()
    print("PostgreSQL connection closed.")

# Example usage
if __name__ == "__main__":
    conn, cur = connect_to_postgres()
    
    # Perform database operations here
    
    close_connection(conn, cur)