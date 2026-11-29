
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
    ], JSON_UNESCAPED_UNICODE);
    exit;
}

if ($_SERVER["REQUEST_METHOD"] !== "POST") {
    response(false, "Only POST method allowed");
}

// Required fields
$title = trim($_POST["title"] ?? "");
$description = trim($_POST["description"] ?? "");
$price = floatval($_POST["price"] ?? 0);
$discount = floatval($_POST["discount"] ?? 0);
$category = trim($_POST["category"] ?? "");
$tags = trim($_POST["tags"] ?? "");

// Validation
if ($title === "") {
    response(false, "Product name is required");
}

if ($price <= 0) {
    response(false, "Valid product price is required");
}

if ($category === "") {
    response(false, "Category is required");
}

if ($discount < 0 || $discount > 100) {
    response(false, "Discount must be between 0 and 100");
}

if (
    !isset($_FILES["main_image"]) ||
    $_FILES["main_image"]["error"] !== UPLOAD_ERR_OK
) {
    response(false, "Main image is required");
}

// Upload directory
$uploadDir = __DIR__ . "/uploads/products/";

if (!is_dir($uploadDir)) {
    if (!mkdir($uploadDir, 0777, true)) {
        response(false, "Unable to create upload folder");
    }
}

// Image upload function
function uploadImage($file, $uploadDir)
{
    if (!isset($file) || $file["error"] !== UPLOAD_ERR_OK) {
        return null;
    }

    $allowedTypes = [
        "image/jpeg" => "jpg",
        "image/png" => "png",
        "image/webp" => "webp"
    ];

    $mime = mime_content_type($file["tmp_name"]);

    if (!isset($allowedTypes[$mime])) {
        return null;
    }

    if ($file["size"] > 5 * 1024 * 1024) {
        return null;
    }

    $extension = $allowedTypes[$mime];
    $fileName = uniqid("product_", true) . "." . $extension;
    $destination = $uploadDir . $fileName;

    if (!move_uploaded_file($file["tmp_name"], $destination)) {
        return null;
    }

    return "uploads/products/" . $fileName;
}

// Upload main image
$mainImagePath = uploadImage($_FILES["main_image"], $uploadDir);

if ($mainImagePath === null) {
    response(false, "Main image upload failed. Use JPG, PNG or WEBP (max 5MB).");
}

// Additional images are uploaded, but products table stores only main image
$image2Path = null;
$image3Path = null;

if (
    isset($_FILES["image2"]) &&
    $_FILES["image2"]["error"] === UPLOAD_ERR_OK
) {
    $image2Path = uploadImage($_FILES["image2"], $uploadDir);
}

if (
    isset($_FILES["image3"]) &&
    $_FILES["image3"]["error"] === UPLOAD_ERR_OK
) {
    $image3Path = uploadImage($_FILES["image3"], $uploadDir);
}

// Calculate MRP from selling price and discount
$mrp = $price;

if ($discount > 0 && $discount < 100) {
    $mrp = $price / (1 - ($discount / 100));
}

// Store category name in subtitle because category ID mapping
// is not available yet.
$subtitle = $category;

// Tags stored in products.tag (varchar 50)
$tag = substr($tags, 0, 50);

// Category ID left NULL until actual category IDs are confirmed
$categoryId = null;

$sql = "INSERT INTO products
        (title, subtitle, description, price, mrp, size,
         stock, category_id, image_url, tag,
         rating, review_count, is_active)
        VALUES (?, ?, ?, ?, ?, '50ml', 100, ?, ?, ?, 0, 0, 1)";

$stmt = $conn->prepare($sql);

if (!$stmt) {
    response(false, "Database query preparation failed");
}

$stmt->bind_param(
    "sssddiss",
    $title,
    $subtitle,
    $description,
    $price,
    $mrp,
    $categoryId,
    $mainImagePath,
    $tag
);

if (!$stmt->execute()) {
    response(false, "Product save failed: " . $stmt->error);
}

$productId = $conn->insert_id;

response(true, "Product added successfully", [
    "product_id" => $productId,
    "title" => $title,
    "price" => $price,
    "mrp" => $mrp,
    "category" => $category,
    "image_url" => $mainImagePath,
    "image2" => $image2Path,
    "image3" => $image3Path
]);

?>
