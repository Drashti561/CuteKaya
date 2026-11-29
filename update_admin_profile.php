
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

if ($_SERVER["REQUEST_METHOD"] !== "POST") {
    response(false, "Invalid request method");
}

$data = json_decode(file_get_contents("php://input"), true);

if (!$data) {
    response(false, "Invalid data");
}

$admin_id = (int)($data["admin_id"] ?? 0);
$admin_name = trim($data["admin_name"] ?? "");
$email = trim($data["email"] ?? "");

if ($admin_id <= 0) {
    response(false, "Invalid admin ID");
}

if ($admin_name === "" || $email === "") {
    response(false, "Name and email are required");
}

if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
    response(false, "Invalid email address");
}

$stmt = $conn->prepare(
    "UPDATE admins
     SET admin_name = ?, email = ?
     WHERE admin_id = ?"
);

$stmt->bind_param("ssi", $admin_name, $email, $admin_id);

if (!$stmt->execute()) {
    if ($conn->errno == 1062) {
        response(false, "Email already exists");
    }

    response(false, "Profile update failed: " . $stmt->error);
}

if ($stmt->affected_rows >= 0) {
    response(true, "Profile updated successfully");
}

response(false, "Profile update failed");

?>
