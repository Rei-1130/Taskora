<?php
require_once '../config/database.php';
$data = json_decode(file_get_contents("php://input"), true);
$id_notif = $data['id_notif'] ?? 0;
$user_id = $data['user_id'] ?? 0;
$stmt = $pdo->prepare("UPDATE notifikasi SET is_read = 1 WHERE id_notif = ? AND id_user = ?");
$stmt->execute([$id_notif, $user_id]);
echo json_encode(["success" => true]);
?>