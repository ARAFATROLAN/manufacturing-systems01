<?php
// filepath: c:\Users\Administrator\Desktop\manufacturing-systems01\backend\controllers\UserController.php

require_once __DIR__ . '/../models/UserModel.php';

class UserController {
    private $model;

    public function __construct() {
        $this->model = new UserModel();
    }

    public function getAllUsers() {
        return $this->model->fetchAll();
    }

    public function createUser($name, $role, $email, $password) {
        return $this->model->insert($name, $role, $email, $password);
    }

    // Add update and delete methods as needed
}
?>