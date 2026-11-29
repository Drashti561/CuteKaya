
<?php

header("Content-Type: application/json; charset=UTF-8");
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: POST, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type");

if ($_SERVER["REQUEST_METHOD"] === "OPTIONS") {
    exit;
}

require_once "config.php";

function response($success, $message, $data = null)
{
    echo json_encode([
        "success" => $success,
        "message" => $message,
        "data" => $data
    ]);
    exit;
}

$data = json_decode(file_get_contents("php://input"), true);

if (!$data) {
    response(false, "Invalid request");
}

$title = trim($data["title"] ?? "");
$body = trim($data["message"] ?? "");
$audience = trim($data["audience"] ?? "All Users");
$delivery = trim($data["delivery_type"] ?? "Send Now");
$scheduled_at = $data["scheduled_at"] ?? null;

if ($title === "" || $body === "") {
    response(false, "Title and message are required");
}

// Notification type
$type = "promo";
$icon = "notifications";

// For now, scheduled notifications are stored,
// but automatic scheduled delivery is not implemented.
if ($delivery === "Schedule Date" && empty($scheduled_at)) {
    response(false, "Schedule date is required");
}

// Existing notifications table columns:
// id, user_id, title, body, icon, image_url,
// type, is_read, created_at

// All Users = insert one notification per registered user
if ($audience === "All Users") {

    $stmt = $conn->prepare(
        "INSERT INTO notifications
        (user_id, title, body, icon, image_url, type, is_read)
        SELECT user_id, ?, ?, ?, NULL, ?, 0
        FROM users"
    );

    if (!$stmt) {
        response(false, "Database prepare failed");
    }

    $stmt->bind_param(
        "ssss",
        $title,
        $body,
        $icon,
        $type
    );

    if (!$stmt->execute()) {
        response(false, "Failed to send notification");
    }

    $count = $stmt->affected_rows;

    response(true, "Notification saved for all users", [
        "audience" => $audience,
        "total_users" => $count,
        "type" => $type
    ]);
}

// Other audiences cannot be filtered safely until their criteria
// are defined and supported by the database.
response(false, "This audience is not configured yet");

?>
