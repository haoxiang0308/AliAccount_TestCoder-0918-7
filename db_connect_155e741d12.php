<?php
/**
 * MySQL Database Connection Script
 * This script demonstrates how to connect to a MySQL database using PHP
 */

// Database configuration
$host = 'localhost';        // Database host
$username = 'your_username'; // Database username
$password = 'your_password'; // Database password
$database = 'your_database'; // Database name
$port = 3306;              // Database port (default is 3306)

try {
    // Create a new PDO instance
    $pdo = new PDO("mysql:host=$host;port=$port;dbname=$database", $username, $password);
    
    // Set the PDO error mode to exception
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
    
    // Optional: Set character set to UTF-8
    $pdo->exec("SET CHARACTER SET utf8");
    
    echo "Connected successfully to MySQL database!\n";
    
    // You can perform database operations here
    // For example:
    // $stmt = $pdo->query("SELECT * FROM your_table LIMIT 10");
    // $results = $stmt->fetchAll(PDO::FETCH_ASSOC);
    
} catch(PDOException $e) {
    // Handle connection errors
    echo "Connection failed: " . $e->getMessage() . "\n";
    exit(1);
}

// Close the connection (optional as it's done automatically at script end)
// $pdo = null;
?>