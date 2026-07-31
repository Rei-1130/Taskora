<?php
require_once '../config/database.php';
$id = $_GET['id'] ?? 0;
$user_id = $_GET['user_id'] ?? 0;
$stmt = $pdo->prepare("SELECT * FROM tugas WHERE id_tugas = ? AND id_user = ?");
$stmt->execute([$id, $user_id]);
echo json_encode($stmt->fetch() ?? ["error" => "Tidak ditemukan"]);
?>