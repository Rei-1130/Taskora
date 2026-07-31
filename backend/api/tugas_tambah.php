<?php
require_once '../config/database.php';
$data = json_decode(file_get_contents("php://input"), true);
$user_id = $data['user_id'] ?? 0;
$id_matkul = $data['id_matkul'] ?? 0;
$nama_tugas = trim($data['nama_tugas'] ?? '');
$deskripsi = $data['deskripsi'] ?? '';
$deadline = $data['deadline'] ?? '';
$prioritas = $data['prioritas'] ?? 'sedang';
$status = $data['status'] ?? 'belum_selesai';
if (!$user_id || !$id_matkul || !$nama_tugas || !$deadline) {
    echo json_encode(["success" => false, "message" => "Data tidak lengkap"]);
    exit;
}
$stmt = $pdo->prepare("INSERT INTO tugas (id_user, id_matkul, nama_tugas, deskripsi, deadline, prioritas, status) VALUES (?,?,?,?,?,?,?)");
$result = $stmt->execute([$user_id, $id_matkul, $nama_tugas, $deskripsi, $deadline, $prioritas, $status]);
echo json_encode(["success" => $result, "message" => $result ? "Berhasil" : "Gagal"]);
?>