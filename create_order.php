
<?php

header("Content-Type: application/json");

require_once "config.php";

if ($_SERVER["REQUEST_METHOD"] !== "POST") {
    http_response_code(405);
    echo json_encode([
        "success" => false,
        "message" => "Only POST method allowed"
    ]);
    exit;
}

$data = json_decode(file_get_contents("php://input"), true);

$name = trim($data["name"] ?? "");
$email = trim($data["email"] ?? "");
$phone = preg_replace('/\D/', '', $data["phone"] ?? "");
$amount = $data["amount"] ?? 0;

// Validate details
if (
    $name === "" ||
    !filter_var($email, FILTER_VALIDATE_EMAIL) ||
    strlen($phone) != 10 ||
    !is_numeric($amount) ||
    $amount <= 0
) {
    http_response_code(400);
    echo json_encode([
        "success" => false,
        "message" => "Invalid customer details or amount"
    ]);
    exit;
}

// Generate unique Order ID
$orderId = "CK_" . time() . "_" . random_int(1000, 9999);

// Cashfree request
$payload = [
    "order_id" => $orderId,
    "order_amount" => round((float)$amount, 2),
    "order_currency" => "INR",
    "customer_details" => [
        "customer_id" => "CUST_" . $phone,
        "customer_name" => $name,
        "customer_email" => $email,
        "customer_phone" => $phone
    ]
];

$ch = curl_init(CASHFREE_BASE_URL . "/orders");

curl_setopt_array($ch, [
    CURLOPT_RETURNTRANSFER => true,
    CURLOPT_POST => true,
    CURLOPT_POSTFIELDS => json_encode($payload),
    CURLOPT_HTTPHEADER => [
        "Content-Type: application/json",
        "x-client-id: " . CASHFREE_APP_ID,
        "x-client-secret: " . CASHFREE_SECRET_KEY,
        "x-api-version: " . CASHFREE_API_VERSION
    ],
    CURLOPT_TIMEOUT => 30
]);

$response = curl_exec($ch);
$httpCode = curl_getinfo($ch, CURLINFO_HTTP_CODE);
$curlError = curl_error($ch);

curl_close($ch);

if ($response === false) {
    http_response_code(500);
    echo json_encode([
        "success" => false,
        "message" => "Connection error: " . $curlError
    ]);
    exit;
}

$result = json_decode($response, true);

// Check Cashfree response
if (
    $httpCode >= 200 &&
    $httpCode < 300 &&
    !empty($result["payment_session_id"])
) {
    echo json_encode([
        "success" => true,
        "order_id" => $result["order_id"],
        "payment_session_id" => $result["payment_session_id"],
        "order_status" => $result["order_status"]
    ]);
} else {
    http_response_code(400);
    echo json_encode([
        "success" => false,
        "message" => $result["message"] ?? "Cashfree order creation failed",
        "details" => $result
    ]);
}