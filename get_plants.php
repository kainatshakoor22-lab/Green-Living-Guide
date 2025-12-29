<?php
header('Content-Type: application/json');
require_once '../config.php';

$conn = getDBConnection();

// Get optional filter parameters
$category = isset($_GET['category']) ? $_GET['category'] : null;
$limit = isset($_GET['limit']) ? (int)$_GET['limit'] : null;

// Build query
$sql = "SELECT * FROM plants WHERE 1=1";

if ($category && $category !== 'all') {
    $category = $conn->real_escape_string($category);
    $sql .= " AND category = '$category'";
}

$sql .= " ORDER BY name ASC";

if ($limit) {
    $sql .= " LIMIT $limit";
}

$result = $conn->query($sql);

$plants = array();

if ($result && $result->num_rows > 0) {
    while ($row = $result->fetch_assoc()) {
        $plants[] = $row;
    }
}

echo json_encode($plants);

$conn->close();
?>

