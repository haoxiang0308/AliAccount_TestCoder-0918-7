import mysql.connector
from mysql.connector import Error
import os

def execute_select_query():
    """
    Connects to MySQL and executes a SELECT query
    """
    try:
        # Get database credentials from environment variables (recommended)
        # Or use hardcoded values (not recommended for production)
        connection = mysql.connector.connect(
            host=os.getenv('DB_HOST', 'localhost'),
            database=os.getenv('DB_NAME', 'your_database'),
            user=os.getenv('DB_USER', 'your_username'),
            password=os.getenv('DB_PASSWORD', 'your_password')
        )
        
        if connection.is_connected():
            cursor = connection.cursor()
            
            # Example SELECT query - you can modify this as needed
            select_query = "SELECT * FROM your_table LIMIT 10;"
            cursor.execute(select_query)
            
            # Fetch all records
            records = cursor.fetchall()
            
            print(f'Total number of records: {cursor.rowcount}')
            print('Records:')
            for row in records:
                print(row)
                
    except Error as e:
        print(f'Error while connecting to MySQL: {e}')
        
    finally:
        # Close the connection
        if connection.is_connected():
            cursor.close()
            connection.close()
            print('MySQL connection is closed')

if __name__ == '__main__':
    print('Executing MySQL SELECT query...')
    execute_select_query()
