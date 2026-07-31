<?php
require_once '../config/database.php';

$email = 'mahasiswa@taskora.com';
$password = 'password123';

$stmt = $pdo->prepare("SELECT * FROM users WHERE email = ?");
$stmt->execute([$email]);
$user = $stmt->fetch();

if ($user && password_verify($password, $user['password'])) {
    echo "✅ Login berhasil!";
} else {
    echo "❌ Gagal: password tidak cocok. Hash di DB: " . $user['password'];
}
?>