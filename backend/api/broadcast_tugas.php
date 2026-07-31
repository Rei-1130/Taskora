<?php
require_once '../config/database.php';
header('Content-Type: application/json');

$data = json_decode(file_get_contents('php://input'), true);
$id_dosen = $data['id_dosen'] ?? 0;
$id_matkul = $data['id_matkul'] ?? 0;
$nama_tugas = trim($data['nama_tugas'] ?? '');
$deskripsi = $data['deskripsi'] ?? '';
$deadline = $data['deadline'] ?? '';
$prioritas = $data['prioritas'] ?? 'sedang';

if (!$id_dosen || !$id_matkul || !$nama_tugas || !$deadline) {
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

// Ambil semua mahasiswa yang terdaftar di matkul ini (dari enrollment)
$stmt = $pdo->prepare("
    SELECT id_user FROM enrollment WHERE id_matkul = ?
");
$stmt->execute([$id_matkul]);
$mahasiswa = $stmt->fetchAll();

if (empty($mahasiswa)) {
    echo json_encode(['success' => false, 'message' => 'Tidak ada mahasiswa terdaftar di mata kuliah ini']);
    exit;
}

// Buat tugas untuk setiap mahasiswa
$inserted = 0;
foreach ($mahasiswa as $m) {
    $ins = $pdo->prepare("
        INSERT INTO tugas (id_user, id_matkul, nama_tugas, deskripsi, deadline, prioritas, status)
        VALUES (?, ?, ?, ?, ?, ?, 'belum_selesai')
    ");
    $ins->execute([$m['id_user'], $id_matkul, $nama_tugas, $deskripsi, $deadline, $prioritas]);
    $inserted++;
}

// Kirim notifikasi ke mahasiswa
$notifPesan = "Tugas baru: $nama_tugas. Deadline: $deadline. Segera kerjakan!";
foreach ($mahasiswa as $m) {
    $insNotif = $pdo->prepare("INSERT INTO notifikasi (id_tugas, id_user, tipe, pesan) VALUES (0, ?, 'info', ?)");
    $insNotif->execute([$m['id_user'], $notifPesan]);
}

echo json_encode(['success' => true, 'message' => "Tugas berhasil dikirim ke $inserted mahasiswa"]);
?>