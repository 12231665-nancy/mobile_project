<?php
include 'config.php';

// Get JSON input
$json = file_get_contents('php://input');
$data = json_decode($json, true);

if (isset($data['user_id']) && isset($data['total']) && isset($data['items'])) {
    $user_id = $data['user_id'];
    $total = $data['total'];
    $items = $data['items'];
    $address = isset($data['address']) ? $data['address'] : '';
    $phone = isset($data['phone']) ? $data['phone'] : '';

    $stmt = $conn->prepare("INSERT INTO orders (user_id, total_amount, address, phone, status, created_at) VALUES (?, ?, ?, ?, 'Pending', NOW())");
    if (!$stmt) {
        die(json_encode(["status" => "error", "message" => "Database error (Orders): " . $conn->error]));
    }
    $stmt->bind_param("idss", $user_id, $total, $address, $phone);

    if ($stmt->execute()) {
        $order_id = $stmt->insert_id;

        foreach ($items as $item) {
            $food_id = $item['id'];
            $quantity = $item['quantity'];
            $price = $item['price'];

            $item_stmt = $conn->prepare("INSERT INTO order_items (order_id, food_id, quantity, price) VALUES (?, ?, ?, ?)");
            if (!$item_stmt) {
                die(json_encode(["status" => "error", "message" => "Database error (Order Items): " . $conn->error]));
            }
            $item_stmt->bind_param("iiid", $order_id, $food_id, $quantity, $price);
            $item_stmt->execute();
        }

        echo json_encode(["status" => "success", "message" => "Order placed successfully", "order_id" => $order_id]);
    } else {
        echo json_encode(["status" => "error", "message" => "Failed to place order"]);
    }
} else {
    echo json_encode(["status" => "error", "message" => "Invalid data"]);
}
$conn->close();

