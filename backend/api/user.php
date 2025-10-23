<?php
// filepath: C:\wamp64\www\manufacturing-systems01\backend\api\users.php

header('Content-Type: application/json');
$mysqli = new mysqli("localhost", "root", "", "manufacturing_db"); // Change DB name if needed

if ($mysqli->connect_errno) {
    echo json_encode(["error" => "Failed to connect to MySQL"]);
    exit();
}

switch ($_SERVER['REQUEST_METHOD']) {
    case 'GET':
        $result = $mysqli->query("SELECT id, name, role, email FROM users");
        $users = [];
        while ($row = $result->fetch_assoc()) {
            $users[] = $row;
        }
        echo json_encode($users);
        break;
    // Add POST, PUT, DELETE logic here for full CRUD
    default:
        echo json_encode(["error" => "Unsupported request"]);
}
$mysqli->close();
?>