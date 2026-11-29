<?php

header("Content-Type: application/json; charset=UTF-8");
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: GET, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type");

if ($_SERVER["REQUEST_METHOD"] === "OPTIONS") {
    exit;
}

require_once "config.php";

function response($success, $message, $data = [])
{
    echo json_encode([
        "success" => $success,
        "message" => $message,
        "data" => $data
    ]);
    exit;
}

try {

    // DATABASE QUERY - RENAMED COLUMN SUPPORT
    $sql = "
        SELECT 
            o.order_id AS id,
            o.order_number,
            o.user_id,
            u.full_name,
            u.email,
            o.subtotal,
            o.shipping,
            o.tax,
            o.total,
            o.payment_method,
            o.delivery_method,
            o.order_status AS status,
            o.created_at

        FROM orders o

        LEFT JOIN users u 
            ON o.user_id = u.user_id

        ORDER BY o.created_at DESC
    ";

    $result = $conn->query($sql);

    $orders = [];

    while ($row = $result->fetch_assoc()) {

        $status = strtolower(trim($row["status"] ?? "pending"));

        if ($status === "paid") {
            $displayStatus = "PROCESSING";
        } else {
            $displayStatus = strtoupper($status);
        }

        $orders[] = [
            "id" => (int)$row["id"],
            "order_number" => $row["order_number"],
            "user_id" => (int)$row["user_id"],
            "customer_name" => $row["full_name"] ?? "Unknown Customer",
            "email" => $row["email"] ?? "",
            "subtotal" => (float)$row["subtotal"],
            "shipping" => (float)$row["shipping"],
            "tax" => (float)$row["tax"],
            "total_amount" => (float)$row["total"],
            "payment_method" => $row["payment_method"],
            "delivery_method" => $row["delivery_method"],
            "status" => $status,
            "display_status" => $displayStatus,
            "created_at" => $row["created_at"]
        ];
    }

    response(true, "Orders fetched successfully", $orders);
} catch (Throwable $e) {

    response(
        false,
        "Orders fetch failed",
        [
            "error" => $e->getMessage()
        ]
    );
}
