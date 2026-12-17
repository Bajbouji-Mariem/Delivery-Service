<?php

  header("Content-Type: application/json");

    require_once "config.php";

    $sql = "SELECT * FROM deliveries";
    
    $stmt = $conn->prepare($sql);
    
    $stmt->execute();
    
    $deliveries = $stmt -> fetchAll(PDO::FETCH_ASSOC);
    
    echo json_encode($deliveries);
?>