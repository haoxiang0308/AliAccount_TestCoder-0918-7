#!/usr/bin/env python3
"""
PostgreSQL connection script using psycopg2
This script demonstrates how to connect to a PostgreSQL database using psycopg2
"""

import psycopg2
from psycopg2 import sql
import random
import string

def generate_random_string(length=10):
    """Generate a random string of fixed length"""
    letters = string.ascii_lowercase
    return ''.join(random.choice(letters) for i in range(length))

def connect_to_postgres(host, database, user, password, port=5432):
    """
    Connect to PostgreSQL database
    
    Args:
        host (str): Database host
        database (str): Database name
        user (str): Database user
        password (str): Database password
        port (int): Database port (default 5432)
    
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
        
        # Create a cursor object
        cursor = connection.cursor()
        
        # Execute a simple query to test the connection
        cursor.execute("SELECT version();")
        db_version = cursor.fetchone()
        print(f"PostgreSQL database version: {db_version[0]}")
        
        return connection
        
    except psycopg2.Error as error:
        print(f"Error connecting to PostgreSQL: {error}")
        return None

def main():
    """
    Main function to demonstrate PostgreSQL connection
    NOTE: You need to replace the connection parameters with your actual database details
    """
    # Database connection parameters - replace with your actual values
    HOST = "localhost"  # or your database server address
    DATABASE = "your_database_name"
    USER = "your_username"
    PASSWORD = "your_password"
    PORT = 5432  # default PostgreSQL port
    
    print("Attempting to connect to PostgreSQL database...")
    
    # Connect to the database
    conn = connect_to_postgres(HOST, DATABASE, USER, PASSWORD, PORT)
    
    if conn:
        # Close the connection
        conn.close()
        print("Connection closed.")
    else:
        print("Failed to connect to the database.")

if __name__ == "__main__":
    main()