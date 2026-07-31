<?php
require_once '../config/database.php';
$user_id = $_GET['user_id'] ?? 0;
if (!$user_id) { echo json_encode([]); exit; }
$stmt = $pdo->prepare("SELECT n.*, t.nama_tugas FROM notifikasi n JOIN tugas t ON n.id_tugas = t.id_tugas WHERE n.id_user = ? ORDER BY n.waktu_kirim DESC");
$stmt->execute([$user_id]);
echo json_encode($stmt->fetchAll());
?>