import psycopg2
from psycopg2 import sql
import os
from typing import Optional

def connect_to_postgres(
    host: str = "localhost",
    database: str = "your_database",
    user: str = "your_username",
    password: str = "your_password",
    port: int = 5432
) -> Optional[psycopg2.extensions.connection]:
    """
    Connect to a PostgreSQL database using psycopg2.
    
    Args:
        host: Database host address
        database: Name of the database
        user: Database user
        password: User's password
        port: Database port number
    
    Returns:
        Connection object if successful, None otherwise
    """
    try:
        # Establish the connection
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
        return None

def execute_query(connection: psycopg2.extensions.connection, query: str):
    """
    Execute a SQL query on the provided connection.
    
    Args:
        connection: Active PostgreSQL connection
        query: SQL query to execute
    """
    try:
        cursor = connection.cursor()
        cursor.execute(query)
        
        # If it's a SELECT query, fetch the results
        if query.strip().upper().startswith("SELECT"):
            records = cursor.fetchall()
            for record in records:
                print(record)
        
        # Commit the transaction if it's not a SELECT query
        if not query.strip().upper().startswith("SELECT"):
            connection.commit()
            print("Query executed successfully!")
        
        cursor.close()
    
    except psycopg2.Error as e:
        print(f"Error executing query: {e}")
        connection.rollback()

def main():
    # You can set these values through environment variables for security
    db_host = os.getenv("DB_HOST", "localhost")
    db_name = os.getenv("DB_NAME", "your_database")
    db_user = os.getenv("DB_USER", "your_username")
    db_pass = os.getenv("DB_PASSWORD", "your_password")
    db_port = int(os.getenv("DB_PORT", "5432"))
    
    # Connect to the database
    conn = connect_to_postgres(
        host=db_host,
        database=db_name,
        user=db_user,
        password=db_pass,
        port=db_port
    )
    
    if conn:
        # Example query - replace with your actual query
        execute_query(conn, "SELECT version();")
        
        # Close the connection
        conn.close()
        print("PostgreSQL connection is closed.")

if __name__ == "__main__":
    main()