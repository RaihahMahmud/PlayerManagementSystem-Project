<?php
include 'config.php';

if (isset($_POST['record_score'])) {
  
    header('Content-Type: application/json');
    echo json_encode(['success' => true]);
    exit();
}

if (isset($_POST['record_score'])) {
    $match_id = $_POST['match_id'];
    $team_id = $_POST['team_id'];
    $player_id = $_POST['player_id'];
    $opponent_name = $_POST['opponent_name'];
    $team_score = $_POST['team_score'];
    $opponent_score = $_POST['opponent_score'];

    $sql = "INSERT INTO score (match_id, team_id, player_id, opponent_name, team_score, opponent_score) VALUES (?, ?, ?, ?, ?, ?)";
    $stmt = $conn->prepare($sql);
    if (!$stmt) {
        die("Prepare failed: " . $conn->error);
    }
    $stmt->bind_param("iiisii", $match_id, $team_id, $player_id, $opponent_name, $team_score, $opponent_score);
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
                  <h2>Score recorded successfully!</h2>
                  <a href="../frontend/dashboard.html" class="button">Back to Dashboard</a>
              </div>
          </body>
          </html>';
    exit();
}

if (isset($_GET['list_scores'])) {
    $sql = "SELECT s.match_id, s.opponent_name, s.team_score, s.opponent_score, t.team_name, m.match_date, m.match_location 
            FROM score s 
            JOIN Team t ON s.team_id = t.team_id 
            JOIN match_table m ON s.match_id = m.match_id";
    $result = $conn->query($sql);
    if (!$result) {
        die("Query failed: " . $conn->error);
    }

    $scores = [];
    while ($row = $result->fetch_assoc()) {
        $scores[] = $row;
    }
    header('Content-Type: application/json');
    echo json_encode($scores);
    exit();
}

$conn->close();
?>