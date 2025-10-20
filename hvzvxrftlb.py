#!/usr/bin/env python3
"""
PostgreSQL Connection Script using psycopg2
This script demonstrates how to connect to a PostgreSQL database using psycopg2.
"""

import psycopg2
from psycopg2 import sql
import sys


def connect_to_postgres(host, database, user, password, port=5432):
    """
    Connect to PostgreSQL database
    
    Args:
        host (str): PostgreSQL server host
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
        
        # Execute another simple query
        cursor.execute("SELECT current_date;")
        current_date = cursor.fetchone()
        print(f"Current date: {current_date[0]}")
        
        cursor.close()
        
    except psycopg2.Error as e:
        print(f"Error executing query: {e}")


def main():
    """
    Main function to connect to PostgreSQL and run tests
    """
    # Database connection parameters
    # These should be updated with your actual database credentials
    DB_HOST = "localhost"      # Change to your PostgreSQL host
    DB_NAME = "your_database"  # Change to your database name
    DB_USER = "your_username"  # Change to your username
    DB_PASSWORD = "your_password"  # Change to your password
    DB_PORT = 5432             # Default PostgreSQL port
    
    print("Attempting to connect to PostgreSQL database...")
    
    # Connect to PostgreSQL
    conn = connect_to_postgres(DB_HOST, DB_NAME, DB_USER, DB_PASSWORD, DB_PORT)
    
    # Test the connection
    test_connection(conn)
    
    # Close the connection
    conn.close()
    print("Connection closed successfully.")


if __name__ == "__main__":
    main()