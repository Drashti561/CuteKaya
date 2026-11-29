
<?php
header("Content-Type: application/json");
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: POST, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type");

include 'config.php';

$data = json_decode(file_get_contents("php://input"), true);

if (
    !isset($data['user_id']) ||
    !isset($data['product_id']) ||
    !isset($data['rating'])
) {
    echo json_encode([
        "success" => false,
        "message" => "Required fields are missing"
    ]);
    exit;
}

$user_id = intval($data['user_id']);
$product_id = intval($data['product_id']);
$rating = intval($data['rating']);
$title = trim($data['title'] ?? '');
$comment = trim($data['comment'] ?? '');

if ($rating < 1 || $rating > 5) {
    echo json_encode([
        "success" => false,
        "message" => "Rating must be between 1 and 5"
    ]);
    exit;
}

if ($comment == '') {
    echo json_encode([
        "success" => false,
        "message" => "Please write your review"
    ]);
    exit;
}

$sql = "INSERT INTO reviews
        (product_id, user_id, rating, title, comment)
        VALUES (?, ?, ?, ?, ?)";

$stmt = $conn->prepare($sql);

if (!$stmt) {
    echo json_encode([
        "success" => false,
        "message" => "Database query failed"
    ]);
    exit;
}

$stmt->bind_param(
    "iiiss",
    $product_id,
    $user_id,
    $rating,
    $title,
    $comment
);

if ($stmt->execute()) {
    echo json_encode([
        "success" => true,
        "message" => "Review submitted successfully",
        "review_id" => $conn->insert_id
    ]);
} else {
    echo json_encode([
        "success" => false,
        "message" => "Review could not be submitted"
    ]);
}

$stmt->close();
$conn->close();
?>
