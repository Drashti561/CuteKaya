<?php
header("Content-Type: application/json; charset=UTF-8");
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: GET, POST, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type");

if ($_SERVER["REQUEST_METHOD"] === "OPTIONS") {
    exit;
}

require_once "config.php";

function sendResponse($success, $message, $data = null)
{
    echo json_encode([
        "success" => $success,
        "message" => $message,
        "data" => $data
    ]);
    exit;
}

$sql = "SELECT user_id, full_name, email, mobile, created_at
        FROM users
        ORDER BY user_id DESC";

$result = $conn->query($sql);

if (!$result) {
    sendResponse(false, "Failed to fetch customers");
}

$customers = [];

while ($row = $result->fetch_assoc()) {
    $customers[] = $row;
}

sendResponse(true, "Customers fetched successfully", $customers);
