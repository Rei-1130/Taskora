<?php
require_once '../../config/database.php';
header('Content-Type: application/json');
$stmt = $pdo->query("SELECT id_matkul, kode_matkul, nama_matkul, sks, semester FROM mata_kuliah ORDER BY id_matkul");
echo json_encode($stmt->fetchAll());
?>