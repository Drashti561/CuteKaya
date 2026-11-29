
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
    ], JSON_UNESCAPED_UNICODE);
    exit;
}

// ==================================================
// GET : FETCH ALL REVIEWS
// ==================================================
if ($_SERVER["REQUEST_METHOD"] === "GET") {

    $sql = "
        SELECT
            r.review_id,
            r.product_id,
            r.user_id,
            r.order_id,
            r.rating,
            r.title,
            r.comment,
            r.is_verified_purchase,
            r.created_at,
            r.review_status,
            r.is_flagged,
            r.admin_reply,
            r.admin_reply_at,
            u.full_name,
            p.title AS product_name

        FROM reviews r

        LEFT JOIN users u
            ON r.user_id = u.user_id

        LEFT JOIN products p
            ON r.product_id = p.product_id

        ORDER BY r.created_at DESC
    ";

    $result = $conn->query($sql);

    if (!$result) {
        response(false, "Failed to fetch reviews: " . $conn->error);
    }

    $reviews = [];

    while ($row = $result->fetch_assoc()) {

        $name = $row["full_name"] ?? "Customer";

        // Generate initials
        $words = explode(" ", trim($name));
        $initials = "";

        foreach ($words as $word) {
            if (!empty($word)) {
                $initials .= strtoupper(substr($word, 0, 1));
            }
        }

        // Format review date
        $reviewTime = "Recently";

        if (!empty($row["created_at"])) {
            $timestamp = strtotime($row["created_at"]);

            if ($timestamp !== false) {
                $reviewTime = date("d M Y", $timestamp);
            }
        }

        $reviews[] = [
            "review_id" => (int)$row["review_id"],
            "product_id" => (int)$row["product_id"],
            "user_id" => (int)$row["user_id"],
            "order_id" => (int)$row["order_id"],

            "initials" => substr($initials, 0, 2),
            "name" => $name,
            "time" => $reviewTime,

            "product" => $row["product_name"] ?? "Product",
            "rating" => (int)$row["rating"],
            "title" => $row["title"] ?? "",
            "text" => $row["comment"] ?? "",

            "verified" => (bool)$row["is_verified_purchase"],
            "review_status" => $row["review_status"],
            "flagged" => (bool)$row["is_flagged"],

            "replyMessage" => $row["admin_reply"] ?? "",
            "reply_at" => $row["admin_reply_at"]
        ];
    }

    response(true, "Reviews fetched successfully", $reviews);
}

// ==================================================
// POST : ADMIN REVIEW ACTIONS
// ==================================================
if ($_SERVER["REQUEST_METHOD"] === "POST") {

    $input = json_decode(file_get_contents("php://input"), true);

    if (!is_array($input)) {
        response(false, "Invalid JSON request");
    }

    $reviewId = intval($input["review_id"] ?? 0);
    $action = strtoupper(trim($input["action"] ?? ""));
    $reply = trim($input["reply"] ?? "");

    if ($reviewId <= 0) {
        response(false, "Invalid review ID");
    }

    // Check whether review exists
    $check = $conn->prepare(
        "SELECT review_id FROM reviews WHERE review_id = ?"
    );

    if (!$check) {
        response(false, "Database error");
    }

    $check->bind_param("i", $reviewId);
    $check->execute();
    $checkResult = $check->get_result();

    if ($checkResult->num_rows === 0) {
        response(false, "Review not found");
    }

    $check->close();

    // ==============================================
    // APPROVE REVIEW
    // ==============================================
    if ($action === "APPROVE") {

        $stmt = $conn->prepare(
            "UPDATE reviews
             SET review_status = 'APPROVED'
             WHERE review_id = ?"
        );

        $stmt->bind_param("i", $reviewId);

        if ($stmt->execute()) {
            response(true, "Review approved successfully");
        }

        response(false, "Failed to approve review");
    }

    // ==============================================
    // REJECT REVIEW
    // ==============================================
    if ($action === "REJECT") {

        $stmt = $conn->prepare(
            "UPDATE reviews
             SET review_status = 'REJECTED'
             WHERE review_id = ?"
        );

        $stmt->bind_param("i", $reviewId);

        if ($stmt->execute()) {
            response(true, "Review rejected successfully");
        }

        response(false, "Failed to reject review");
    }

    // ==============================================
    // DELETE REVIEW
    // ==============================================
    if ($action === "DELETE") {

        $stmt = $conn->prepare(
            "DELETE FROM reviews
             WHERE review_id = ?"
        );

        $stmt->bind_param("i", $reviewId);

        if ($stmt->execute()) {
            response(true, "Review deleted successfully");
        }

        response(false, "Failed to delete review");
    }

    // ==============================================
    // MARK SAFE
    // ==============================================
    if ($action === "MARK SAFE") {

        $stmt = $conn->prepare(
            "UPDATE reviews
             SET is_flagged = 0
             WHERE review_id = ?"
        );

        $stmt->bind_param("i", $reviewId);

        if ($stmt->execute()) {
            response(true, "Review marked as safe");
        }

        response(false, "Failed to mark review safe");
    }

    // ==============================================
    // REPLY TO REVIEW
    // ==============================================
    if ($action === "REPLY") {

        if ($reply === "") {
            response(false, "Reply cannot be empty");
        }

        $stmt = $conn->prepare(
            "UPDATE reviews
             SET admin_reply = ?,
                 admin_reply_at = NOW()
             WHERE review_id = ?"
        );

        $stmt->bind_param("si", $reply, $reviewId);

        if ($stmt->execute()) {
            response(true, "Admin reply saved successfully");
        }

        response(false, "Failed to save admin reply");
    }

    // ==============================================
    // INVALID ACTION
    // ==============================================
    response(false, "Invalid action");
}

// ==================================================
// INVALID METHOD
// ==================================================
response(false, "Invalid request method");

?>

