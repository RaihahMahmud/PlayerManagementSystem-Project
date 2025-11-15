<?php
include 'config.php'; // Adjust path if needed (e.g., '../backend/config.php')

// Test query to check database connection
$sql = "SHOW TABLES";
$result = $conn->query($sql);

if ($result) {
    echo "Connection successful! Tables in playermanagementSystem:<br>";
    while ($row = $result->fetch_array()) {
        echo $row[0] . "<br>";
    }
} else {
    echo "Query failed: " . $conn->error;
}

$conn->close();
?>