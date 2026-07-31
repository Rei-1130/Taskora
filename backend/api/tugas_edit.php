<?php
require_once '../config/database.php';
$data = json_decode(file_get_contents("php://input"), true);
$id_tugas = $data['id_tugas'] ?? 0;
$user_id = $data['user_id'] ?? 0;
$id_matkul = $data['id_matkul'] ?? 0;
$nama_tugas = trim($data['nama_tugas'] ?? '');
$deskripsi = $data['deskripsi'] ?? '';
$deadline = $data['deadline'] ?? '';
$prioritas = $data['prioritas'] ?? 'sedang';
$status = $data['status'] ?? 'belum_selesai';
$stmt = $pdo->prepare("UPDATE tugas SET id_matkul=?, nama_tugas=?, deskripsi=?, deadline=?, prioritas=?, status=? WHERE id_tugas=? AND id_user=?");
$result = $stmt->execute([$id_matkul, $nama_tugas, $deskripsi, $deadline, $prioritas, $status, $id_tugas, $user_id]);
echo json_encode(["success" => $result]);
?>