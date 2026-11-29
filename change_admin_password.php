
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

if (!is_array($data)) {
    response(false, "Invalid data");
}

$admin_id = (int)($data["admin_id"] ?? 0);
$current_password = $data["current_password"] ?? "";
$new_password = $data["new_password"] ?? "";
$confirm_password = $data["confirm_password"] ?? "";

if ($admin_id <= 0) {
    response(false, "Invalid admin ID");
}

if ($current_password === "" || $new_password === "" || $confirm_password === "") {
    response(false, "All password fields are required");
}

if (strlen($new_password) < 8) {
    response(false, "Password must be at least 8 characters");
}

if ($new_password !== $confirm_password) {
    response(false, "New passwords do not match");
}

if ($current_password === $new_password) {
    response(false, "New password must be different from current password");
}

// Fetch current password
$stmt = $conn->prepare(
    "SELECT password FROM admins WHERE admin_id = ? LIMIT 1"
);

$stmt->bind_param("i", $admin_id);
$stmt->execute();

$result = $stmt->get_result();

if ($result->num_rows === 0) {
    response(false, "Admin account not found");
}

$row = $result->fetch_assoc();
$stored_password = $row["password"];

// Verify current password
if (
    !password_verify($current_password, $stored_password)
    && $current_password !== $stored_password
) {
    response(false, "Current password is incorrect");
}

// Securely hash new password
$hashed_password = password_hash($new_password, PASSWORD_DEFAULT);

// Update password
$update = $conn->prepare(
    "UPDATE admins SET password = ? WHERE admin_id = ?"
);

$update->bind_param("si", $hashed_password, $admin_id);

if (!$update->execute()) {
    response(false, "Password update failed");
}

response(true, "Password updated successfully");

?>
