<?php
require_once '../../config/database.php';
header('Content-Type: application/json');
$data = json_decode(file_get_contents('php://input'), true);
$kode = $data['kode_matkul'] ?? '';
$nama = $data['nama_matkul'] ?? '';
$sks = $data['sks'] ?? 0;
$semester = $data['semester'] ?? 4;
if (!$kode || !$nama) {
    echo json_encode(['success' => false, 'message' => 'Kode dan nama wajib']);
    exit;
}
$stmt = $pdo->prepare("INSERT INTO mata_kuliah (kode_matkul, nama_matkul, sks, semester) VALUES (?, ?, ?, ?)");
$result = $stmt->execute([$kode, $nama, $sks, $semester]);
echo json_encode(['success' => $result]);
?>