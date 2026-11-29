
<?php

header('Content-Type: application/json');
header('Access-Control-Allow-Origin: *');
header('Access-Control-Allow-Methods: POST, OPTIONS');
header('Access-Control-Allow-Headers: Content-Type');

if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    exit;
}

require_once 'config.php';

$data = json_decode(file_get_contents('php://input'), true);

if (!$data || !is_array($data)) {
    echo json_encode([
        'success' => false,
        'message' => 'Invalid request data'
    ]);
    exit;
}

// Order details
$user_id = intval($data['user_id'] ?? 0);
$address_id = intval($data['address_id'] ?? 0);

$delivery_method = $data['delivery_method'] ?? 'Standard Delivery';
$payment_method = $data['payment_method'] ?? '';

$subtotal = floatval($data['subtotal'] ?? 0);
$shipping = floatval($data['shipping'] ?? 0);
$tax = floatval($data['tax'] ?? 0);

$total_amount = floatval(
    $data['total_amount'] ?? $data['total'] ?? 0
);

$items = $data['items'] ?? [];

// Validation
if ($user_id <= 0 || $address_id <= 0 || empty($items)) {
    echo json_encode([
        'success' => false,
        'message' => 'User, address and products are required'
    ]);
    exit;
}

if ($payment_method === '') {
    echo json_encode([
        'success' => false,
        'message' => 'Payment method is required'
    ]);
    exit;
}

if ($subtotal < 0 || $shipping < 0 || $tax < 0 || $total_amount <= 0) {
    echo json_encode([
        'success' => false,
        'message' => 'Invalid order amount'
    ]);
    exit;
}

try {

    $conn->begin_transaction();

    // Generate unique order number
    $order_number = 'CK' . date('YmdHis') . rand(1000, 9999);

    $status = 'pending';

    // Insert into orders table
    $stmt = $conn->prepare("
        INSERT INTO orders (
            order_number,
            user_id,
            address_id,
            delivery_method,
            payment_method,
            subtotal,
            shipping,
            tax,
            total,
            order_status
        )
        VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
    ");

    $stmt->bind_param(
        "siissdddds",
        $order_number,
        $user_id,
        $address_id,
        $delivery_method,
        $payment_method,
        $subtotal,
        $shipping,
        $tax,
        $total_amount,
        $status
    );

    $stmt->execute();

    $order_id = $conn->insert_id;

    $stmt->close();

    // Prepare order_items insert
    $itemStmt = $conn->prepare("
        INSERT INTO order_items (
            order_id,
            product_id,
            product_title,
            product_image,
            price,
            quantity
        )
        VALUES (?, ?, ?, ?, ?, ?)
    ");

    // Fetch actual product details from products table
    $productStmt = $conn->prepare("
        SELECT title, image_url, price
        FROM products
        WHERE product_id = ?
        LIMIT 1
    ");

    foreach ($items as $item) {

        $product_id = intval($item['product_id'] ?? 0);
        $quantity = intval($item['quantity'] ?? 1);

        if ($product_id <= 0 || $quantity <= 0) {
            throw new Exception('Invalid product ID or quantity');
        }

        // Fetch real product information
        $productStmt->bind_param("i", $product_id);
        $productStmt->execute();

        $productResult = $productStmt->get_result();
        $product = $productResult->fetch_assoc();

        if (!$product) {
            throw new Exception(
                'Product not found. Product ID: ' . $product_id
            );
        }

        // Actual details from database
        $product_title = $product['title'];
        $product_image = $product['image_url'] ?? '';
        $price = floatval($product['price']);

        // Insert product into order_items
        $itemStmt->bind_param(
            "iissdi",
            $order_id,
            $product_id,
            $product_title,
            $product_image,
            $price,
            $quantity
        );

        $itemStmt->execute();
    }

    $productStmt->close();
    $itemStmt->close();

    // Commit everything
    $conn->commit();

    echo json_encode([
        'success' => true,
        'message' => 'Order placed successfully',
        'order_id' => $order_id,
        'order_number' => $order_number
    ]);
} catch (Throwable $e) {

    $conn->rollback();

    http_response_code(500);

    echo json_encode([
        'success' => false,
        'message' => $e->getMessage()
    ]);
}

$conn->close();

?>
