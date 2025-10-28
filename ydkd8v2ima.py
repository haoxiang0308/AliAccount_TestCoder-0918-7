#!/usr/bin/env python3
"""
PostgreSQL Connection Script using psycopg2
This script demonstrates how to connect to a PostgreSQL database using psycopg2.
"""

import psycopg2
from psycopg2 import sql
import sys


def connect_to_postgresql(host, database, user, password, port=5432):
    """
    Connect to PostgreSQL database
    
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
        # Establish the connection
        connection = psycopg2.connect(
            host=host,
            database=database,
            user=user,
            password=password,
            port=port
        )
        
        print("Successfully connected to PostgreSQL database!")
        return connection
        
    except psycopg2.Error as error:
        print(f"Error connecting to PostgreSQL: {error}")
        sys.exit(1)


def test_connection(connection):
    """
    Test the database connection by executing a simple query
    
    Args:
        connection: psycopg2 connection object
    """
    try:
        cursor = connection.cursor()
        
        # Execute a simple query
        cursor.execute("SELECT version();")
        db_version = cursor.fetchone()
        print(f"PostgreSQL database version: {db_version[0]}")
        
        # Execute another test query
        cursor.execute("SELECT current_timestamp;")
        current_time = cursor.fetchone()
        print(f"Current timestamp: {current_time[0]}")
        
        cursor.close()
        
    except psycopg2.Error as error:
        print(f"Error executing query: {error}")


def main():
    """
    Main function to demonstrate PostgreSQL connection
    """
    # Database connection parameters
    # These should be replaced with actual values for your database
    db_config = {
        'host': 'localhost',      # Replace with your host
        'database': 'your_db',    # Replace with your database name
        'user': 'your_user',      # Replace with your username
        'password': 'your_pass',  # Replace with your password
        'port': 5432              # Default PostgreSQL port
    }
    
    print("Attempting to connect to PostgreSQL database...")
    
    # Connect to the database
    conn = connect_to_postgresql(**db_config)
    
    # Test the connection
    test_connection(conn)
    
    # Close the connection
    if conn:
        conn.close()
        print("PostgreSQL connection closed.")


if __name__ == "__main__":
    main()