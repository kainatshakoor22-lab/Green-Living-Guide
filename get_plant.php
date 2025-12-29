<?php
header('Content-Type: application/json');
require_once '../config.php';

$conn = getDBConnection();

$plant_id = isset($_GET['id']) ? (int)$_GET['id'] : 0;

$sql = "SELECT * FROM plants WHERE id = $plant_id";
$result = $conn->query($sql);

if ($result && $result->num_rows > 0) {
    $plant = $result->fetch_assoc();
    echo json_encode($plant);
} else {
    http_response_code(404);
    echo json_encode(array('error' => 'Plant not found'));
}

$conn->close();
?>

