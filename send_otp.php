
<?php

header("Content-Type: application/json");
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: POST, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type");

if ($_SERVER["REQUEST_METHOD"] === "OPTIONS") {
    exit;
}

require_once "config.php";

require_once "PHPMailer/Exception.php";
require_once "PHPMailer/PHPMailer.php";
require_once "PHPMailer/SMTP.php";

use PHPMailer\PHPMailer\PHPMailer;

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

// Validate email
if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
    response(false, "Invalid email address");
}

try {

    // Check registered user
    $stmt = $conn->prepare(
        "SELECT id, email FROM users WHERE email = ? LIMIT 1"
    );

    $stmt->bind_param("s", $email);
    $stmt->execute();

    $result = $stmt->get_result();

    if ($result->num_rows === 0) {
        response(false, "Email not registered");
    }

    $user = $result->fetch_assoc();
    $user_id = (int)$user["id"];

    $stmt->close();

    // Generate OTP
    $otp = (string)random_int(100000, 999999);

    // Expire after 5 minutes
    $expires_at = date("Y-m-d H:i:s", time() + 300);

    // Store OTP directly in database
    $insert = $conn->prepare(
        "INSERT INTO password_reset_otp
        (user_id, email, otp_code, otp_hash, attempts, is_used, expires_at)
        VALUES (?, ?, ?, NULL, 0, 0, ?)"
    );

    $insert->bind_param(
        "isss",
        $user_id,
        $email,
        $otp,
        $expires_at
    );

    $insert->execute();
    $insert->close();

    // Send email
    $mail = new PHPMailer(true);

    $mail->isSMTP();
    $mail->Host = SMTP_HOST;
    $mail->SMTPAuth = true;
    $mail->Username = SMTP_USERNAME;
    $mail->Password = SMTP_PASSWORD;
    $mail->SMTPSecure = PHPMailer::ENCRYPTION_STARTTLS;
    $mail->Port = SMTP_PORT;

    $mail->CharSet = "UTF-8";

    $mail->setFrom(SMTP_USERNAME, "CuteKaya");
    $mail->addAddress($email);

    $mail->isHTML(true);
    $mail->Subject = "CuteKaya Password Reset OTP";

    $mail->Body = "
        <div style='font-family:Arial,sans-serif;padding:20px'>
            <h2 style='color:#e91e63'>CuteKaya Password Reset</h2>
            <p>Your password reset OTP is:</p>

            <h1 style='color:#e91e63;letter-spacing:5px'>
                $otp
            </h1>

            <p>This OTP is valid for 5 minutes.</p>
            <p>Please do not share this OTP with anyone.</p>
        </div>
    ";

    $mail->AltBody =
        "Your CuteKaya password reset OTP is $otp. It is valid for 5 minutes.";

    // Send email
    $mail->send();

    response(true, "OTP sent successfully to your email.");
} catch (Throwable $e) {

    response(false, "OTP sending failed: " . $e->getMessage());
}
?>
