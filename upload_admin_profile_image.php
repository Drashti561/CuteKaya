<?php
header('Content-Type: application/json');
header('Access-Control-Allow-Origin: *');
header('Access-Control-Allow-Methods: POST, OPTIONS');
header('Access-Control-Allow-Headers: Content-Type');

if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    exit;
}

include 'db.php';

$admin_id = intval($_POST['admin_id'] ?? 0);

if ($admin_id <= 0 || !isset($_FILES['profile_image'])) {
    echo json_encode([
        'success' => false,
        'message' => 'Admin ID and image are required'
    ]);
    exit;
}

$file = $_FILES['profile_image'];

if ($file['error'] !== UPLOAD_ERR_OK) {
    echo json_encode([
        'success' => false,
        'message' => 'Upload error'
    ]);
    exit;
}

if ($file['size'] > 5 * 1024 * 1024) {
    echo json_encode([
        'success' => false,
        'message' => 'Image must be under 5 MB'
    ]);
    exit;
}

$allowedMime = [
    'image/jpeg',
    'image/png',
    'image/webp'
];

$mime = mime_content_type($file['tmp_name']);

if (!in_array($mime, $allowedMime)) {
    echo json_encode([
        'success' => false,
        'message' => 'Only JPG, PNG and WEBP images are allowed'
    ]);
    exit;
}

$extensionMap = [
    'image/jpeg' => 'jpg',
    'image/png' => 'png',
    'image/webp' => 'webp'
];

$extension = $extensionMap[$mime];

$folder = __DIR__ . '/uploads/admin_profiles/';

if (!is_dir($folder)) {
    mkdir($folder, 0777, true);
}

$fileName = 'admin_' . $admin_id . '_' . time() . '.' . $extension;

$fullPath = $folder . $fileName;

if (!move_uploaded_file($file['tmp_name'], $fullPath)) {
    echo json_encode([
        'success' => false,
        'message' => 'Failed to save image'
    ]);
    exit;
}

$imagePath = 'uploads/admin_profiles/' . $fileName;

// Update admin profile image in database
$stmt = $conn->prepare(
    "UPDATE admins SET profile_image = ? WHERE admin_id = ?"
);

$stmt->bind_param("si", $imagePath, $admin_id);

if ($stmt->execute()) {
    echo json_encode([
        'success' => true,
        'message' => 'Profile photo updated successfully',
        'image' => $imagePath
    ]);
} else {
    echo json_encode([
        'success' => false,
        'message' => 'Database update failed'
    ]);
}

$stmt->close();
$conn->close();
