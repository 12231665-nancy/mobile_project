<?php
include 'config.php';

if (isset($_GET['user_id'])) {
    $user_id = $_GET['user_id'];

    $stmt = $conn->prepare("SELECT * FROM orders WHERE user_id = ? ORDER BY created_at DESC");
    $stmt->bind_param("i", $user_id);
    $stmt->execute();
    $result = $stmt->get_result();

    $orders = [];

    while ($row = $result->fetch_assoc()) {
        $order_id = $row['id'];
        
        // Fetch items for this order
        $items_stmt = $conn->prepare("SELECT oi.*, f.name FROM order_items oi JOIN foods f ON oi.food_id = f.id WHERE oi.order_id = ?");
        $items_stmt->bind_param("i", $order_id);
        $items_stmt->execute();
        $items_result = $items_stmt->get_result();
        
        $items = [];
        while ($item_row = $items_result->fetch_assoc()) {
            $items[] = $item_row;
        }
        
        $row['items'] = $items;
        $orders[] = $row;
    }

    echo json_encode(["status" => "success", "orders" => $orders]);
} else {
    echo json_encode(["status" => "error", "message" => "User ID required"]);
}

$conn->close();
