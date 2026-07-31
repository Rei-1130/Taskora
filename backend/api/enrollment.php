<?php
require_once '../config/database.php';
header('Content-Type: application/json');

$id_user = $_GET['user_id'] ?? 0;
if (!$id_user) {
    echo json_encode([]);
    exit;
}

$stmt = $pdo->prepare("
    SELECT e.id_enrollment, e.id_matkul, e.semester, e.tahun_akademik,
           m.kode_matkul, m.nama_matkul, m.sks
    FROM enrollment e
    JOIN mata_kuliah m ON e.id_matkul = m.id_matkul
    WHERE e.id_user = ?
    ORDER BY m.nama_matkul
");
$stmt->execute([$id_user]);
echo json_encode($stmt->fetchAll());
?>