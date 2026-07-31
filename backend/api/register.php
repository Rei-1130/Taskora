<?php
require_once '../config/database.php';
header('Content-Type: application/json');

$data = json_decode(file_get_contents('php://input'), true);
$nama = trim($data['nama'] ?? '');
$email = trim($data['email'] ?? '');
$password = $data['password'] ?? '';
$nim = trim($data['nim'] ?? '');

if (empty($nama) || empty($email) || empty($password) || empty($nim)) {
    echo json_encode(['success' => false, 'message' => 'Semua field harus diisi']);
    exit;
}
if (strlen($password) < 6) {
    echo json_encode(['success' => false, 'message' => 'Password minimal 6 karakter']);
    exit;
}
$stmt = $pdo->prepare("SELECT id_user FROM users WHERE email = ?");
$stmt->execute([$email]);
if ($stmt->fetch()) {
    echo json_encode(['success' => false, 'message' => 'Email sudah terdaftar']);
    exit;
}
$hash = password_hash($password, PASSWORD_DEFAULT);
$stmt = $pdo->prepare("INSERT INTO users (nama, email, password, role, nim_nip) VALUES (?, ?, ?, 'mahasiswa', ?)");
if ($stmt->execute([$nama, $email, $hash, $nim])) {
    echo json_encode(['success' => true, 'message' => 'Registrasi berhasil']);
} else {
    echo json_encode(['success' => false, 'message' => 'Gagal registrasi']);
}
?>