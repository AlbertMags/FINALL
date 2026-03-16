<?php
include("../db_connect.php");
header('Content-Type: application/json');

if (isset($_GET['date'])) {
    $date = $_GET['date'];
    $stmt = $conn->prepare("SELECT slot_time, is_available FROM doctor_time_slots WHERE slot_date = ?");
    $stmt->bind_param("s", $date);
    $stmt->execute();
    $result = $stmt->get_result();
    
    $data = [];
    while($row = $result->fetch_assoc()) {
        $cleanKey = preg_replace('/[^0-9]/', '', $row['slot_time']);
        $data[$cleanKey] = (int)$row['is_available'];
    }
    echo json_encode($data);
    exit;
}
?>