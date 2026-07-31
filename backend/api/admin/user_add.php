<?php
require_once '../../config/database.php';
header('Content-Type: application/json');
$data = json_decode(file_get_contents('php://input'), true);
$nama = $data['nama'] ?? '';
$email = $data['email'] ?? '';
$password = $data['password'] ?? '';
$role = $data['role'] ?? 'mahasiswa';
$nim_nip = $data['nim_nip'] ?? '';
if (!$nama || !$email || !$password) {
    echo json_encode(['success' => false, 'message' => 'Nama, email, password wajib']);
    exit;
}
$hash = password_hash($password, PASSWORD_DEFAULT);
$stmt = $pdo->prepare("INSERT INTO users (nama, email, password, role, nim_nip) VALUES (?, ?, ?, ?, ?)");
$result = $stmt->execute([$nama, $email, $hash, $role, $nim_nip]);
echo json_encode(['success' => $result]);
?>