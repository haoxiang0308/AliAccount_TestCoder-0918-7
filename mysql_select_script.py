import mysql.connector
import random
import string

def execute_select_query():
    """
    Executes a SELECT query on MySQL database
    """
    try:
        # Database connection parameters - you'll need to update these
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
            
        print(f"Query executed successfully. Retrieved {len(results)} rows.")
        
    except mysql.connector.Error as err:
        print(f"Error: {err}")
        
    finally:
        # Close connections
        try:
            if cursor:
                cursor.close()
        except:
            pass  # cursor was never initialized
        try:
            if cnx:
                cnx.close()
        except:
            pass  # connection was never initialized

# Generate a random filename
def generate_random_filename():
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

if __name__ == "__main__":
    execute_select_query()
    
    # Generate random filename and save this script with that name
    import os
    import shutil
    
    random_filename = generate_random_filename()
    current_file = __file__
    
    # Create the new file with random name
    shutil.copy2(current_file, f"/workspace/{random_filename}")
    print(f"Script saved as: {random_filename}")