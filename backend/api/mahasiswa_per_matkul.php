<?php
require_once '../config/database.php';
header('Content-Type: application/json');

$id_matkul = $_GET['id_matkul'] ?? 0;
if (!$id_matkul) {
    echo json_encode([]);
    exit;
}

$stmt = $pdo->prepare("
    SELECT u.id_user, u.nama, u.nim_nip as nim, u.email
    FROM enrollment e
    JOIN users u ON e.id_user = u.id_user
    WHERE e.id_matkul = ? AND u.role = 'mahasiswa'
    ORDER BY u.nama
");
$stmt->execute([$id_matkul]);
$result = $stmt->fetchAll();
echo json_encode($result);
?>