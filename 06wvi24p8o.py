#!/usr/bin/env python3
"""
PostgreSQL Connection Script using psycopg2
This script demonstrates how to connect to a PostgreSQL database using psycopg2.
"""

import psycopg2
from psycopg2 import sql
import sys


def connect_to_postgres(host, database, user, password, port=5432):
    """
    Connect to PostgreSQL database
    
    Args:
        host (str): PostgreSQL server host
        database (str): Database name
        user (str): Username
        password (str): Password
        port (int): Port number (default 5432)
    
    Returns:
        connection: psycopg2 connection object
    """
    try:
        # Establish connection
        connection = psycopg2.connect(
            host=host,
            database=database,
            user=user,
            password=password,
            port=port
        )
        
        print("Successfully connected to PostgreSQL database!")
        return connection
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        sys.exit(1)


def execute_query(connection, query):
    """
    Execute a SQL query
    
    Args:
        connection: psycopg2 connection object
        query (str): SQL query to execute
    
    Returns:
        results: Query results
    """
    try:
        cursor = connection.cursor()
        cursor.execute(query)
        
        if query.strip().upper().startswith("SELECT"):
            results = cursor.fetchall()
            return results
        else:
            # For non-SELECT queries
            connection.commit()
            print("Query executed successfully!")
            return None
            
    except psycopg2.Error as e:
        print(f"Error executing query: {e}")
        connection.rollback()
        return None
    finally:
        if cursor:
            cursor.close()


def main():
    # Database connection parameters
    # Replace these with your actual database credentials
    DB_HOST = "localhost"  # or your PostgreSQL server address
    DB_NAME = "your_database_name"
    DB_USER = "your_username"
    DB_PASSWORD = "your_password"
    DB_PORT = 5432  # default PostgreSQL port
    
    print("Connecting to PostgreSQL database...")
    
    # Connect to the database
    conn = connect_to_postgres(DB_HOST, DB_NAME, DB_USER, DB_PASSWORD, DB_PORT)
    
    try:
        # Example: Execute a simple query to test the connection
        result = execute_query(conn, "SELECT version();")
        if result:
            print("PostgreSQL version:", result[0][0])
        
        # Example: List all tables in the current database
        result = execute_query(conn, "SELECT table_name FROM information_schema.tables WHERE table_schema = 'public';")
        if result:
            print("\nTables in the database:")
            for table in result:
                print(f"- {table[0]}")
                
    except Exception as e:
        print(f"An error occurred during query execution: {e}")
    finally:
        # Close the database connection
        if conn:
            conn.close()
            print("\nDatabase connection closed.")


if __name__ == "__main__":
    main()