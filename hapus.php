<?php
// hapus.php
$host = "localhost";
$user = "root";
$pass = "";
$db   = "responsi";

$conn = new mysqli($host, $user, $pass, $db);
$conn->set_charset("utf8mb4");

if ($conn->connect_error) {
    die("Koneksi database gagal: " . $conn->connect_error);
}

$id = isset($_GET['id']) ? (int)$_GET['id'] : 0;
if ($id > 0) {
    $stmt = $conn->prepare("DELETE FROM faskes_jakarta WHERE ID = ?");
    $stmt->bind_param("i", $id);
    $stmt->execute();
}

header("Location: tabel.php");
exit;