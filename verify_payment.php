
<?php

header("Content-Type: application/json");

require_once "config.php";

if ($_SERVER["REQUEST_METHOD"] !== "GET") {
    http_response_code(405);
    echo json_encode([
        "success" => false,
        "message" => "Only GET method allowed"
    ]);
    exit;
}

$orderId = trim($_GET["order_id"] ?? "");

if ($orderId === "") {
    http_response_code(400);
    echo json_encode([
        "success" => false,
        "message" => "Order ID is required"
    ]);
    exit;
}

// Common Cashfree API request
function cashfreeGet($url)
{

    $ch = curl_init($url);

    curl_setopt_array($ch, [
        CURLOPT_RETURNTRANSFER => true,
        CURLOPT_HTTPGET => true,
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
        return [
            "http_code" => 500,
            "data" => ["message" => $curlError]
        ];
    }

    return [
        "http_code" => $httpCode,
        "data" => json_decode($response, true)
    ];
}

// STEP 1: Get Order Details
$orderUrl = CASHFREE_BASE_URL . "/orders/" . rawurlencode($orderId);

$orderResponse = cashfreeGet($orderUrl);

if (
    $orderResponse["http_code"] < 200 ||
    $orderResponse["http_code"] >= 300
) {
    http_response_code($orderResponse["http_code"]);

    echo json_encode([
        "success" => false,
        "message" => "Order details failed",
        "details" => $orderResponse["data"]
    ]);
    exit;
}

$orderData = $orderResponse["data"];

$orderStatus = $orderData["order_status"] ?? "UNKNOWN";

// STEP 2: Get Payment Details
$paymentUrl = CASHFREE_BASE_URL .
    "/orders/" . rawurlencode($orderId) . "/payments";

$paymentResponse = cashfreeGet($paymentUrl);

if (
    $paymentResponse["http_code"] < 200 ||
    $paymentResponse["http_code"] >= 300
) {
    http_response_code($paymentResponse["http_code"]);

    echo json_encode([
        "success" => false,
        "message" => "Payment details failed",
        "details" => $paymentResponse["data"]
    ]);
    exit;
}

$payments = $paymentResponse["data"];

// Check payment success
$paymentSuccess = ($orderStatus === "PAID");

if (is_array($payments)) {
    foreach ($payments as $payment) {
        if (($payment["payment_status"] ?? "") === "SUCCESS") {
            $paymentSuccess = true;
            break;
        }
    }
}

// Final response
echo json_encode([
    "success" => true,
    "order_id" => $orderId,
    "order_status" => $orderStatus,
    "payment_success" => $paymentSuccess,
    "payments" => $payments
]);

?>
