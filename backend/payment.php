<?php
include 'config.php';

if (!isset($_SESSION['admin_id'])) {
    header("Location: ../frontend/index.html");
    exit();
}

if (isset($_POST['record'])) {
    $player_id = $_POST['player_id'];
    $payment_date = $_POST['payment_date'];
    $bonus = $_POST['bonus'];

    $sql = "INSERT INTO Payment (player_id, payment_date, bonus) VALUES (?, ?, ?)";
    $stmt = $conn->prepare($sql);
    $stmt->bind_param("isd", $player_id, $payment_date, $bonus);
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
                  <h2>Payment recorded successfully!</h2>
                  <a href="../frontend/dashboard.html" class="button">Back to Dashboard</a>
              </div>
          </body>
          </html>';
    exit();
}

if (isset($_GET['list'])) {
    $sql = "SELECT p.first_name, p.last_name, py.payment_date, py.bonus 
            FROM Payment py 
            JOIN Player pl ON py.player_id = pl.player_id 
            JOIN Person p ON pl.person_id = p.person_id";
    $result = $conn->query($sql);

    $payments = [];
    while ($row = $result->fetch_assoc()) {
        $payments[] = $row;
    }
    header('Content-Type: application/json');
    echo json_encode($payments);
    exit();
}

$conn->close();
?>