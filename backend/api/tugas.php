<?php
require_once '../config/database.php';
$user_id = $_GET['user_id'] ?? 0;
if (!$user_id) { echo json_encode(["error" => "user_id required"]); exit; }
$stmt = $pdo->prepare("SELECT t.*, m.nama_matkul FROM tugas t 
    JOIN mata_kuliah m ON t.id_matkul = m.id_matkul 
    WHERE t.id_user = ? ORDER BY t.deadline ASC");
$stmt->execute([$user_id]);
echo json_encode($stmt->fetchAll());
?>