
<?php

header("Content-Type: application/json");
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: POST, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type");

if ($_SERVER["REQUEST_METHOD"] === "OPTIONS") {
    exit;
}

session_start();
require_once "config.php";

function response($success, $message)
{
    echo json_encode([
        "success" => $success,
        "message" => $message
    ]);
    exit;
}

// Read JSON input
$data = json_decode(file_get_contents("php://input"), true);

$email = trim($data["email"] ?? "");
$otp = trim($data["otp"] ?? "");

// Validate input
if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
    response(false, "Invalid email address");
}

if (!preg_match('/^[0-9]{6}$/', $otp)) {
    response(false, "Please enter a valid 6-digit OTP");
}

try {

    // Get latest unused OTP from database
    $stmt = $conn->prepare(
        "SELECT id, otp_code, attempts, expires_at
         FROM password_reset_otp
         WHERE email = ?
         AND is_used = 0
         ORDER BY id DESC
         LIMIT 1"
    );

    $stmt->bind_param("s", $email);
    $stmt->execute();

    $result = $stmt->get_result();

    if ($result->num_rows === 0) {
        response(false, "OTP not found. Please request OTP again.");
    }

    $row = $result->fetch_assoc();
    $otp_id = (int)$row["id"];
    $stored_otp = (string)$row["otp_code"];
    $attempts = (int)$row["attempts"];
    $expires_at = strtotime($row["expires_at"]);

    $stmt->close();

    // Maximum 5 attempts
    if ($attempts >= 5) {
        response(false, "Maximum OTP attempts reached. Please request a new OTP.");
    }

    // Check expiration
    if ($expires_at === false || time() > $expires_at) {

        $update = $conn->prepare(
            "UPDATE password_reset_otp
             SET is_used = 1
             WHERE id = ?"
        );

        $update->bind_param("i", $otp_id);
        $update->execute();
        $update->close();

        response(false, "OTP expired. Please request a new OTP.");
    }

    // Verify OTP
    if ($otp !== $stored_otp) {

        $update = $conn->prepare(
            "UPDATE password_reset_otp
             SET attempts = attempts + 1
             WHERE id = ?"
        );

        $update->bind_param("i", $otp_id);
        $update->execute();
        $update->close();

        response(false, "Incorrect OTP");
    }

    // OTP successfully verified
    $_SESSION["reset_email"] = $email;
    $_SESSION["otp_verified"] = true;
    $_SESSION["verified_otp_id"] = $otp_id;

    response(true, "OTP verified successfully");
} catch (Throwable $e) {

    response(false, "OTP verification failed: " . $e->getMessage());
}
?>
