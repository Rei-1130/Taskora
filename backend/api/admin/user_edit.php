<?php
require_once '../../config/database.php';
header('Content-Type: application/json');
$data = json_decode(file_get_contents('php://input'), true);
$id = $data['id_user'] ?? 0;
$nama = $data['nama'] ?? '';
$email = $data['email'] ?? '';
$role = $data['role'] ?? 'mahasiswa';
$nim_nip = $data['nim_nip'] ?? '';
if (!$id || !$nama || !$email) {
    echo json_encode(['success' => false, 'message' => 'Data tidak lengkap']);
    exit;
}
$stmt = $pdo->prepare("UPDATE users SET nama=?, email=?, role=?, nim_nip=? WHERE id_user=?");
$result = $stmt->execute([$nama, $email, $role, $nim_nip, $id]);
echo json_encode(['success' => $result]);
?>