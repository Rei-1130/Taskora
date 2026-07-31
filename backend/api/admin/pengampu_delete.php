<?php
require_once '../../config/database.php';
header('Content-Type: application/json');

$id = $_GET['id'] ?? 0;
if (!$id) {
    echo json_encode(['success' => false, 'message' => 'ID diperlukan']);
    exit;
}

$stmt = $pdo->prepare("DELETE FROM pengampu WHERE id_pengampu = ?");
$result = $stmt->execute([$id]);

echo json_encode(['success' => $result, 'message' => $result ? 'Berhasil dihapus' : 'Gagal menghapus']);
?>