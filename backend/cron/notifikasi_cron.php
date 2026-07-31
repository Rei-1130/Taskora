<?php
require_once __DIR__ . '/../config/database.php';

$sql = "SELECT t.id_tugas, t.nama_tugas, t.deadline, t.id_user 
        FROM tugas t 
        WHERE t.status='belum_selesai' 
        AND DATEDIFF(t.deadline, NOW()) IN (7,3,1)";
$tasks = $pdo->query($sql)->fetchAll();

foreach ($tasks as $task) {
    $sisa = (new DateTime($task['deadline']))->diff(new DateTime())->days;
    if ($sisa == 7) $tipe = 'info';
    elseif ($sisa == 3) $tipe = 'peringatan';
    elseif ($sisa == 1) $tipe = 'kritis';
    else continue;
    
    $check = $pdo->prepare("SELECT id_notif FROM notifikasi WHERE id_tugas=? AND tipe=? AND DATE(waktu_kirim)=CURDATE()");
    $check->execute([$task['id_tugas'], $tipe]);
    if ($check->rowCount() == 0) {
        $pesan = "Tugas '{$task['nama_tugas']}' deadline $sisa hari lagi.";
        $insert = $pdo->prepare("INSERT INTO notifikasi (id_tugas, id_user, tipe, pesan) VALUES (?,?,?,?)");
        $insert->execute([$task['id_tugas'], $task['id_user'], $tipe, $pesan]);
    }
}
echo "Taskora cron selesai " . date('Y-m-d H:i:s');
?>