<?php
require_once '../../config/database.php';
header('Content-Type: application/json');
$stmt = $pdo->query("SELECT id_user, nama, email, role, nim_nip, is_active FROM users ORDER BY id_user");
echo json_encode($stmt->fetchAll());
?>