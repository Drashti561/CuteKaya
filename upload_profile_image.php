
<?php
header("Content-Type: application/json");
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: POST, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type");

if ($_SERVER["REQUEST_METHOD"] === "OPTIONS") {
    exit;
}

require_once "config.php";

$user_id = intval($_POST["user_id"] ?? 0);

if ($user_id <= 0 || !isset($_FILES["profile_image"])) {
    echo json_encode([
        "success" => false,
        "message" => "User ID and profile image required"
    ]);
    exit;
}

$file = $_FILES["profile_image"];

if ($file["error"] !== UPLOAD_ERR_OK) {
    echo json_encode([
        "success" => false,
        "message" => "Image upload error"
    ]);
    exit;
}

// Maximum 5 MB
if ($file["size"] > 5 * 1024 * 1024) {
    echo json_encode([
        "success" => false,
        "message" => "Image must be less than 5 MB"
    ]);
    exit;
}

// Validate image
$imageInfo = getimagesize($file["tmp_name"]);

if ($imageInfo === false) {
    echo json_encode([
        "success" => false,
        "message" => "Invalid image file"
    ]);
    exit;
}

$allowedTypes = [
    IMAGETYPE_JPEG => "jpg",
    IMAGETYPE_PNG => "png",
    IMAGETYPE_WEBP => "webp"
];

$imageType = $imageInfo[2];

if (!isset($allowedTypes[$imageType])) {
    echo json_encode([
        "success" => false,
        "message" => "Only JPG, PNG and WEBP images allowed"
    ]);
    exit;
}

// Check user
$check = $conn->prepare(
    "SELECT user_id FROM users WHERE user_id = ? LIMIT 1"
);

$check->bind_param("i", $user_id);
$check->execute();

$result = $check->get_result();

if ($result->num_rows === 0) {
    echo json_encode([
        "success" => false,
        "message" => "User not found"
    ]);
    exit;
}

$check->close();

// Create folder if not exists
$uploadDir = __DIR__ . "/uploads/profile/";

if (!is_dir($uploadDir)) {
    mkdir($uploadDir, 0777, true);
}

// Generate safe filename
$extension = $allowedTypes[$imageType];

$fileName = "user_" . $user_id . "_" . time() . "." . $extension;

$destination = $uploadDir . $fileName;

if (!move_uploaded_file($file["tmp_name"], $destination)) {
    echo json_encode([
        "success" => false,
        "message" => "Unable to save image"
    ]);
    exit;
}

// Database path
$imagePath = "uploads/profile/" . $fileName;

$stmt = $conn->prepare(
    "UPDATE users
     SET profile_image = ?
     WHERE user_id = ?"
);

$stmt->bind_param("si", $imagePath, $user_id);

if ($stmt->execute()) {
    echo json_encode([
        "success" => true,
        "message" => "Profile image updated successfully",
        "image_path" => $imagePath
    ]);
} else {
    echo json_encode([
        "success" => false,
        "message" => "Database image update failed"
    ]);
}

$stmt->close();
$conn->close();
?>
