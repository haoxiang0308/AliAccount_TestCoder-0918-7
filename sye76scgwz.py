import psycopg2
from psycopg2 import sql
import sys

def connect_to_postgresql():
    """
    Function to connect to PostgreSQL database using psycopg2
    """
    try:
        # Connection parameters - these would need to be updated with actual values
        connection_params = {
            'host': 'localhost',      # Database host
            'database': 'your_db',    # Database name
            'user': 'your_username',  # Database user
            'password': 'your_password',  # Database password
            'port': '5432'            # Port number (default is 5432)
        }
        
        # Establish the connection
        conn = psycopg2.connect(**connection_params)
        
        # Create a cursor object
        cursor = conn.cursor()
        
        # Execute a simple query to test the connection
        cursor.execute('SELECT version();')
        db_version = cursor.fetchone()
        print(f"Connected to PostgreSQL database!")
        print(f"PostgreSQL version: {db_version[0]}")
        
        # Close cursor and connection
        cursor.close()
        conn.close()
        
        return True
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL database: {e}")
        return False
    except Exception as e:
        print(f"Unexpected error: {e}")
        return False

def connect_with_error_handling(host, database, user, password, port='5432'):
    """
    Function to connect to PostgreSQL with error handling and parameterized connection
    """
    try:
        conn = psycopg2.connect(
            host=host,
            database=database,
            user=user,
            password=password,
            port=port
        )
        
        print("Successfully connected to the database!")
        
        # Return the connection object for further use
        return conn
        
    except psycopg2.OperationalError as e:
        print(f"Could not connect to database: {e}")
        return None
    except psycopg2.Error as e:
        print(f"PostgreSQL error: {e}")
        return None

# Example usage
if __name__ == "__main__":
    # Example 1: Using the basic connection function
    print("Attempting to connect to PostgreSQL...")
    connect_to_postgresql()
    
    print("\n" + "="*50 + "\n")
    
    # Example 2: Using the parameterized connection function
    # Replace these values with your actual database credentials
    conn = connect_with_error_handling(
        host='localhost',
        database='your_db',
        user='your_username',
        password='your_password',
        port='5432'
    )
    
    if conn:
        # Do something with the connection
        cursor = conn.cursor()
        cursor.execute("SELECT current_database();")
        current_db = cursor.fetchone()
        print(f"Current database: {current_db[0]}")
        
        # Close the connection
        cursor.close()
        conn.close()
        print("Connection closed.")
    else:
        print("Failed to establish connection.")