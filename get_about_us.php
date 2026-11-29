
<?php

header("Content-Type: application/json; charset=UTF-8");
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: GET, OPTIONS");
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

$sql = "SELECT our_story, our_mission, our_vision
        FROM about_us
        ORDER BY id DESC
        LIMIT 1";

$result = $conn->query($sql);

if (!$result) {
    response(false, "Failed to load About Us: " . $conn->error);
}

$row = $result->fetch_assoc();

if (!$row) {
    response(true, "About Us content not found", [
        "our_story" => "",
        "our_mission" => "",
        "our_vision" => ""
    ]);
}

response(true, "About Us loaded successfully", $row);

?>
