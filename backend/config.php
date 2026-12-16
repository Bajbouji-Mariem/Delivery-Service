<?php
$host = "127.0.0.1";
$port = 3306;
$dbname = "delivery_service";
$username = "root";
$password = "123";
try {
    $conn = new PDO("mysql:host=$host;port=$port;dbname=$dbname", $username, $password);
    $conn->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
    echo "Connected successfully";
    
} catch (PDOException $e) {
    echo "Connection failed: " . $e->getMessage();
}
?>