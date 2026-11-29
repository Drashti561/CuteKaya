
<?php
header('Content-Type: application/json');
header('Access-Control-Allow-Origin: *');
header('Access-Control-Allow-Methods: POST, OPTIONS');
header('Access-Control-Allow-Headers: Content-Type');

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

$user_id = intval($data['user_id'] ?? 0);
$title = trim($data['title'] ?? '');
$full_address = trim($data['full_address'] ?? '');
$city = trim($data['city'] ?? '');
$state = trim($data['state'] ?? '');
$pincode = trim($data['pincode'] ?? '');
$phone = trim($data['phone'] ?? '');
$is_default = intval($data['is_default'] ?? 0);

if (
    $user_id <= 0 ||
    $title === '' ||
    $full_address === '' ||
    $city === '' ||
    $state === '' ||
    $pincode === '' ||
    $phone === ''
) {
    echo json_encode([
        'success' => false,
        'message' => 'Please fill all address details'
    ]);
    exit;
}

$stmt = $conn->prepare(
    "INSERT INTO addresses
    (user_id, title, full_address, city, state, pincode, phone, is_default)
    VALUES (?, ?, ?, ?, ?, ?, ?, ?)"
);

if (!$stmt) {
    echo json_encode([
        'success' => false,
        'message' => 'Database query error'
    ]);
    exit;
}

$stmt->bind_param(
    "issssssi",
    $user_id,
    $title,
    $full_address,
    $city,
    $state,
    $pincode,
    $phone,
    $is_default
);

if ($stmt->execute()) {
    echo json_encode([
        'success' => true,
        'message' => 'Address added successfully',
        'address_id' => $stmt->insert_id
    ]);
} else {
    echo json_encode([
        'success' => false,
        'message' => 'Unable to save address'
    ]);
}

$stmt->close();
$conn->close();
?>
