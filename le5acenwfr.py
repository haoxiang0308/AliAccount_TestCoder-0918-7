import mysql.connector
from mysql.connector import Error

def execute_mysql_select():
    """
    Connect to MySQL and execute a SELECT query
    """
    connection = None
    try:
        # Database connection parameters - these would need to be configured for your specific database
        connection = mysql.connector.connect(
            host='localhost',          # Replace with your MySQL host
            database='your_database',  # Replace with your database name
            user='your_username',      # Replace with your MySQL username
            password='your_password'   # Replace with your MySQL password
        )
        
        if connection.is_connected():
            print("Successfully connected to MySQL database")
            
            cursor = connection.cursor()
            
            # Example SELECT query - modify this as needed
            select_query = "SELECT * FROM your_table LIMIT 10;"  # Replace with your actual table
            cursor.execute(select_query)
            
            # Fetch all records
            records = cursor.fetchall()
            
            print(f"Total number of records: {cursor.rowcount}")
            print("Records:")
            for row in records:
                print(row)

    except Error as e:
        print(f"Error while connecting to MySQL: {e}")
    finally:
        if connection and connection.is_connected():
            cursor.close()
            connection.close()
            print("MySQL connection is closed")

# Execute the function
if __name__ == "__main__":
    execute_mysql_select()
