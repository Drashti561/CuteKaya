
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

// Read JSON
$data = json_decode(file_get_contents("php://input"), true);

$email = trim($data["email"] ?? "");
$newPassword = $data["new_password"] ?? "";

// Check OTP verification session
if (
    !isset($_SESSION["otp_verified"]) ||
    $_SESSION["otp_verified"] !== true ||
    !isset($_SESSION["reset_email"]) ||
    !isset($_SESSION["verified_otp_id"])
) {
    response(false, "Please verify OTP first");
}

// Check email
if ($_SESSION["reset_email"] !== $email) {
    response(false, "Invalid email");
}

// Password validation
if (strlen($newPassword) < 6) {
    response(false, "Password must be at least 6 characters");
}

try {

    $otp_id = (int)$_SESSION["verified_otp_id"];

    // Confirm OTP record is still valid
    $check = $conn->prepare(
        "SELECT id, email, is_used, expires_at
         FROM password_reset_otp
         WHERE id = ?
         LIMIT 1"
    );

    $check->bind_param("i", $otp_id);
    $check->execute();

    $result = $check->get_result();

    if ($result->num_rows === 0) {
        response(false, "OTP verification record not found");
    }

    $otpRecord = $result->fetch_assoc();
    $check->close();

    if ($otpRecord["email"] !== $email) {
        response(false, "Email mismatch");
    }

    if ((int)$otpRecord["is_used"] === 1) {
        response(false, "OTP already used");
    }

    if (strtotime($otpRecord["expires_at"]) < time()) {
        response(false, "OTP expired. Please request a new OTP");
    }

    // Hash new password
    $hashedPassword = password_hash(
        $newPassword,
        PASSWORD_DEFAULT
    );

    // Start transaction
    $conn->begin_transaction();

    // Update user password
    $stmt = $conn->prepare(
        "UPDATE users
         SET password_hash = ?
         WHERE email = ?"
    );

    $stmt->bind_param("ss", $hashedPassword, $email);
    $stmt->execute();

    if ($stmt->affected_rows === 0) {
        $stmt->close();
        $conn->rollback();

        response(false, "Password update failed. User not found.");
    }

    $stmt->close();

    // Mark OTP as used
    $updateOTP = $conn->prepare(
        "UPDATE password_reset_otp
         SET is_used = 1
         WHERE id = ?"
    );

    $updateOTP->bind_param("i", $otp_id);
    $updateOTP->execute();
    $updateOTP->close();

    // Commit
    $conn->commit();

    // Clear reset session
    unset(
        $_SESSION["reset_email"],
        $_SESSION["otp_verified"],
        $_SESSION["verified_otp_id"]
    );

    response(true, "Password reset successfully");
} catch (Throwable $e) {

    if ($conn->errno) {
        try {
            $conn->rollback();
        } catch (Throwable $ignored) {
        }
    }

    response(false, "Password reset failed: " . $e->getMessage());
}
?>
