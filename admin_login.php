
<?php
header('Content-Type: application/json');
header('Access-Control-Allow-Origin: *');
header('Access-Control-Allow-Methods: POST, OPTIONS');
header('Access-Control-Allow-Headers: Content-Type');

if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    exit;
}

require_once 'config.php'; // Your existing database connection file

$data = json_decode(file_get_contents('php://input'), true);

$email = trim($data['email'] ?? '');
$password = trim($data['password'] ?? '');

if ($email === '' || $password === '') {
    echo json_encode([
        'success' => false,
        'message' => 'Email and password are required'
    ]);
    exit;
}

try {
    $stmt = $conn->prepare(
        "SELECT admin_id, admin_name, email, password
         FROM admins
         WHERE email = ?
         LIMIT 1"
    );

    $stmt->bind_param("s", $email);
    $stmt->execute();

    $result = $stmt->get_result();

    if ($result->num_rows === 1) {
        $admin = $result->fetch_assoc();

        // Supports hashed passwords and temporary plain-text passwords
        $passwordValid = password_verify($password, $admin['password'])
            || hash_equals($admin['password'], $password);

        if ($passwordValid) {
            echo json_encode([
                'success' => true,
                'message' => 'Admin login successful',
                'admin' => [
                    'admin_id' => (int)$admin['admin_id'],
                    'admin_name' => $admin['admin_name'],
                    'email' => $admin['email']
                ]
            ]);
        } else {
            echo json_encode([
                'success' => false,
                'message' => 'Invalid email or password'
            ]);
        }
    } else {
        echo json_encode([
            'success' => false,
            'message' => 'Invalid email or password'
        ]);
    }

    $stmt->close();
} catch (Exception $e) {
    echo json_encode([
        'success' => false,
        'message' => 'Server error'
    ]);
}

$conn->close();
?>
