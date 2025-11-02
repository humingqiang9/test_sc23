import mysql.connector
import random
import string

def execute_select_query():
    """
    Connects to MySQL and executes a SELECT query
    """
    try:
        # Database connection parameters - these should be configured based on your setup
        connection = mysql.connector.connect(
            host='localhost',          # Replace with your MySQL host
            database='your_database',  # Replace with your database name
            user='your_username',      # Replace with your MySQL username
            password='your_password'   # Replace with your MySQL password
        )
        
        cursor = connection.cursor()
        
        # Example SELECT query - modify as needed
        select_query = "SELECT * FROM your_table LIMIT 10;"  # Replace with your actual table
        cursor.execute(select_query)
        
        # Fetch all records
        records = cursor.fetchall()
        
        print("Total number of rows:", cursor.rowcount)
        print("Printing each row:")
        for row in records:
            print(row)
            
    except mysql.connector.Error as error:
        print(f"Error while connecting to MySQL: {error}")
        
    finally:
        # Closing database connection
        if connection.is_connected():
            cursor.close()
            connection.close()
            print("MySQL connection is closed")

def generate_random_filename():
    """
    Generates a random filename with .py extension
    """
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

if __name__ == "__main__":
    # Execute the SELECT query
    execute_select_query()
    
    # Generate a random filename
    random_filename = generate_random_filename()
    print(f"Script saved to: {random_filename}")