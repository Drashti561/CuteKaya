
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
        'message' => 'Invalid request'
    ]);
    exit;
}

// Order details
$user_id = intval($data['user_id'] ?? 0);
$address_id = intval($data['address_id'] ?? 0);

$order_number = trim($data['order_number'] ?? '');
$delivery_method = trim($data['delivery_method'] ?? 'Standard Delivery');
$payment_method = trim($data['payment_method'] ?? '');

$subtotal = floatval($data['subtotal'] ?? 0);
$shipping = floatval($data['shipping'] ?? 0);
$tax = floatval($data['tax'] ?? 0);
$total_amount = floatval($data['total_amount'] ?? $data['total'] ?? 0);

$items = $data['items'] ?? [];

// Validation
if (
    $user_id <= 0 ||
    $address_id <= 0 ||
    $order_number == '' ||
    empty($items)
) {
    echo json_encode([
        'success' => false,
        'message' => 'Missing order information'
    ]);
    exit;
}

if ($payment_method == '') {
    echo json_encode([
        'success' => false,
        'message' => 'Payment method required'
    ]);
    exit;
}

// Verify address belongs to user
$stmt = $conn->prepare(
    "SELECT address_id
     FROM addresses
     WHERE address_id = ? AND user_id = ?"
);

$stmt->bind_param("ii", $address_id, $user_id);
$stmt->execute();

$result = $stmt->get_result();

if ($result->num_rows == 0) {
    echo json_encode([
        'success' => false,
        'message' => 'Invalid address'
    ]);
    exit;
}

$stmt->close();

try {

    $conn->begin_transaction();

    // Check duplicate order
    $stmt = $conn->prepare(
        "SELECT order_id
         FROM orders
         WHERE order_number = ? AND user_id = ?"
    );

    $stmt->bind_param("si", $order_number, $user_id);
    $stmt->execute();

    $result = $stmt->get_result();

    if ($result->num_rows > 0) {

        $existing = $result->fetch_assoc();

        $conn->rollback();

        echo json_encode([
            'success' => true,
            'message' => 'Order already exists',
            'order_id' => intval($existing['order_id']),
            'order_number' => $order_number
        ]);

        $stmt->close();
        $conn->close();
        exit;
    }

    $stmt->close();

    // Order status
    $status = ($payment_method == 'Cash on Delivery')
        ? 'pending'
        : 'paid';

    // Insert order using actual database columns
    $stmt = $conn->prepare(
        "INSERT INTO orders (
            order_number,
            user_id,
            address_id,
            delivery_method,
            payment_method,
            subtotal,
            shipping,
            tax,
            total,
            order_status,
            created_at,
            updated_at
        )
        VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, NOW(), NOW())"
    );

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

    // Insert order items
    $item_stmt = $conn->prepare(
        "INSERT INTO order_items (
            order_id,
            product_id,
            product_title,
            product_image,
            price,
            quantity
        )
        VALUES (?, ?, ?, ?, ?, ?)"
    );

    // Fetch actual product details
    $product_stmt = $conn->prepare(
        "SELECT title, image_url, price
         FROM products
         WHERE product_id = ?
         LIMIT 1"
    );

    foreach ($items as $item) {

        $product_id = intval($item['product_id'] ?? 0);
        $quantity = intval($item['quantity'] ?? 1);

        if ($product_id <= 0 || $quantity <= 0) {
            throw new Exception('Invalid product ID or quantity');
        }

        // Get product from database
        $product_stmt->bind_param("i", $product_id);
        $product_stmt->execute();

        $product_result = $product_stmt->get_result();
        $product = $product_result->fetch_assoc();

        if (!$product) {
            throw new Exception(
                'Product not found: ' . $product_id
            );
        }

        // Actual product information
        $product_title = $product['title'];
        $product_image = $product['image_url'] ?? '';
        $price = floatval($product['price']);

        // Insert item
        $item_stmt->bind_param(
            "iissdi",
            $order_id,
            $product_id,
            $product_title,
            $product_image,
            $price,
            $quantity
        );

        $item_stmt->execute();
    }

    $product_stmt->close();
    $item_stmt->close();

    // Save order and products
    $conn->commit();

    echo json_encode([
        'success' => true,
        'message' => 'Order saved successfully',
        'order_id' => $order_id,
        'order_number' => $order_number,
        'status' => $status
    ]);
} catch (Throwable $e) {

    $conn->rollback();

    http_response_code(500);

    echo json_encode([
        'success' => false,
        'message' => 'Order save failed',
        'error' => $e->getMessage()
    ]);
}

$conn->close();

?>
