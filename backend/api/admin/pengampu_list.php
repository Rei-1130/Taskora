<?php
require_once '../../config/database.php';
header('Content-Type: application/json');
$stmt = $pdo->query("
    SELECT p.id_pengampu, p.id_dosen, p.id_matkul, 
           u.nama as nama_dosen, u.nim_nip as nip,
           m.kode_matkul, m.nama_matkul
    FROM pengampu p
    JOIN users u ON p.id_dosen = u.id_user
    JOIN mata_kuliah m ON p.id_matkul = m.id_matkul
    ORDER BY p.id_pengampu
");
echo json_encode($stmt->fetchAll());
?>