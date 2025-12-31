<?php
// Database connection configuration
$servername = "localhost";
$username = "root";
$password = "";
$dbname = "food_delivery_db";

// Create connection
$conn = new mysqli($servername, $username, $password, $dbname);

// Check connection
if ($conn->connect_error) {
    die(json_encode(["status" => "error", "message" => "Connection failed: " . $conn->connect_error]));
}

// Set charset to utf8mb4 for proper character handling
$conn->set_charset("utf8mb4");
