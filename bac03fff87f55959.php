<?php
/**
 * MySQL Database Connection Script
 * This script demonstrates how to connect to a MySQL database using PDO
 */

// Database configuration
$host = 'localhost'; // Change this to your MySQL host
$dbname = 'your_database_name'; // Change this to your database name
$username = 'your_username'; // Change this to your MySQL username
$password = 'your_password'; // Change this to your MySQL password

try {
    // Create a PDO connection
    $dsn = "mysql:host=$host;dbname=$dbname;charset=utf8mb4";
    $pdo = new PDO($dsn, $username, $password, [
        PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
        PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
        PDO::ATTR_EMULATE_PREPARES => false,
    ]);
    
    echo "Connected to the database successfully!\n";
    
    // Example: Perform a simple query
    $stmt = $pdo->query("SELECT VERSION() as version");
    $result = $stmt->fetch();
    echo "MySQL Version: " . $result['version'] . "\n";
    
} catch (PDOException $e) {
    // Handle connection errors
    echo "Connection failed: " . $e->getMessage() . "\n";
    exit(1);
}

// Close the connection
$pdo = null;
echo "Connection closed.\n";
?>