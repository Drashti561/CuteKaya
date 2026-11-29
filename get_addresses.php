
<?php
include 'config.php';

header('Content-Type: application/json; charset=utf-8');

$user_id = isset($_GET['user_id']) ? intval($_GET['user_id']) : 0;

if ($user_id <= 0) {
    echo json_encode([
        'success' => false,
        'message' => 'Invalid user ID'
    ]);
    exit;
}

$sql = "SELECT
            address_id,
            user_id,
            title,
            full_address,
            city,
            state,
            pincode,
            phone,
            is_default,
            created_at
        FROM addresses
        WHERE user_id = ?
        ORDER BY is_default DESC, address_id DESC";

$stmt = $conn->prepare($sql);

if (!$stmt) {
    echo json_encode([
        'success' => false,
        'message' => 'Query preparation failed'
    ]);
    exit;
}

$stmt->bind_param("i", $user_id);
$stmt->execute();

$result = $stmt->get_result();

$addresses = [];

while ($row = $result->fetch_assoc()) {
    $addresses[] = $row;
}

echo json_encode([
    'success' => true,
    'addresses' => $addresses
]);

$stmt->close();
$conn->close();
?>
