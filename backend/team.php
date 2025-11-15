<?php
include 'config.php';

if (!isset($_SESSION['admin_id'])) {
    header("Location: ../frontend/index.html");
    exit();
}

if (isset($_POST['create'])) {
    $team_name = $_POST['team_name'];
    $match_id = $_POST['match_id'];
    $team_captain_id = $_POST['team_captain_id'];

    $sql = "INSERT INTO Team (team_name, match_id, team_captain_id) VALUES (?, ?, ?)";
    $stmt = $conn->prepare($sql);
    $stmt->bind_param("sii", $team_name, $match_id, $team_captain_id);
    if (!$stmt->execute()) {
        die("Execute failed: " . $stmt->error);
    }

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
                  <h2>Team created successfully!</h2>
                  <a href="../frontend/dashboard.html" class="button">Back to Dashboard</a>
              </div>
          </body>
          </html>';
    exit();
}

if (isset($_GET['list'])) {
    $sql = "SELECT t.team_name, p.first_name, p.last_name 
            FROM Team t 
            JOIN Player pl ON t.team_captain_id = pl.player_id 
            JOIN Person p ON pl.person_id = p.person_id";
    $result = $conn->query($sql);
    if (!$result) {
        die("Query failed: " . $conn->error);
    }

    $teams = [];
    while ($row = $result->fetch_assoc()) {
        $teams[] = $row;
    }
    header('Content-Type: application/json');
    echo json_encode($teams);
    exit();
}

if (isset($_GET['team_id'])) {
    $team_id = $_GET['team_id'];
    $sql = "SELECT team_name FROM Team WHERE team_id = ?";
    $stmt = $conn->prepare($sql);
    $stmt->bind_param("i", $team_id);
    $stmt->execute();
    $result = $stmt->get_result();
    $team = $result->fetch_assoc();
    header('Content-Type: application/json');
    echo json_encode($team ?: ['team_name' => 'Unknown Team']);
    exit();
}

$conn->close();
?>