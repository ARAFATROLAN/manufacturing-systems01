<?php
// filepath: c:\Users\Administrator\Desktop\manufacturing-systems01\backend\models\UserModel.php

class UserModel {
    private $mysqli;

    public function __construct() {
        $this->mysqli = new mysqli("localhost", "root", "", "manufacturing_db");
        if ($this->mysqli->connect_errno) {
            throw new Exception("Failed to connect to MySQL: " . $this->mysqli->connect_error);
        }
    }

    public function fetchAll() {
        $result = $this->mysqli->query("SELECT id, name, role, email FROM users");
        $users = [];
        while ($row = $result->fetch_assoc()) {
            $users[] = $row;
        }
        return $users;
    }

    public function insert($name, $role, $email, $password) {
        $stmt = $this->mysqli->prepare("INSERT INTO users (name, role, email, password) VALUES (?, ?, ?, ?)");
        $stmt->bind_param("ssss", $name, $role, $email, $password);
        return $stmt->execute();
    }

    // Add update and delete methods as needed

    public function __destruct() {
        $this->mysqli->close();
    }
}
?>