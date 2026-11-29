
<?php

header("Content-Type: application/json; charset=UTF-8");
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: GET, OPTIONS");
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

if ($_SERVER["REQUEST_METHOD"] !== "GET") {
    response(false, "Only GET method allowed");
}

// Product ID (optional)
$id = isset($_GET["id"]) ? intval($_GET["id"]) : 0;

// Category ID (optional)
$category_id = isset($_GET["category_id"])
    ? intval($_GET["category_id"])
    : 0;

// Collection ID (optional)
$collection_id = isset($_GET["collection_id"])
    ? intval($_GET["collection_id"])
    : 0;

// Search (optional)
$search = isset($_GET["search"])
    ? trim($_GET["search"])
    : "";

// Product fields
$fields = "
    product_id,
    title,
    subtitle,
    description,
    price,
    mrp,
    size,
    stock,
    category_id,
    collection_id,
    image_url,
    tag,
    rating,
    review_count,
    overview,
    ingredients,
    how_to_use,
    highlights,
    is_vegan,
    is_cruelty_free,
    is_paraben_free,
    is_active,
    created_at
";

// =====================================
// SINGLE PRODUCT
// =====================================
if ($id > 0) {

    $sql = "SELECT $fields
            FROM products
            WHERE product_id = ?
            AND is_active = 1
            LIMIT 1";

    $stmt = $conn->prepare($sql);

    if (!$stmt) {
        response(false, "Query preparation failed");
    }

    $stmt->bind_param("i", $id);
    $stmt->execute();

    $result = $stmt->get_result();

    if ($result->num_rows === 0) {
        response(false, "Product not found");
    }

    $product = $result->fetch_assoc();

    // Convert highlights JSON into array
    if (!empty($product["highlights"])) {
        $decoded = json_decode($product["highlights"], true);

        if (json_last_error() === JSON_ERROR_NONE) {
            $product["highlights"] = $decoded;
        }
    } else {
        $product["highlights"] = [];
    }

    response(true, "Product fetched successfully", $product);
}

// =====================================
// PRODUCT LIST
// =====================================
$sql = "SELECT $fields
        FROM products
        WHERE is_active = 1";

$types = "";
$params = [];

// Category filter
if ($category_id > 0) {
    $sql .= " AND category_id = ?";
    $types .= "i";
    $params[] = $category_id;
}

// Collection filter
if ($collection_id > 0) {
    $sql .= " AND collection_id = ?";
    $types .= "i";
    $params[] = $collection_id;
}

// Search filter
if ($search !== "") {
    $sql .= " AND (title LIKE ? OR subtitle LIKE ? OR description LIKE ?)";
    $types .= "sss";

    $searchTerm = "%" . $search . "%";

    $params[] = $searchTerm;
    $params[] = $searchTerm;
    $params[] = $searchTerm;
}

$sql .= " ORDER BY product_id DESC";

$stmt = $conn->prepare($sql);

if (!$stmt) {
    response(false, "Query preparation failed");
}

// Bind parameters dynamically
if (!empty($params)) {
    $stmt->bind_param($types, ...$params);
}

$stmt->execute();

$result = $stmt->get_result();

$products = [];

while ($row = $result->fetch_assoc()) {

    // Convert highlights JSON into array
    if (!empty($row["highlights"])) {
        $decoded = json_decode($row["highlights"], true);

        if (json_last_error() === JSON_ERROR_NONE) {
            $row["highlights"] = $decoded;
        }
    } else {
        $row["highlights"] = [];
    }

    $products[] = $row;
}

response(true, "Products fetched successfully", $products);

?>
