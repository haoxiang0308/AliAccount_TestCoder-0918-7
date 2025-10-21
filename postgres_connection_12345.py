import psycopg2
from psycopg2 import sql
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"postgres_connection_{random_string}.py"

def connect_to_postgres(host, database, user, password, port=5432):
    """
    Connect to PostgreSQL database using psycopg2
    
    Args:
        host (str): Database host
        database (str): Database name
        user (str): Username
        password (str): Password
        port (int): Port number (default 5432)
    
    Returns:
        connection: psycopg2 connection object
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
        return connection
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return None

def execute_query(connection, query):
    """
    Execute a SQL query
    
    Args:
        connection: psycopg2 connection object
        query (str): SQL query to execute
    
    Returns:
        results: Query results or None if error
    """
    try:
        cursor = connection.cursor()
        cursor.execute(query)
        
        if query.strip().upper().startswith("SELECT"):
            results = cursor.fetchall()
            return results
        else:
            # For non-SELECT queries
            connection.commit()
            print("Query executed successfully!")
            return None
            
    except psycopg2.Error as e:
        print(f"Error executing query: {e}")
        connection.rollback()
        return None

def main():
    # Database connection parameters (replace with your actual credentials)
    HOST = "localhost"  # or your database host
    DATABASE = "your_database_name"
    USER = "your_username"
    PASSWORD = "your_password"
    PORT = 5432  # default PostgreSQL port
    
    # Connect to PostgreSQL
    conn = connect_to_postgres(HOST, DATABASE, USER, PASSWORD, PORT)
    
    if conn:
        # Example: Execute a simple query
        results = execute_query(conn, "SELECT version();")
        if results:
            print("PostgreSQL version:", results[0][0])
        
        # Close the connection
        conn.close()
        print("Connection closed.")

if __name__ == "__main__":
    main()