<?php
header("Content-Type: application/json");
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: POST, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type");

if ($_SERVER["REQUEST_METHOD"] === "OPTIONS") {
    exit;
}

require_once "config.php";

$data = json_decode(file_get_contents("php://input"), true);

$code = strtoupper(trim($data["coupon_code"] ?? ""));
$subtotal = floatval($data["subtotal"] ?? 0);

if ($code === "" || $subtotal <= 0) {
    echo json_encode([
        "success" => false,
        "message" => "Please enter a valid coupon code."
    ]);
    exit;
}

$stmt = $conn->prepare("
    SELECT *
    FROM coupons
    WHERE coupon_code = ?
    LIMIT 1
");

$stmt->bind_param("s", $code);
$stmt->execute();

$result = $stmt->get_result();
$coupon = $result->fetch_assoc();
$stmt->close();

if (!$coupon) {
    echo json_encode([
        "success" => false,
        "message" => "Invalid coupon code."
    ]);
    exit;
}

if ((int)$coupon["is_active"] !== 1) {
    echo json_encode([
        "success" => false,
        "message" => "This coupon is no longer active."
    ]);
    exit;
}

$now = date("Y-m-d H:i:s");

if (!empty($coupon["start_date"]) && $now < $coupon["start_date"]) {
    echo json_encode([
        "success" => false,
        "message" => "This coupon is not available yet."
    ]);
    exit;
}

if (!empty($coupon["expiry_date"]) && $now > $coupon["expiry_date"]) {
    echo json_encode([
        "success" => false,
        "message" => "This coupon has expired."
    ]);
    exit;
}

$minimum = floatval($coupon["min_order_amount"]);

if ($subtotal < $minimum) {
    echo json_encode([
        "success" => false,
        "message" => "Minimum order amount is ₹" . number_format($minimum, 2)
    ]);
    exit;
}

$discount = 0;

if ($coupon["discount_type"] === "percentage") {
    $discount = $subtotal * floatval($coupon["discount_value"]) / 100;

    if ($coupon["max_discount"] !== null && floatval($coupon["max_discount"]) > 0) {
        $discount = min($discount, floatval($coupon["max_discount"]));
    }
} else {
    $discount = floatval($coupon["discount_value"]);
}

$discount = min($discount, $subtotal);
$discount = round($discount, 2);

echo json_encode([
    "success" => true,
    "message" => "Coupon applied successfully!",
    "coupon_code" => $coupon["coupon_code"],
    "discount" => $discount,
    "discount_type" => $coupon["discount_type"],
    "discount_value" => floatval($coupon["discount_value"])
]);
