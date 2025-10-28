#!/usr/bin/env python3
"""
Python script to connect to PostgreSQL using psycopg2
"""

import psycopg2
from psycopg2 import sql
import os


def connect_to_postgres():
    """
    Connect to PostgreSQL database using psycopg2
    Connection parameters can be provided via environment variables or hardcoded
    """
    
    # Connection parameters - you can set these as environment variables
    # or modify the default values below
    try:
        connection = psycopg2.connect(
            host=os.getenv('DB_HOST', 'localhost'),      # Database host
            database=os.getenv('DB_NAME', 'postgres'),   # Database name
            user=os.getenv('DB_USER', 'postgres'),       # Database user
            password=os.getenv('DB_PASSWORD', ''),       # Database password
            port=os.getenv('DB_PORT', '5432')            # Database port
        )
        
        print("Successfully connected to PostgreSQL database!")
        
        # Create a cursor object
        cursor = connection.cursor()
        
        # Execute a simple query to test the connection
        cursor.execute("SELECT version();")
        db_version = cursor.fetchone()
        print(f"PostgreSQL database version: {db_version[0]}")
        
        # Close cursor and connection
        cursor.close()
        connection.close()
        
        print("PostgreSQL connection is closed.")
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return False
    
    return True


if __name__ == "__main__":
    connect_to_postgres()