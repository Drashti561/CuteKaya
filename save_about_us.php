
<?php

header("Content-Type: application/json; charset=UTF-8");
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: POST, OPTIONS");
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
    ]);
    exit;
}

if ($_SERVER["REQUEST_METHOD"] !== "POST") {
    response(false, "Invalid request method");
}

$data = json_decode(file_get_contents("php://input"), true);

if (!$data) {
    response(false, "Invalid JSON data");
}

$our_story = trim($data["our_story"] ?? "");
$our_mission = trim($data["our_mission"] ?? "");
$our_vision = trim($data["our_vision"] ?? "");

$sql = "SELECT id FROM about_us ORDER BY id DESC LIMIT 1";
$result = $conn->query($sql);

if (!$result) {
    response(false, "Database error: " . $conn->error);
}

$row = $result->fetch_assoc();

if ($row) {

    $id = (int)$row["id"];

    $stmt = $conn->prepare(
        "UPDATE about_us
         SET our_story = ?, our_mission = ?, our_vision = ?
         WHERE id = ?"
    );

    if (!$stmt) {
        response(false, "Prepare failed: " . $conn->error);
    }

    $stmt->bind_param(
        "sssi",
        $our_story,
        $our_mission,
        $our_vision,
        $id
    );
} else {

    $stmt = $conn->prepare(
        "INSERT INTO about_us (our_story, our_mission, our_vision)
         VALUES (?, ?, ?)"
    );

    if (!$stmt) {
        response(false, "Prepare failed: " . $conn->error);
    }

    $stmt->bind_param(
        "sss",
        $our_story,
        $our_mission,
        $our_vision
    );
}

if ($stmt->execute()) {
    response(true, "About Us saved successfully");
} else {
    response(false, "Failed to save: " . $stmt->error);
}

$stmt->close();
$conn->close();

?>
