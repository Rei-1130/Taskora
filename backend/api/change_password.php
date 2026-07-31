<?php
require_once '../config/database.php';
header('Content-Type: application/json');

$data = json_decode(file_get_contents('php://input'), true);
$id_user = $data['id_user'] ?? 0;
$old_pass = $data['old_password'] ?? '';
$new_pass = $data['new_password'] ?? '';

if (!$id_user || !$old_pass || !$new_pass) {
    echo json_encode(['success' => false, 'message' => 'Data tidak lengkap']);
    exit;
}
if (strlen($new_pass) < 6) {
    echo json_encode(['success' => false, 'message' => 'Password minimal 6 karakter']);
    exit;
}
$stmt = $pdo->prepare("SELECT password FROM users WHERE id_user = ?");
$stmt->execute([$id_user]);
$user = $stmt->fetch();
if (!$user || !password_verify($old_pass, $user['password'])) {
    echo json_encode(['success' => false, 'message' => 'Password saat ini salah']);
    exit;
}
$new_hash = password_hash($new_pass, PASSWORD_DEFAULT);
$update = $pdo->prepare("UPDATE users SET password = ? WHERE id_user = ?");
$update->execute([$new_hash, $id_user]);
echo json_encode(['success' => true, 'message' => 'Password berhasil diubah']);
?>