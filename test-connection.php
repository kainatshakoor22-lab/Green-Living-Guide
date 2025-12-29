<?php
/**
 * Database Connection Test File
 * Use this file to test if your database connection is working correctly
 * Access it at: http://localhost/web1/test-connection.php
 */

require_once 'config.php';

echo "<h1>Database Connection Test</h1>";

try {
    $conn = getDBConnection();
    echo "<p style='color: green;'>✓ Database connection successful!</p>";
    
    // Test query
    $result = $conn->query("SELECT COUNT(*) as count FROM plants");
    if ($result) {
        $row = $result->fetch_assoc();
        echo "<p>✓ Database 'plant_guide' exists</p>";
        echo "<p>✓ Plants table exists with " . $row['count'] . " plant(s)</p>";
    } else {
        echo "<p style='color: orange;'>⚠ Plants table might not exist or is empty. Please import database.sql</p>";
    }
    
    $conn->close();
} catch (Exception $e) {
    echo "<p style='color: red;'>✗ Error: " . $e->getMessage() . "</p>";
    echo "<p>Please check:</p>";
    echo "<ul>";
    echo "<li>XAMPP MySQL is running</li>";
    echo "<li>Database 'plant_guide' exists</li>";
    echo "<li>config.php settings are correct</li>";
    echo "</ul>";
}
?>

