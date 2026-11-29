
<?php
header('Content-Type: application/json');
header('Access-Control-Allow-Origin: *');

include 'config.php';

$admin_id = intval($_GET['admin_id'] ?? 0);

if ($admin_id <= 0) {
    echo json_encode([
        'success' => false,
        'message' => 'Invalid admin ID'
    ]);
    exit;
}

$stmt = $conn->prepare(
    "SELECT admin_id, admin_name, email, created_at, profile_image
     FROM admins
     WHERE admin_id = ?"
);

if (!$stmt) {
    echo json_encode([
        'success' => false,
        'message' => 'Database query failed'
    ]);
    exit;
}

$stmt->bind_param("i", $admin_id);
$stmt->execute();

$result = $stmt->get_result();
$admin = $result->fetch_assoc();

if ($admin) {
    echo json_encode([
        'success' => true,
        'message' => 'Profile loaded successfully',
        'data' => $admin
    ]);
} else {
    echo json_encode([
        'success' => false,
        'message' => 'Admin not found'
    ]);
}

$stmt->close();
$conn->close();
?>