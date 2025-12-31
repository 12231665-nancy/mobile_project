<?php
include 'config.php';

$username = $_POST['username'];
$password = $_POST['password'];

if (!$username || !$password) {
    echo json_encode(["status" => "error", "message" => "Username and password required"]);
    exit();
}

$stmt = $conn->prepare("SELECT id, username, email, password FROM users WHERE username = ?");
$stmt->bind_param("s", $username);
$stmt->execute();
$result = $stmt->get_result();

if ($result->num_rows > 0) {
    $row = $result->fetch_assoc();
   
    if ($password === $row['password']) {
        echo json_encode([
            "status" => "success",
            "message" => "Login successful",
            "user_id" => $row['id'],
            "name" => $row['username'],
            "email" => $row['email']
        ]);
    } else {
        echo json_encode(["status" => "error", "message" => "Invalid password"]);
    }
} else {
    echo json_encode(["status" => "error", "message" => "User not found"]);
}

$conn->close();
