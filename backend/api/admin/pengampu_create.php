<?php
require_once '../../config/database.php';
header('Content-Type: application/json');

$data = json_decode(file_get_contents('php://input'), true);
$id_dosen = $data['id_dosen'] ?? 0;
$id_matkul = $data['id_matkul'] ?? 0;
$tahun = $data['tahun_akademik'] ?? '2025/2026';
$semester = $data['semester'] ?? 'genap';

if (!$id_dosen || !$id_matkul) {
    echo json_encode(['success' => false, 'message' => 'ID Dosen dan Mata Kuliah wajib diisi']);
    exit;
}

// Cek apakah sudah ada relasi yang sama untuk menghindari duplikat
$check = $pdo->prepare("SELECT id_pengampu FROM pengampu WHERE id_dosen = ? AND id_matkul = ?");
$check->execute([$id_dosen, $id_matkul]);
if ($check->fetch()) {
    echo json_encode(['success' => false, 'message' => 'Relasi sudah ada']);
    exit;
}

$stmt = $pdo->prepare("INSERT INTO pengampu (id_dosen, id_matkul, tahun_akademik, semester) VALUES (?, ?, ?, ?)");
$result = $stmt->execute([$id_dosen, $id_matkul, $tahun, $semester]);

echo json_encode(['success' => $result, 'message' => $result ? 'Berhasil ditambahkan' : 'Gagal menambah']);
?>