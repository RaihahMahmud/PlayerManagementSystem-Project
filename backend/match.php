<?php
include 'config.php';

if (!isset($_SESSION['admin_id'])) {
    header("Location: ../frontend/index.html");
    exit();
}

if (isset($_POST['schedule'])) {
    $match_date = $_POST['match_date'];
    $match_location = $_POST['match_location'];
    $match_status = $_POST['match_status'];

    $sql = "INSERT INTO match_table (match_date, match_location, match_status) VALUES (?, ?, ?)";
    $stmt = $conn->prepare($sql);
    $stmt->bind_param("sss", $match_date, $match_location, $match_status);
    $stmt->execute();

    echo '<!DOCTYPE html>
          <html lang="en">
          <head>
              <meta charset="UTF-8">
              <meta name="viewport" content="width=device-width, initial-scale=1.0">
              <title>Success</title>
              <link rel="stylesheet" href="../frontend/style.css">
          </head>
          <body>
              <div class="container">
                  <h2>Match scheduled successfully!</h2>
                  <a href="../frontend/dashboard.html" class="button">Back to Dashboard</a>
              </div>
          </body>
          </html>';
    exit();
}

if (isset($_GET['list'])) {
    $sql = "SELECT match_id, match_date, match_location, match_status FROM match_table";
    $result = $conn->query($sql);

    $matches = [];
    while ($row = $result->fetch_assoc()) {
        $matches[] = $row;
    }
    header('Content-Type: application/json');
    echo json_encode($matches);
    exit();
}

$conn->close();
?>