<?php
require_once '../config/database.php';
header('Content-Type: application/json');

$data = json_decode(file_get_contents('php://input'), true);
$id_user = $data['user_id'] ?? 0;
$id_matkul = $data['id_matkul'] ?? 0;
$semester = $data['semester'] ?? 4;
$tahun = $data['tahun_akademik'] ?? '2025/2026';

if (!$id_user || !$id_matkul) {
    echo json_encode(['success' => false, 'message' => 'Data tidak lengkap']);
    exit;
}

// Cek duplikat
$cek = $pdo->prepare("SELECT id_enrollment FROM enrollment WHERE id_user = ? AND id_matkul = ? AND semester = ? AND tahun_akademik = ?");
$cek->execute([$id_user, $id_matkul, $semester, $tahun]);
if ($cek->fetch()) {
    echo json_encode(['success' => false, 'message' => 'Mata kuliah sudah diambil']);
    exit;
}

$stmt = $pdo->prepare("INSERT INTO enrollment (id_user, id_matkul, semester, tahun_akademik) VALUES (?, ?, ?, ?)");
$result = $stmt->execute([$id_user, $id_matkul, $semester, $tahun]);
echo json_encode(['success' => $result]);
?>