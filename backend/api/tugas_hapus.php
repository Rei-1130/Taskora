<?php
require_once '../config/database.php';
header('Content-Type: application/json');

$id = $_GET['id'] ?? 0;
$user_id = $_GET['user_id'] ?? 0; // Ini adalah id dosen

if (!$id) {
    echo json_encode(['success' => false, 'message' => 'ID tugas diperlukan']);
    exit;
}

// Cek apakah tugas ini terkait dengan mata kuliah yang diampu oleh dosen
$stmt = $pdo->prepare("
    SELECT t.id_matkul, p.id_dosen
    FROM tugas t
    JOIN pengampu p ON t.id_matkul = p.id_matkul
    WHERE t.id_tugas = ? AND p.id_dosen = ?
");
$stmt->execute([$id, $user_id]);
$result = $stmt->fetch();

if (!$result) {
    echo json_encode(['success' => false, 'message' => 'Anda tidak diizinkan menghapus tugas ini']);
    exit;
}

// Hapus tugas
$del = $pdo->prepare("DELETE FROM tugas WHERE id_tugas = ?");
$success = $del->execute([$id]);

if ($success) {
    echo json_encode(['success' => true, 'message' => 'Tugas berhasil dihapus']);
} else {
    echo json_encode(['success' => false, 'message' => 'Gagal menghapus tugas']);
}
?>