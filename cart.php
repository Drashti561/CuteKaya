
<?php
header("Content-Type: application/json");
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: GET, POST, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type");

if ($_SERVER["REQUEST_METHOD"] === "OPTIONS") {
    exit;
}

require_once "config.php";

$action = $_GET["action"] ?? "";
$data = json_decode(file_get_contents("php://input"), true) ?? [];

if ($action === "add") {

    $user_id = intval($data["user_id"] ?? 0);
    $product_id = intval($data["product_id"] ?? 0);
    $quantity = max(1, intval($data["quantity"] ?? 1));

    $product_name = $data["product_name"] ?? "";
    $product_image = $data["product_image"] ?? "";
    $price = floatval(preg_replace('/[^0-9.]/', '', $data["price"] ?? "0"));

    if ($user_id <= 0 || $product_id <= 0) {
        echo json_encode([
            "success" => false,
            "message" => "Invalid user or product ID"
        ]);
        exit;
    }

    $check = $conn->prepare(
        "SELECT cart_id, quantity FROM cart
         WHERE user_id = ? AND product_id = ?"
    );

    $check->bind_param("ii", $user_id, $product_id);
    $check->execute();
    $result = $check->get_result();

    if ($result->num_rows > 0) {

        $row = $result->fetch_assoc();
        $cart_id = intval($row["cart_id"]);
        $new_quantity = intval($row["quantity"]) + $quantity;

        $update = $conn->prepare(
            "UPDATE cart
             SET quantity = ?,
                 product_name = ?,
                 product_image = ?,
                 price = ?
             WHERE cart_id = ? AND user_id = ?"
        );

        $update->bind_param(
            "issdii",
            $new_quantity,
            $product_name,
            $product_image,
            $price,
            $cart_id,
            $user_id
        );

        $success = $update->execute();
    } else {

        $insert = $conn->prepare(
            "INSERT INTO cart
            (user_id, product_id, quantity,
             product_name, product_image, price)
            VALUES (?, ?, ?, ?, ?, ?)"
        );

        $insert->bind_param(
            "iiissd",
            $user_id,
            $product_id,
            $quantity,
            $product_name,
            $product_image,
            $price
        );

        $success = $insert->execute();
    }

    echo json_encode([
        "success" => $success,
        "message" => $success
            ? "Product added to cart"
            : "Unable to add product"
    ]);
    exit;
}

if ($action === "get") {

    $user_id = intval($_GET["user_id"] ?? 0);

    if ($user_id <= 0) {
        echo json_encode([
            "success" => false,
            "message" => "Invalid user ID"
        ]);
        exit;
    }

    $stmt = $conn->prepare(
        "SELECT cart_id, user_id, product_id, quantity,
                product_name AS title,
                product_image AS image,
                price
         FROM cart
         WHERE user_id = ?
         ORDER BY cart_id DESC"
    );

    $stmt->bind_param("i", $user_id);
    $stmt->execute();

    $result = $stmt->get_result();
    $items = [];

    while ($row = $result->fetch_assoc()) {
        $items[] = $row;
    }

    echo json_encode([
        "success" => true,
        "items" => $items
    ]);
    exit;
}

if ($action === "remove") {

    $user_id = intval($data["user_id"] ?? 0);
    $product_id = intval($data["product_id"] ?? 0);

    if ($user_id <= 0 || $product_id <= 0) {
        echo json_encode([
            "success" => false,
            "message" => "Invalid ID"
        ]);
        exit;
    }

    $stmt = $conn->prepare(
        "DELETE FROM cart
         WHERE user_id = ? AND product_id = ?"
    );

    $stmt->bind_param("ii", $user_id, $product_id);
    $success = $stmt->execute();

    echo json_encode([
        "success" => $success,
        "message" => $success
            ? "Product removed"
            : "Remove failed"
    ]);
    exit;
}

echo json_encode([
    "success" => false,
    "message" => "Invalid action"
]);
?>
