
<?php

header("Content-Type: application/json");
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: GET, POST, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type");

if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    exit;
}

require_once "config.php";

try {

    // ===============================
    // TOTAL CUSTOMERS
    // ===============================
    $customerQuery = $conn->query("
        SELECT COUNT(*) AS total_customers
        FROM users
    ");

    $totalCustomers = (int)$customerQuery->fetch_assoc()['total_customers'];


    // ===============================
    // NEW CUSTOMERS TODAY
    // ===============================
    $todayQuery = $conn->query("
        SELECT COUNT(*) AS new_customers_today
        FROM users
        WHERE DATE(created_at) = CURDATE()
    ");

    $newCustomersToday = (int)$todayQuery->fetch_assoc()['new_customers_today'];


    // ===============================
    // TOTAL ORDERS
    // ===============================
    $orderCountQuery = $conn->query("
        SELECT COUNT(*) AS total_orders
        FROM orders
    ");

    $totalOrders = (int)$orderCountQuery->fetch_assoc()['total_orders'];


    // ===============================
    // PENDING ORDERS
    // ===============================
    $pendingQuery = $conn->query("
        SELECT COUNT(*) AS pending_orders
        FROM orders
        WHERE LOWER(order_status) = 'pending'
    ");

    $pendingOrders = (int)$pendingQuery->fetch_assoc()['pending_orders'];


    // ===============================
    // TOTAL REVENUE
    // ===============================
    $revenueQuery = $conn->query("
        SELECT COALESCE(SUM(total), 0) AS total_revenue
        FROM orders
        WHERE LOWER(order_status) IN ('paid', 'shipped', 'delivered')
    ");

    $totalRevenue = (float)$revenueQuery->fetch_assoc()['total_revenue'];


    // ===============================
    // RECENT ORDERS
    // ===============================
    $recentOrders = [];

    $ordersQuery = $conn->query("
        SELECT
            order_id,
            order_number,
            user_id,
            total,
            order_status,
            created_at
        FROM orders
        ORDER BY order_id DESC
        LIMIT 5
    ");

    while ($order = $ordersQuery->fetch_assoc()) {

        $orderId = (int)$order['order_id'];

        // Default values
        $productTitle = 'Product';
        $productImage = '';

        // Fetch product from order_items and products
        $itemQuery = $conn->prepare("
            SELECT
                COALESCE(NULLIF(oi.product_title, ''), p.title) AS product_title,
                COALESCE(NULLIF(oi.product_image, ''), p.image_url) AS product_image
            FROM order_items oi
            LEFT JOIN products p
                ON p.product_id = oi.product_id
            WHERE oi.order_id = ?
            ORDER BY oi.id ASC
            LIMIT 1
        ");

        $itemQuery->bind_param("i", $orderId);
        $itemQuery->execute();

        $itemResult = $itemQuery->get_result();

        if ($item = $itemResult->fetch_assoc()) {

            if (!empty($item['product_title'])) {
                $productTitle = $item['product_title'];
            }

            if (!empty($item['product_image'])) {
                $productImage = $item['product_image'];
            }
        }

        $itemQuery->close();

        // Add order details
        $recentOrders[] = [
            'order_id'       => $orderId,
            'order_number'   => $order['order_number'],
            'product_title'  => $productTitle,
            'product_image'  => $productImage,
            'total'          => (float)$order['total'],
            'order_status'   => $order['order_status'],
            'created_at'     => $order['created_at']
        ];
    }


    // ===============================
    // FINAL RESPONSE
    // ===============================
    echo json_encode([
        'success' => true,
        'message' => 'Dashboard data loaded successfully',
        'data' => [
            'total_revenue'       => $totalRevenue,
            'total_orders'        => $totalOrders,
            'pending_orders'      => $pendingOrders,
            'total_customers'     => $totalCustomers,
            'new_customers_today' => $newCustomersToday,
            'recent_orders'       => $recentOrders
        ]
    ], JSON_UNESCAPED_SLASHES);
} catch (Throwable $e) {

    http_response_code(500);

    echo json_encode([
        'success' => false,
        'message' => 'Dashboard error: ' . $e->getMessage()
    ]);
}

$conn->close();

?>
