<?php

  header("Content-Type: application/json");

    require_once "config.php";

    if($_GET["table"]==="couriers")
      {
            $sql = "SELECT * FROM couriers";
      }
    if($_GET["table"]==="deliveries")
      {
        $sql = "SELECT * FROM couriers INNER JOIN deliveries ON couriers.id_courier=deliveries.courier_id ORDER BY deliveries.id_deliver ASC";
      }
    
    $stmt = $conn->prepare($sql);
    
    $stmt->execute();
    
    $deliveries = $stmt -> fetchAll(PDO::FETCH_ASSOC);
    
    echo json_encode($deliveries);
?>