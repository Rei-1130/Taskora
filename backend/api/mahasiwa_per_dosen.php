<?php
require_once '../config/database.php';
header('Content-Type: application/json');

$id_dosen = $_GET['id_dosen'] ?? 0;
if (!$id_dosen) {
    echo json_encode([]);
    exit;
}

$stmt = $pdo->prepare("
    SELECT DISTINCT u.id_user, u.nama, u.nim_nip, 
           m.id_matkul, m.kode_matkul, m.nama_matkul
    FROM users u
    JOIN enrollment e ON u.id_user = e.id_user
    JOIN mata_kuliah m ON e.id_matkul = m.id_matkul
    JOIN pengampu p ON m.id_matkul = p.id_matkul
    WHERE p.id_dosen = ? AND e.status = 'aktif'
    ORDER BY m.nama_matkul, u.nama
");
$stmt->execute([$id_dosen]);
echo json_encode($stmt->fetchAll());
?>