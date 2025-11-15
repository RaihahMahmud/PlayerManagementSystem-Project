<?php
include 'config.php';

if (!isset($_SESSION['admin_id'])) {
    header("Location: ../frontend/index.html");
    exit();
}

if (isset($_POST['record'])) {
    $player_id = $_POST['player_id'];
    $match_id = $_POST['match_id'];
    $goal_scored = $_POST['goal_scored'];
    $time_played = $_POST['time_played'];
    $assist = $_POST['assist'];
    $shots_on_target = $_POST['shots_on_target'];

    $sql = "INSERT INTO PlayerPerformance (player_id, match_id, goal_scored, time_played, assist, shots_on_target) 
            VALUES (?, ?, ?, ?, ?, ?)";
    $stmt = $conn->prepare($sql);
    $stmt->bind_param("iiiiii", $player_id, $match_id, $goal_scored, $time_played, $assist, $shots_on_target);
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
                  <h2>Performance recorded successfully!</h2>
                  <a href="../frontend/dashboard.html" class="button">Back to Dashboard</a>
              </div>
          </body>
          </html>';
    exit();
}

if (isset($_GET['analyze'])) {
    $sql = "SELECT p.first_name, p.last_name, SUM(pr.goal_scored) as total_goals, SUM(pr.assist) as total_assists 
            FROM PlayerPerformance pr 
            JOIN Player pl ON pr.player_id = pl.player_id 
            JOIN Person p ON pl.person_id = p.person_id 
            GROUP BY pr.player_id, p.first_name, p.last_name";
    $result = $conn->query($sql);

    $performance = [];
    while ($row = $result->fetch_assoc()) {
        $performance[] = $row;
    }
    header('Content-Type: application/json');
    echo json_encode($performance);
    exit();
}

$conn->close();
?>