<?php
require_once '../config/database.php';
header('Content-Type: application/json');

$id_matkul = $_GET['id_matkul'] ?? 0;
if (!$id_matkul) {
    echo json_encode(['error' => 'id_matkul required']);
    exit;
}

$stmt = $pdo->prepare("
    SELECT t.id_tugas, t.nama_tugas, t.deadline, t.prioritas, t.status, u.nama as mahasiswa
    FROM tugas t
    JOIN users u ON t.id_user = u.id_user
    WHERE t.id_matkul = ?
    ORDER BY t.deadline ASC
");
$stmt->execute([$id_matkul]);
echo json_encode($stmt->fetchAll());
?>