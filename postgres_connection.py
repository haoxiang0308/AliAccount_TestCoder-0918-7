import psycopg2
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def connect_to_postgres(host, database, user, password, port=5432):
    """
    Connect to PostgreSQL database using psycopg2
    """
    try:
        # Establish connection
        connection = psycopg2.connect(
            host=host,
            database=database,
            user=user,
            password=password,
            port=port
        )
        
        print("Successfully connected to PostgreSQL database!")
        
        # Create a cursor object
        cursor = connection.cursor()
        
        # Execute a simple query to test the connection
        cursor.execute("SELECT version();")
        db_version = cursor.fetchone()
        print(f"PostgreSQL database version: {db_version[0]}")
        
        # Close cursor and connection
        cursor.close()
        connection.close()
        
        return True
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return False

# Example usage (you'll need to replace these with your actual database credentials)
if __name__ == "__main__":
    # Database connection parameters
    db_host = "localhost"  # Replace with your host
    db_name = "your_database"  # Replace with your database name
    db_user = "your_username"  # Replace with your username
    db_password = "your_password"  # Replace with your password
    db_port = 5432  # Default PostgreSQL port
    
    # Connect to the database
    success = connect_to_postgres(db_host, db_name, db_user, db_password, db_port)
    
    if success:
        print("Database connection test completed successfully!")
    else:
        print("Database connection test failed!")