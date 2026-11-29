
<?php
header("Content-Type: application/json");
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: POST, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type");

if ($_SERVER["REQUEST_METHOD"] === "OPTIONS") {
    exit;
}

require_once "config.php";

$data = json_decode(file_get_contents("php://input"), true);

$user_id = intval($data["user_id"] ?? 0);
$full_name = trim($data["full_name"] ?? "");
$email = trim($data["email"] ?? "");
$mobile = trim($data["mobile"] ?? "");
$dob = trim($data["dob"] ?? "");

if ($user_id <= 0 || $full_name === "" || $email === "") {
    echo json_encode([
        "success" => false,
        "message" => "Required profile details are missing"
    ]);
    exit;
}

if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
    echo json_encode([
        "success" => false,
        "message" => "Invalid email address"
    ]);
    exit;
}

$dob = ($dob === "") ? null : $dob;

$stmt = $conn->prepare(
    "UPDATE users
     SET full_name = ?,
         email = ?,
         mobile = ?,
         dob = ?
     WHERE user_id = ?"
);

if (!$stmt) {
    echo json_encode([
        "success" => false,
        "message" => "Database query failed"
    ]);
    exit;
}

$stmt->bind_param(
    "ssssi",
    $full_name,
    $email,
    $mobile,
    $dob,
    $user_id
);

if ($stmt->execute()) {
    echo json_encode([
        "success" => true,
        "message" => "Profile updated successfully"
    ]);
} else {
    echo json_encode([
        "success" => false,
        "message" => "Profile update failed"
    ]);
}

$stmt->close();
$conn->close();
?>
