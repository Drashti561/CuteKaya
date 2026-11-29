
<?php
header("Content-Type: application/json; charset=UTF-8");
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: GET, POST, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type");

if ($_SERVER["REQUEST_METHOD"] === "OPTIONS") {
    exit;
}

require_once "config.php";

function sendResponse($success, $message, $data = null)
{
    echo json_encode([
        "success" => $success,
        "message" => $message,
        "data" => $data
    ], JSON_UNESCAPED_UNICODE);
    exit;
}

// GET - FETCH CUSTOMERS
if ($_SERVER["REQUEST_METHOD"] === "GET") {

    $sql = "SELECT user_id, full_name, email, mobile, created_at
            FROM users
            ORDER BY user_id DESC";

    $result = $conn->query($sql);

    if (!$result) {
        sendResponse(false, "Customer fetch failed");
    }

    $customers = [];

    while ($row = $result->fetch_assoc()) {

        $name = $row["full_name"] ?? "";

        $initials = "";
        $words = preg_split('/\s+/', trim($name));

        foreach ($words as $word) {
            if ($word !== "") {
                $initials .= strtoupper(substr($word, 0, 1));
            }

            if (strlen($initials) >= 2) {
                break;
            }
        }

        $customers[] = [
            "user_id" => (int)$row["user_id"],
            "name" => $name,
            "initials" => $initials,
            "email" => $row["email"] ?? "",
            "mobile" => $row["mobile"] ?? "",
            "tier" => "BRONZE TIER",
            "totalSpent" => "₹0.00",
            "lastOrder" => "—",
            "created_at" => $row["created_at"]
        ];
    }

    sendResponse(true, "Customers fetched successfully", $customers);
}

// POST - UPDATE OR DELETE CUSTOMER
if ($_SERVER["REQUEST_METHOD"] === "POST") {

    $input = json_decode(file_get_contents("php://input"), true);

    if (!is_array($input)) {
        sendResponse(false, "Invalid request data");
    }

    $action = $input["action"] ?? "";
    $user_id = intval($input["user_id"] ?? 0);

    if ($user_id <= 0) {
        sendResponse(false, "Invalid customer ID");
    }

    // UPDATE CUSTOMER
    if ($action === "update") {

        $name = trim($input["full_name"] ?? "");

        if ($name === "") {
            sendResponse(false, "Customer name is required");
        }

        $stmt = $conn->prepare(
            "UPDATE users SET full_name = ? WHERE user_id = ?"
        );

        if (!$stmt) {
            sendResponse(false, "Update query preparation failed");
        }

        $stmt->bind_param("si", $name, $user_id);

        if (!$stmt->execute()) {
            sendResponse(false, "Customer update failed");
        }

        sendResponse(true, "Customer updated successfully");
    }

    // DELETE CUSTOMER
    if ($action === "delete") {

        $stmt = $conn->prepare(
            "DELETE FROM users WHERE user_id = ?"
        );

        if (!$stmt) {
            sendResponse(false, "Delete query preparation failed");
        }

        $stmt->bind_param("i", $user_id);

        if (!$stmt->execute()) {
            sendResponse(false, "Customer delete failed. Customer may have related records.");
        }

        if ($stmt->affected_rows === 0) {
            sendResponse(false, "Customer not found");
        }

        sendResponse(true, "Customer deleted successfully");
    }

    sendResponse(false, "Invalid action");
}

sendResponse(false, "Method not allowed");
?>
