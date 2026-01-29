import psycopg2
from psycopg2 import sql


def connect_to_postgres(host, port, database, user, password):
    """
    Connect to a PostgreSQL database using psycopg2.
    
    Args:
        host: Database host address
        port: Database port (default 5432)
        database: Database name
        user: Username
        password: Password
    
    Returns:
        psycopg2 connection object
    """
    try:
        connection = psycopg2.connect(
            host=host,
            port=port,
            database=database,
            user=user,
            password=password
        )
        print("Successfully connected to PostgreSQL database")
        return connection
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        raise


def execute_query(connection, query, params=None):
    """
    Execute a SQL query on the database.
    
    Args:
        connection: psycopg2 connection object
        query: SQL query string
        params: Optional parameters for the query
    
    Returns:
        Query results if it's a SELECT statement, None otherwise
    """
    try:
        cursor = connection.cursor()
        cursor.execute(query, params)
        
        if query.strip().upper().startswith("SELECT"):
            results = cursor.fetchall()
            cursor.close()
            return results
        else:
            connection.commit()
            cursor.close()
            return None
    except psycopg2.Error as e:
        print(f"Error executing query: {e}")
        raise


def close_connection(connection):
    """
    Close the database connection.
    
    Args:
        connection: psycopg2 connection object
    """
    if connection:
        connection.close()
        print("Database connection closed")


# Example usage
if __name__ == "__main__":
    # Database connection parameters
    # Replace these with your actual database credentials
    DB_CONFIG = {
        "host": "localhost",
        "port": 5432,
        "database": "your_database_name",
        "user": "your_username",
        "password": "your_password"
    }
    
    # Connect to the database
    conn = connect_to_postgres(
        host=DB_CONFIG["host"],
        port=DB_CONFIG["port"],
        database=DB_CONFIG["database"],
        user=DB_CONFIG["user"],
        password=DB_CONFIG["password"]
    )
    
    try:
        # Example: Create a table
        create_table_query = """
        CREATE TABLE IF NOT EXISTS users (
            id SERIAL PRIMARY KEY,
            name VARCHAR(100) NOT NULL,
            email VARCHAR(255) UNIQUE NOT NULL,
            created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        )
        """
        execute_query(conn, create_table_query)
        print("Table 'users' created or already exists")
        
        # Example: Insert data
        insert_query = """
        INSERT INTO users (name, email) VALUES (%s, %s)
        """
        execute_query(conn, insert_query, ("John Doe", "john@example.com"))
        print("Sample data inserted")
        
        # Example: Select data
        select_query = "SELECT * FROM users"
        results = execute_query(conn, select_query)
        print("\nUsers in database:")
        for row in results:
            print(row)
            
    finally:
        # Close the connection
        close_connection(conn)
