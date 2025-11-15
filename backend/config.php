<?php
// Database configuration
$host = 'localhost';
$db = 'playermanagementsystem';
$user = 'root'; // Default XAMPP user
$pass = '';    // Default XAMPP password (empty)

// Create connection
$conn = new mysqli($host, $user, $pass, $db);

// Check connection
if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}

// Start session for admin authentication
session_start();
?>