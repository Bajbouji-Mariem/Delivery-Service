<?php
   require_once "config.php";

   $data = json_decode(file_get_contents("php://input"), true);

   $sql = "INSERT INTO deliveries
        (courier_id, order_reference, description, amount, status, delivery_date)
        VALUES (?, ?, ?, ?, ?, ?)";

       $stmt = $conn->prepare($sql);

        $stmt->execute([
            $data["courier_id"],
            $data["order_reference"],
            $data["description"],
            $data["amount"],
            $data["status"],
            $data["delivery_date"]
        ]);