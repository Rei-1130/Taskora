<?php
require_once '../config/database.php';
header('Content-Type: application/json');

$id = $_GET['id'] ?? 0;
if (!$id) {
    echo json_encode(['success' => false, 'message' => 'ID required']);
    exit;
}

$stmt = $pdo->prepare("DELETE FROM enrollment WHERE id_enrollment = ?");
$result = $stmt->execute([$id]);
echo json_encode(['success' => $result]);
?>