import mysql.connector
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def execute_mysql_select():
    """
    Execute a SELECT query on MySQL database
    """
    results = []
    try:
        # Database connection parameters - these would need to be configured by the user
        config = {
            'user': 'your_username',
            'password': 'your_password',
            'host': 'localhost',  # or your MySQL server host
            'database': 'your_database',
            'raise_on_warnings': True
        }
        
        # Establish connection
        cnx = mysql.connector.connect(**config)
        cursor = cnx.cursor()
        
        # Example SELECT query - modify as needed
        query = "SELECT * FROM your_table LIMIT 10;"
        cursor.execute(query)
        
        # Fetch results
        results = cursor.fetchall()
        
        # Print results
        for row in results:
            print(row)
        
        # Close connections
        cursor.close()
        cnx.close()
        
        print(f"Query executed successfully. Found {len(results)} rows.")
        
    except mysql.connector.Error as err:
        print(f"MySQL Error: {err}")
        if 'cnx' in locals() and cnx.is_connected():
            cursor.close()
            cnx.close()
    except Exception as e:
        print(f"General Error: {e}")
    
    # Generate random filename and save this script to it (do this regardless of MySQL success/failure)
    random_filename = generate_random_filename()
    
    # Save this script with the random filename
    with open(random_filename, 'w') as f:
        f.write('''import mysql.connector
import random
import string

def execute_mysql_select():
    """
    Execute a SELECT query on MySQL database
    """
    try:
        # Database connection parameters - these would need to be configured by the user
        config = {
            'user': 'your_username',
            'password': 'your_password',
            'host': 'localhost',  # or your MySQL server host
            'database': 'your_database',
            'raise_on_warnings': True
        }
        
        # Establish connection
        cnx = mysql.connector.connect(**config)
        cursor = cnx.cursor()
        
        # Example SELECT query - modify as needed
        query = "SELECT * FROM your_table LIMIT 10;"
        cursor.execute(query)
        
        # Fetch results
        results = cursor.fetchall()
        
        # Print results
        for row in results:
            print(row)
        
        # Close connections
        cursor.close()
        cnx.close()
        
        print(f"Query executed successfully. Found {len(results)} rows.")

    except mysql.connector.Error as err:
        print(f"Error: {err}")
        if cnx.is_connected():
            cursor.close()
            cnx.close()

if __name__ == "__main__":
    execute_mysql_select()
''')
    
    print(f"Script saved to randomly named file: {random_filename}")

if __name__ == "__main__":
    execute_mysql_select()