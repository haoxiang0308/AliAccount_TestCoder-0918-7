import mysql.connector
from mysql.connector import Error
import os
from dotenv import load_dotenv

# Load environment variables from .env file if present
load_dotenv()

def connect_and_query():
    """
    Connects to MySQL database and executes a SELECT query
    """
    connection = None
    cursor = None
    
    try:
        # Database connection parameters
        # You can either set these as environment variables or modify the values directly
        config = {
            'host': os.getenv('DB_HOST', 'localhost'),
            'database': os.getenv('DB_NAME', 'your_database'),
            'user': os.getenv('DB_USER', 'your_username'),
            'password': os.getenv('DB_PASSWORD', 'your_password'),
            'port': int(os.getenv('DB_PORT', 3306))
        }
        
        print("Attempting to connect to MySQL database...")
        connection = mysql.connector.connect(**config)
        
        if connection.is_connected():
            print(f"Successfully connected to MySQL Server version {connection.get_server_info()}")
            db_info = connection.get_server_info()
            print(f"Connected to MySQL Server version {db_info}")
            
            cursor = connection.cursor()
            
            # Example SELECT query - modify this as needed
            select_query = "SELECT * FROM information_schema.tables LIMIT 10;"
            print(f"Executing query: {select_query}")
            
            cursor.execute(select_query)
            records = cursor.fetchall()
            
            print(f"Number of records fetched: {cursor.rowcount}")
            
            # Print the column names
            column_names = [i[0] for i in cursor.description]
            print(f"Column names: {column_names}")
            
            # Print the records
            for row in records:
                print(row)
                
    except Error as e:
        print(f"Error while connecting to MySQL: {e}")
        
    finally:
        # Close connections
        if connection and connection.is_connected():
            if cursor:
                cursor.close()
            connection.close()
            print("MySQL connection is closed")

if __name__ == "__main__":
    connect_and_query()