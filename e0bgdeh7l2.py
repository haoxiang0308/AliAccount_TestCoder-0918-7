import psycopg2
from psycopg2 import sql
import sys

def connect_to_postgresql():
    """
    Connect to PostgreSQL database using psycopg2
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
        
        # Example: Execute a simple query to test the connection
        cursor.execute('SELECT version();')
        db_version = cursor.fetchone()
        print(f"Connected to PostgreSQL database!")
        print(f"PostgreSQL version: {db_version[0]}")
        
        # Close cursor and connection
        cursor.close()
        conn.close()
        
        return True
        
    except psycopg2.Error as error:
        print(f"Error while connecting to PostgreSQL: {error}")
        return False
    except Exception as e:
        print(f"An unexpected error occurred: {e}")
        return False

if __name__ == "__main__":
    print("Attempting to connect to PostgreSQL...")
    success = connect_to_postgresql()
    if success:
        print("Connection successful!")
    else:
        print("Connection failed!")
        sys.exit(1)