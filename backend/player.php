<?php
ob_start();
include 'config.php';

ini_set('display_errors', 0);
ini_set('log_errors', 1);
ini_set('error_log', 'D:/XAMPP DL/htdocs/PlayerManagementProj/backend/error.log');
error_reporting(E_ALL);

header('Content-Type: application/json');

file_put_contents('D:/XAMPP DL/htdocs/PlayerManagementProj/backend/debug.log', date('Y-m-d H:i:s') . " Request: " . $_SERVER['REQUEST_METHOD'] . " POST: " . print_r($_POST, true) . "\n", FILE_APPEND);

if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['add_player']) && $_POST['add_player'] == '1') {
    $first_name = isset($_POST['first_name']) && !empty(trim($_POST['first_name'])) ? trim($_POST['first_name']) : null;
    $last_name = isset($_POST['last_name']) && !empty(trim($_POST['last_name'])) ? trim($_POST['last_name']) : null;
    $email = isset($_POST['email']) && !empty(trim($_POST['email'])) ? trim($_POST['email']) : null;
    $contact_number = !empty(trim($_POST['contact_number'])) ? trim($_POST['contact_number']) : null;
    $address = isset($_POST['address']) && !empty(trim($_POST['address'])) ? trim($_POST['address']) : null;
    $player_age = isset($_POST['player_age']) && is_numeric($_POST['player_age']) ? (int)$_POST['player_age'] : null;
    $salary = isset($_POST['salary']) && is_numeric($_POST['salary']) ? (float)$_POST['salary'] : null;
    $role = isset($_POST['role']) && !empty(trim($_POST['role'])) ? trim($_POST['role']) : null;

    file_put_contents('D:/XAMPP DL/htdocs/PlayerManagementProj/backend/debug.log', date('Y-m-d H:i:s') . " Inputs: " . json_encode(compact('first_name', 'last_name', 'email', 'contact_number', 'address', 'player_age', 'salary', 'role')) . "\n", FILE_APPEND);

    if (!$first_name || !$last_name || !$email || !$address || !$player_age || !$salary || !$role) {
        $error = ['success' => false, 'error' => 'Missing or empty required fields'];
        file_put_contents('D:/XAMPP DL/htdocs/PlayerManagementProj/backend/debug.log', date('Y-m-d H:i:s') . " Error: " . json_encode($error) . "\n", FILE_APPEND);
        echo json_encode($error);
        ob_end_flush();
        exit;
    }

    $conn->begin_transaction();
    try {
        $stmt = $conn->prepare("INSERT INTO Person (first_name, last_name, contact_number, email, address) VALUES (?, ?, ?, ?, ?)");
        if (!$stmt) {
            throw new Exception('Prepare failed for Person: ' . $conn->error);
        }
        $stmt->bind_param("sssss", $first_name, $last_name, $contact_number, $email, $address);
        if (!$stmt->execute()) {
            throw new Exception('Execute failed for Person: ' . $stmt->error);
        }
        $person_id = $conn->insert_id;

        file_put_contents('D:/XAMPP DL/htdocs/PlayerManagementProj/backend/debug.log', date('Y-m-d H:i:s') . " Person inserted: person_id=$person_id\n", FILE_APPEND);

        $stmt = $conn->prepare("INSERT INTO Player (person_id, player_age, salary, role) VALUES (?, ?, ?, ?)");
        if (!$stmt) {
            throw new Exception('Prepare failed for Player: ' . $conn->error);
        }
        $stmt->bind_param("iids", $person_id, $player_age, $salary, $role);
        if (!$stmt->execute()) {
            throw new Exception('Execute failed for Player: ' . $stmt->error);
        }

        file_put_contents('D:/XAMPP DL/htdocs/PlayerManagementProj/backend/debug.log', date('Y-m-d H:i:s') . " Player inserted\n", FILE_APPEND);

        $conn->commit();
        $response = ['success' => true, 'message' => 'Player added successfully'];
        file_put_contents('D:/XAMPP DL/htdocs/PlayerManagementProj/backend/debug.log', date('Y-m-d H:i:s') . " Success: " . json_encode($response) . "\n", FILE_APPEND);
        echo json_encode($response);
    } catch (Exception $e) {
        $conn->rollback();
        $error = ['success' => false, 'error' => $e->getMessage()];
        file_put_contents('D:/XAMPP DL/htdocs/PlayerManagementProj/backend/debug.log', date('Y-m-d H:i:s') . " Exception: " . json_encode($error) . "\n", FILE_APPEND);
        echo json_encode($error);
    }
    if ($stmt) $stmt->close();
    $conn->close();
    ob_end_flush();
    exit;
}

if (isset($_GET['list']) && $_GET['list'] === 'true') {
    try {
        $stmt = $conn->prepare("
            SELECT CONCAT(p.first_name, ' ', p.last_name) AS name, 
                   p.email, p.contact_number, p.address, 
                   pl.player_age, pl.role, pl.salary 
            FROM Person p 
            JOIN Player pl ON p.person_id = pl.person_id
        ");
        if (!$stmt) {
            throw new Exception('Prepare failed: ' . $conn->error);
        }
        if (!$stmt->execute()) {
            throw new Exception('Execute failed: ' . $stmt->error);
        }
        $result = $stmt->get_result();
        $players = [];
        while ($row = $result->fetch_assoc()) {
            $players[] = $row;
        }
        file_put_contents('D:/XAMPP DL/htdocs/PlayerManagementProj/backend/debug.log', date('Y-m-d H:i:s') . " Players fetched: " . json_encode($players) . "\n", FILE_APPEND);
        echo json_encode($players);
        $stmt->close();
    } catch (Exception $e) {
        $error = ['error' => 'Failed to fetch players: ' . $e->getMessage()];
        file_put_contents('D:/XAMPP DL/htdocs/PlayerManagementProj/backend/debug.log', date('Y-m-d H:i:s') . " List Error: " . json_encode($error) . "\n", FILE_APPEND);
        echo json_encode($error);
    }
    $conn->close();
    ob_end_flush();
    exit;
}

$error = ['error' => 'Invalid request'];
file_put_contents('D:/XAMPP DL/htdocs/PlayerManagementProj/backend/debug.log', date('Y-m-d H:i:s') . " Invalid Request: " . json_encode($error) . "\n", FILE_APPEND);
echo json_encode($error);
ob_end_flush();
exit;
?>