
<?php

header("Content-Type: application/json; charset=UTF-8");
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

// =============================================
// GET : FETCH ACTIVE COUPONS
// =============================================
if ($_SERVER["REQUEST_METHOD"] === "GET") {

    $sql = "SELECT
                coupon_id,
                coupon_code,
                discount_type,
                discount_value,
                min_order_amount,
                max_discount,
                start_date,
                expiry_date,
                is_active,
                created_at
            FROM coupons
            WHERE is_active = 1
            AND (start_date IS NULL OR start_date <= NOW())
            AND (expiry_date IS NULL OR expiry_date >= NOW())
            ORDER BY created_at DESC";

    $result = $conn->query($sql);

    if (!$result) {
        response(false, "Failed to fetch coupons");
    }

    $rewards = [];

    while ($row = $result->fetch_assoc()) {

        $row["coupon_id"] = (int)$row["coupon_id"];
        $row["discount_value"] = (float)$row["discount_value"];
        $row["min_order_amount"] = (float)$row["min_order_amount"];

        $row["max_discount"] = $row["max_discount"] !== null
            ? (float)$row["max_discount"]
            : null;

        $rewards[] = $row;
    }

    echo json_encode([
        "success" => true,
        "total_rewards" => count($rewards),
        "rewards" => $rewards
    ]);

    $conn->close();
    exit;
}

// =============================================
// POST : ADD NEW COUPON
// =============================================
if ($_SERVER["REQUEST_METHOD"] === "POST") {

    $data = json_decode(file_get_contents("php://input"), true);

    if (!$data) {
        response(false, "Invalid JSON data");
    }

    $coupon_code = strtoupper(trim($data["coupon_code"] ?? ""));
    $discount_type = trim($data["discount_type"] ?? "");
    $discount_value = $data["discount_value"] ?? null;
    $min_order_amount = $data["min_order_amount"] ?? 0;
    $max_discount = $data["max_discount"] ?? null;
    $start_date = $data["start_date"] ?? null;
    $expiry_date = $data["expiry_date"] ?? null;
    $is_active = isset($data["is_active"])
        ? (int)$data["is_active"]
        : 1;

    // Validation
    if ($coupon_code === "") {
        response(false, "Coupon code is required");
    }

    if (!preg_match('/^[A-Z0-9_-]+$/', $coupon_code)) {
        response(false, "Coupon code can contain only letters, numbers, underscore and hyphen");
    }

    if ($discount_type === "") {
        response(false, "Discount type is required");
    }

    if (!is_numeric($discount_value) || $discount_value <= 0) {
        response(false, "Invalid discount value");
    }

    if (!is_numeric($min_order_amount) || $min_order_amount < 0) {
        response(false, "Invalid minimum order amount");
    }

    if ($max_discount !== null && $max_discount !== "") {
        if (!is_numeric($max_discount) || $max_discount < 0) {
            response(false, "Invalid maximum discount");
        }
        $max_discount = (float)$max_discount;
    } else {
        $max_discount = null;
    }

    if ($start_date === "") {
        $start_date = null;
    }

    if ($expiry_date === "") {
        $expiry_date = null;
    }

    if ($is_active !== 0 && $is_active !== 1) {
        response(false, "Invalid coupon status");
    }

    // Check date format
    if ($start_date !== null) {
        $date = date_create($start_date);
        if (!$date) {
            response(false, "Invalid start date");
        }
    }

    if ($expiry_date !== null) {
        $date = date_create($expiry_date);
        if (!$date) {
            response(false, "Invalid expiry date");
        }
    }

    // Check start date and expiry date
    if ($start_date !== null && $expiry_date !== null) {
        if (strtotime($expiry_date) < strtotime($start_date)) {
            response(false, "Expiry date must be after start date");
        }
    }

    // Check duplicate coupon code
    $check = $conn->prepare(
        "SELECT coupon_id FROM coupons WHERE coupon_code = ? LIMIT 1"
    );

    if (!$check) {
        response(false, "Failed to check coupon code");
    }

    $check->bind_param("s", $coupon_code);
    $check->execute();

    $checkResult = $check->get_result();

    if ($checkResult->num_rows > 0) {
        response(false, "Coupon code already exists");
    }

    $check->close();

    // Insert coupon
    $stmt = $conn->prepare(
        "INSERT INTO coupons (
            coupon_code,
            discount_type,
            discount_value,
            min_order_amount,
            max_discount,
            start_date,
            expiry_date,
            is_active
        ) VALUES (?, ?, ?, ?, ?, ?, ?, ?)"
    );

    if (!$stmt) {
        response(false, "Failed to prepare coupon insert");
    }

    $discount_value = (float)$discount_value;
    $min_order_amount = (float)$min_order_amount;

    $stmt->bind_param(
        "ssddsssi",
        $coupon_code,
        $discount_type,
        $discount_value,
        $min_order_amount,
        $max_discount,
        $start_date,
        $expiry_date,
        $is_active
    );

    if ($stmt->execute()) {

        $new_coupon_id = $stmt->insert_id;

        response(true, "Coupon added successfully", [
            "coupon_id" => $new_coupon_id,
            "coupon_code" => $coupon_code
        ]);
    } else {
        response(false, "Failed to add coupon");
    }

    $stmt->close();
    $conn->close();
    exit;
}

// =============================================
// INVALID REQUEST
// =============================================
response(false, "Invalid request method");

?>
