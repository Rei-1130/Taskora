<?php
require_once '../../config/database.php';
header('Content-Type: application/json');
$data = json_decode(file_get_contents('php://input'), true);
$id = $data['id_matkul'] ?? 0;
if (!$id) {
    echo json_encode(['success' => false, 'message' => 'ID diperlukan']);
    exit;
}
$stmt = $pdo->prepare("DELETE FROM mata_kuliah WHERE id_matkul = ?");
$result = $stmt->execute([$id]);
echo json_encode(['success' => $result]);
?>