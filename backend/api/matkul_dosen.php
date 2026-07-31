<?php
require_once '../config/database.php';
header('Content-Type: application/json');

$id_dosen = $_GET['id_dosen'] ?? 0;
if (!$id_dosen) {
    echo json_encode([]);
    exit;
}

$stmt = $pdo->prepare("
    SELECT m.id_matkul, m.kode_matkul, m.nama_matkul, m.sks, m.semester
    FROM mata_kuliah m
    JOIN pengampu p ON m.id_matkul = p.id_matkul
    WHERE p.id_dosen = ?
");
$stmt->execute([$id_dosen]);
$result = $stmt->fetchAll();
echo json_encode($result);
?>