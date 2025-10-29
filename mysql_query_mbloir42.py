#!/usr/bin/env python3
"""
MySQL SELECT Query Script

This script connects to a MySQL database and executes a SELECT query.
"""

import mysql.connector
from mysql.connector import Error
import os
from dotenv import load_dotenv

# Load environment variables from .env file (if exists)
load_dotenv()

def connect_to_mysql():
    """
    Establish a connection to MySQL database.
    Uses environment variables for connection parameters.
    """
    try:
        connection = mysql.connector.connect(
            host=os.getenv('DB_HOST', 'localhost'),
            port=os.getenv('DB_PORT', 3306),
            database=os.getenv('DB_NAME', ''),
            user=os.getenv('DB_USER', 'root'),
            password=os.getenv('DB_PASSWORD', '')
        )
        
        if connection.is_connected():
            print("Successfully connected to MySQL database")
            return connection
            
    except Error as e:
        print(f"Error while connecting to MySQL: {e}")
        return None

def execute_select_query(connection, query):
    """
    Execute a SELECT query and return the results.
    
    Args:
        connection: MySQL connection object
        query: SQL SELECT query string
    
    Returns:
        List of tuples containing query results
    """
    try:
        cursor = connection.cursor()
        cursor.execute(query)
        
        # Fetch all results
        records = cursor.fetchall()
        
        # Get column names
        column_names = [desc[0] for desc in cursor.description]
        
        print(f"Total number of rows: {cursor.rowcount}")
        print(f"Column names: {column_names}")
        
        return records, column_names
        
    except Error as e:
        print(f"Error executing SELECT query: {e}")
        return None, None
    finally:
        if cursor:
            cursor.close()

def main():
    """
    Main function to connect to MySQL and execute a SELECT query.
    """
    # Connect to MySQL
    connection = connect_to_mysql()
    
    if connection:
        try:
            # Example SELECT query - you can modify this as needed
            select_query = "SELECT * FROM information_schema.tables LIMIT 5;"
            
            # Execute the SELECT query
            results, columns = execute_select_query(connection, select_query)
            
            if results:
                print("\nQuery Results:")
                print("-" * 50)
                
                # Print column headers
                header = " | ".join(f"{col:15}" for col in columns)
                print(header)
                print("-" * len(header))
                
                # Print each row
                for row in results:
                    row_str = " | ".join(f"{str(val):15}" for val in row)
                    print(row_str)
            else:
                print("No results returned from the query.")
                
        except Exception as e:
            print(f"An error occurred: {e}")
        finally:
            # Close the connection
            if connection.is_connected():
                connection.close()
                print("\nMySQL connection is closed")
    else:
        print("Failed to connect to MySQL database")

if __name__ == "__main__":
    main()