<?php
/**
 * MySQL Database Connection Script
 * 
 * This script demonstrates how to connect to a MySQL database using PDO.
 * Replace the placeholder values with your actual database credentials.
 */

// Database configuration
$host = 'localhost';
$dbname = 'your_database_name';
$username = 'your_username';
$password = 'your_password';
$charset = 'utf8mb4';

// Data Source Name (DSN)
$dsn = "mysql:host=$host;dbname=$dbname;charset=$charset";

// PDO options for secure connection
$options = [
    PDO::ATTR_ERRMODE            => PDO::ERRMODE_EXCEPTION,
    PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
    PDO::ATTR_EMULATE_PREPARES   => false,
];

try {
    // Create a new PDO instance
    $pdo = new PDO($dsn, $username, $password, $options);
    
    // Connection successful
    echo "Connected successfully to the database: $dbname\n";
    
    // Example query (uncomment and modify as needed)
    // $stmt = $pdo->query("SELECT * FROM your_table");
    // while ($row = $stmt->fetch()) {
    //     print_r($row);
    // }
    
} catch (PDOException $e) {
    // Handle connection errors
    echo "Connection failed: " . $e->getMessage();
    exit(1);
}
?>
