<?php
require_once '../../config/database.php';
header('Content-Type: application/json');

$stmt = $pdo->prepare("SELECT id_user, nama, email, nim_nip FROM users WHERE role = 'dosen' ORDER BY nama");
$stmt->execute();
echo json_encode($stmt->fetchAll());
?>