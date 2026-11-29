
<?php

header('Content-Type: application/json');
header('Access-Control-Allow-Origin: *');
header('Access-Control-Allow-Methods: POST, OPTIONS');
header('Access-Control-Allow-Headers: Content-Type');

mysqli_report(MYSQLI_REPORT_OFF);

if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    exit;
}

require_once 'config.php';

$data = json_decode(file_get_contents("php://input"), true);

if (!$data) {
    echo json_encode([
        'success' => false,
        'message' => 'Invalid request'
    ]);
    exit;
}

$full_name = trim($data['full_name'] ?? '');
$email = trim($data['email'] ?? '');
$password = $data['password'] ?? '';

if ($full_name === '' || $email === '' || $password === '') {
    echo json_encode([
        'success' => false,
        'message' => 'All required fields are required'
    ]);
    exit;
}

if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
    echo json_encode([
        'success' => false,
        'message' => 'Invalid email address'
    ]);
    exit;
}

// Check email
$check = $conn->prepare(
    "SELECT user_id FROM users WHERE email = ?"
);

if (!$check) {
    echo json_encode([
        'success' => false,
        'message' => 'Database query error'
    ]);
    exit;
}

$check->bind_param("s", $email);
$check->execute();
$check->store_result();

if ($check->num_rows > 0) {
    $check->close();

    echo json_encode([
        'success' => false,
        'message' => 'Email already registered'
    ]);
    exit;
}

$check->close();

// Insert user
$stmt = $conn->prepare(
    "INSERT INTO users (full_name, email, mobile, password)
     VALUES (?, ?, NULL, ?)"
);

if (!$stmt) {
    echo json_encode([
        'success' => false,
        'message' => 'Database insert query error'
    ]);
    exit;
}

$stmt->bind_param(
    "sss",
    $full_name,
    $email,
    $password
);

if ($stmt->execute()) {
    echo json_encode([
        'success' => true,
        'message' => 'Registration successful',
        'user_id' => $stmt->insert_id
    ]);
} else {
    echo json_encode([
        'success' => false,
        'message' => 'Registration failed'
    ]);
}

$stmt->close();
$conn->close();

?>
