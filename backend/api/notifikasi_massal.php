<?php
require_once '../config/database.php';
header('Content-Type: application/json');

$data = json_decode(file_get_contents('php://input'), true);
$id_dosen = $data['id_dosen'] ?? 0;
$id_matkul = $data['id_matkul'] ?? 0;
$pesan = trim($data['pesan'] ?? '');

if (!$id_dosen || !$id_matkul || !$pesan) {
    echo json_encode(['success' => false, 'message' => 'Data tidak lengkap']);
    exit;
}

// Cek apakah dosen mengajar matkul ini
$cek = $pdo->prepare("SELECT id_pengampu FROM pengampu WHERE id_dosen = ? AND id_matkul = ?");
$cek->execute([$id_dosen, $id_matkul]);
if (!$cek->fetch()) {
    echo json_encode(['success' => false, 'message' => 'Anda tidak diizinkan']);
    exit;
}

// Ambil semua mahasiswa yang terdaftar di matkul ini (berdasarkan tugas)
$stmt = $pdo->prepare("
    SELECT DISTINCT u.id_user
    FROM users u
    JOIN tugas t ON u.id_user = t.id_user
    WHERE t.id_matkul = ? AND u.role = 'mahasiswa'
");
$stmt->execute([$id_matkul]);
$mahasiswa = $stmt->fetchAll();

if (empty($mahasiswa)) {
    echo json_encode(['success' => false, 'message' => 'Tidak ada mahasiswa terdaftar']);
    exit;
}

$inserted = 0;
foreach ($mahasiswa as $m) {
    $ins = $pdo->prepare("INSERT INTO notifikasi (id_tugas, id_user, tipe, pesan) VALUES (0, ?, 'info', ?)");
    $ins->execute([$m['id_user'], $pesan]);
    $inserted++;
}

echo json_encode(['success' => true, 'message' => "Notifikasi dikirim ke $inserted mahasiswa"]);
?>