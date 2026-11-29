<?php

header("Content-Type: application/json; charset=UTF-8");
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: POST, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type");

if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    http_response_code(200);
    exit;
}

require_once 'db.php';

// JSON input
$data = json_decode(file_get_contents("php://input"), true);

if (!$data) {
    echo json_encode([
        "success" => false,
        "message" => "Invalid request data"
    ]);
    exit;
}

// Get values
$full_name = trim($data['full_name'] ?? '');
$email     = trim($data['email'] ?? '');
$mobile    = trim($data['mobile'] ?? '');
$password  = trim($data['password'] ?? '');

// Validation
if ($full_name == '' || $email == '' || $mobile == '' || $password == '') {
    echo json_encode([
        "success" => false,
        "message" => "All fields are required"
    ]);
    exit;
}

// Validate email
if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
    echo json_encode([
        "success" => false,
        "message" => "Invalid email address"
    ]);
    exit;
}

// Validate mobile number
if (!preg_match('/^[0-9]{10}$/', $mobile)) {
    echo json_encode([
        "success" => false,
        "message" => "Mobile number must be 10 digits"
    ]);
    exit;
}

// Validate password
if (strlen($password) < 6) {
    echo json_encode([
        "success" => false,
        "message" => "Password must be at least 6 characters"
    ]);
    exit;
}

// Check duplicate email or mobile
$check = $conn->prepare(
    "SELECT user_id FROM users WHERE email = ? OR mobile = ? LIMIT 1"
);

$check->bind_param("ss", $email, $mobile);
$check->execute();

$result = $check->get_result();

if ($result->num_rows > 0) {
    echo json_encode([
        "success" => false,
        "message" => "Email or mobile already exists"
    ]);
    exit;
}

// Insert customer
$stmt = $conn->prepare(
    "INSERT INTO users 
    (full_name, email, mobile, password, is_verified)
    VALUES (?, ?, ?, ?, 1)"
);

$stmt->bind_param(
    "ssss",
    $full_name,
    $email,
    $mobile,
    $password
);

if ($stmt->execute()) {

    echo json_encode([
        "success" => true,
        "message" => "Customer added successfully",
        "user_id" => $conn->insert_id
    ]);
} else {

    echo json_encode([
        "success" => false,
        "message" => "Failed to add customer"
    ]);
}

$stmt->close();
$check->close();
$conn->close();
