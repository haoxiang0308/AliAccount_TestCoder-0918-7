import mysql.connector
from mysql.connector import Error

def execute_select_query():
    """
    Connects to a MySQL database and executes a SELECT query.
    """
    connection = None
    try:
        # Database connection parameters - modify these as needed
        connection = mysql.connector.connect(
            host='localhost',        # Replace with your MySQL host
            database='your_database', # Replace with your database name
            user='your_username',    # Replace with your MySQL username
            password='your_password' # Replace with your MySQL password
        )
        
        if connection.is_connected():
            print("Successfully connected to MySQL database")
            
            # Create cursor object
            cursor = connection.cursor()
            
            # Execute SELECT query - modify this query as needed
            select_query = "SELECT * FROM your_table LIMIT 10;"  # Replace with your actual table
            cursor.execute(select_query)
            
            # Fetch all records
            records = cursor.fetchall()
            
            # Print the records
            print(f"Total number of rows: {cursor.rowcount}")
            print("Records:")
            for row in records:
                print(row)
                
    except Error as e:
        print(f"Error while connecting to MySQL: {e}")
        
    finally:
        # Close the connection
        if connection and connection.is_connected():
            cursor.close()
            connection.close()
            print("MySQL connection is closed")

if __name__ == "__main__":
    execute_select_query()