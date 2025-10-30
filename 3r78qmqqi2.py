import mysql.connector
import random
import string

def execute_select_query():
    """
    Connects to MySQL and executes a SELECT query.
    This is a template script that can be customized with actual connection details.
    """
    try:
        # Connection configuration - you'll need to update these with your actual MySQL details
        config = {
            'user': 'your_username',
            'password': 'your_password',
            'host': 'localhost',  # or your MySQL server address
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
        
        print(f'Successfully executed SELECT query and retrieved {len(results)} rows.')
        
    except mysql.connector.Error as err:
        print(f'Error: {err}')
    except Exception as e:
        print(f'An error occurred: {e}')

if __name__ == '__main__':
    execute_select_query()
