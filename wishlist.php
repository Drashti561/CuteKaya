
<?php
header("Content-Type: application/json");
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: GET, POST, OPTIONS");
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
    ]);
    exit;
}

// ================= GET REQUEST =================
if ($_SERVER["REQUEST_METHOD"] === "GET") {

    $action = $_GET["action"] ?? "";
    $user_id = intval($_GET["user_id"] ?? 0);

    if ($user_id <= 0) {
        response(false, "Invalid user ID");
    }

    // ================= GET WISHLIST =================
    if ($action === "get") {

        $sql = "SELECT
                    p.product_id,
                    p.title,
                    p.subtitle,
                    p.price,
                    p.mrp,
                    p.size,
                    p.image_url,
                    p.tag,
                    p.description,
                    p.overview,
                    p.ingredients,
                    p.how_to_use,
                    p.highlights,
                    p.rating,
                    p.review_count,
                    p.is_vegan,
                    p.is_cruelty_free,
                    p.is_paraben_free
                FROM wishlist w
                INNER JOIN products p
                    ON w.product_id = p.product_id
                WHERE w.user_id = ?
                ORDER BY w.added_at DESC";

        $stmt = $conn->prepare($sql);

        if (!$stmt) {
            response(false, "Query preparation failed: " . $conn->error);
        }

        $stmt->bind_param("i", $user_id);

        if (!$stmt->execute()) {
            response(false, "Wishlist fetch failed");
        }

        $result = $stmt->get_result();
        $products = [];

        while ($row = $result->fetch_assoc()) {
            $products[] = $row;
        }

        response(true, "Wishlist fetched successfully", $products);
    }

    // ================= CHECK WISHLIST =================
    if ($action === "check") {

        $product_id = intval($_GET["product_id"] ?? 0);

        if ($product_id <= 0) {
            response(false, "Invalid product ID");
        }

        $sql = "SELECT id FROM wishlist
                WHERE user_id = ? AND product_id = ?";

        $stmt = $conn->prepare($sql);

        if (!$stmt) {
            response(false, "Query preparation failed: " . $conn->error);
        }

        $stmt->bind_param("ii", $user_id, $product_id);
        $stmt->execute();

        $result = $stmt->get_result();

        response(true, "Wishlist status checked", [
            "is_wishlisted" => ($result->num_rows > 0)
        ]);
    }

    response(false, "Invalid action");
}

// ================= POST REQUEST =================
if ($_SERVER["REQUEST_METHOD"] === "POST") {

    $data = json_decode(file_get_contents("php://input"), true);

    if (!is_array($data)) {
        response(false, "Invalid JSON data");
    }

    $action = $data["action"] ?? "";
    $user_id = intval($data["user_id"] ?? 0);
    $product_id = intval($data["product_id"] ?? 0);

    if ($user_id <= 0 || $product_id <= 0) {
        response(false, "Invalid user or product ID");
    }

    // ================= ADD WISHLIST =================
    if ($action === "add") {

        $sql = "INSERT IGNORE INTO wishlist (user_id, product_id)
                VALUES (?, ?)";

        $stmt = $conn->prepare($sql);

        if (!$stmt) {
            response(false, "Query preparation failed: " . $conn->error);
        }

        $stmt->bind_param("ii", $user_id, $product_id);

        if ($stmt->execute()) {
            response(true, "Product added to wishlist");
        }

        response(false, "Unable to add wishlist: " . $stmt->error);
    }

    // ================= REMOVE WISHLIST =================
    if ($action === "remove") {

        $sql = "DELETE FROM wishlist
                WHERE user_id = ? AND product_id = ?";

        $stmt = $conn->prepare($sql);

        if (!$stmt) {
            response(false, "Query preparation failed: " . $conn->error);
        }

        $stmt->bind_param("ii", $user_id, $product_id);

        if ($stmt->execute()) {
            response(true, "Product removed from wishlist");
        }

        response(false, "Unable to remove wishlist: " . $stmt->error);
    }

    response(false, "Invalid action");
}

response(false, "Invalid request");
?>
