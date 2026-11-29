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
    echo json_encode(["success" => $success, "message" => $message, "data" => $data], JSON_UNESCAPED_UNICODE);
    exit;
}
if ($_SERVER["REQUEST_METHOD"] !== "POST") response(false, "Only POST method allowed");
$data = json_decode(file_get_contents("php://input"), true);
if (!is_array($data)) response(false, "Invalid request data");
$action = $data["action"] ?? "";
$product_id = intval($data["product_id"] ?? 0);
if ($product_id <= 0) response(false, "Invalid product ID");

if ($action === "view") {
    $stmt = $conn->prepare("SELECT product_id,title,subtitle,description,price,mrp,size,stock,category_id,collection_id,image_url,tag,rating,review_count,overview,ingredients,how_to_use,highlights,is_vegan,is_cruelty_free,is_paraben_free,is_active,created_at FROM products WHERE product_id=? LIMIT 1");
    if (!$stmt) response(false, "Query preparation failed");
    $stmt->bind_param("i", $product_id);
    if (!$stmt->execute()) response(false, "Product fetch failed");
    $result = $stmt->get_result();
    $product = $result->fetch_assoc();
    if (!$product) response(false, "Product not found");
    if (!empty($product["highlights"])) {
        $decoded = json_decode($product["highlights"], true);
        if (json_last_error() === JSON_ERROR_NONE) $product["highlights"] = $decoded;
    } else {
        $product["highlights"] = [];
    }
    response(true, "Product fetched successfully", $product);
}

if ($action === "edit") {
    $title = trim($data["title"] ?? "");
    $description = trim($data["description"] ?? "");
    $price = floatval($data["price"] ?? 0);
    $stock = intval($data["stock"] ?? 0);
    $image_url = trim($data["image_url"] ?? "");
    if ($title === "") response(false, "Product title required");
    if ($price <= 0) response(false, "Invalid product price");
    if ($stock < 0) response(false, "Stock cannot be negative");
    $stmt = $conn->prepare("UPDATE products SET title=?,description=?,price=?,stock=?,image_url=? WHERE product_id=? AND is_active=1");
    if (!$stmt) response(false, "Query preparation failed");
    $stmt->bind_param("ssdisi", $title, $description, $price, $stock, $image_url, $product_id);
    if ($stmt->execute()) response(true, "Product updated successfully");
    response(false, "Product update failed");
}

if ($action === "delete") {
    $stmt = $conn->prepare("UPDATE products SET is_active=0 WHERE product_id=? AND is_active=1");
    if (!$stmt) response(false, "Query preparation failed");
    $stmt->bind_param("i", $product_id);
    if (!$stmt->execute()) response(false, "Product delete failed");
    if ($stmt->affected_rows > 0) response(true, "Product deleted successfully");
    response(false, "Product not found or already deleted");
}
response(false, "Invalid action");
