#!/usr/bin/env python3
"""
PostgreSQL connection script using psycopg2
"""

import psycopg2
from psycopg2 import sql
import sys
import os

def connect_to_postgresql():
    """
    Connect to PostgreSQL database using psycopg2
    """
    # Database connection parameters - these can be modified as needed
    try:
        # You can set these as environment variables for security
        connection_params = {
            'host': os.getenv('DB_HOST', 'localhost'),
            'database': os.getenv('DB_NAME', 'postgres'),
            'user': os.getenv('DB_USER', 'postgres'),
            'password': os.getenv('DB_PASSWORD', 'password'),
            'port': os.getenv('DB_PORT', '5432')
        }
        
        # Establish the connection
        conn = psycopg2.connect(**connection_params)
        
        # Create a cursor object
        cursor = conn.cursor()
        
        # Execute a simple query to test the connection
        cursor.execute('SELECT version();')
        db_version = cursor.fetchone()
        print("Successfully connected to PostgreSQL database!")
        print(f"PostgreSQL database version: {db_version[0]}")
        
        # Close the cursor and connection
        cursor.close()
        conn.close()
        
        return True
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL database: {e}")
        return False
    except Exception as e:
        print(f"Unexpected error: {e}")
        return False

def execute_query(connection, query, params=None):
    """
    Execute a query on the PostgreSQL database
    """
    try:
        cursor = connection.cursor()
        cursor.execute(query, params)
        result = cursor.fetchall()
        cursor.close()
        return result
    except psycopg2.Error as e:
        print(f"Database error: {e}")
        return None

if __name__ == "__main__":
    print("Attempting to connect to PostgreSQL...")
    success = connect_to_postgresql()
    if success:
        print("Connection test completed successfully!")
    else:
        print("Connection test failed!")
        sys.exit(1)