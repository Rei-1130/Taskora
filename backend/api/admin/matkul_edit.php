<?php
require_once '../../config/database.php';
header('Content-Type: application/json');
$data = json_decode(file_get_contents('php://input'), true);
$id = $data['id_matkul'] ?? 0;
$kode = $data['kode_matkul'] ?? '';
$nama = $data['nama_matkul'] ?? '';
$sks = $data['sks'] ?? 0;
$semester = $data['semester'] ?? 4;
if (!$id || !$kode || !$nama) {
    echo json_encode(['success' => false, 'message' => 'Data tidak lengkap']);
    exit;
}
$stmt = $pdo->prepare("UPDATE mata_kuliah SET kode_matkul=?, nama_matkul=?, sks=?, semester=? WHERE id_matkul=?");
$result = $stmt->execute([$kode, $nama, $sks, $semester, $id]);
echo json_encode(['success' => $result]);
?>