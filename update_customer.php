<?php
header("Content-Type: application/json; charset=UTF-8");
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: POST, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type");

if ($_SERVER["REQUEST_METHOD"] === "OPTIONS") {
    exit;
}

require_once "config.php";

function sendResponse($success, $message)
{
    echo json_encode([
        "success" => $success,
        "message" => $message
    ]);
    exit;
}

$data = json_decode(file_get_contents("php://input"), true);

$user_id = intval($data["user_id"] ?? 0);
$full_name = trim($data["full_name"] ?? "");

if ($user_id <= 0 || $full_name === "") {
    sendResponse(false, "Invalid customer data");
}

$stmt = $conn->prepare("UPDATE users SET full_name = ? WHERE user_id = ?");
$stmt->bind_param("si", $full_name, $user_id);

if ($stmt->execute()) {
    sendResponse(true, "Customer updated successfully");
} else {
    sendResponse(false, "Failed to update customer");
}
