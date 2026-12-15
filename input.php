<?php
// input.php
$host = "localhost";
$user = "root";
$pass = "";
$db   = "responsi";

$conn = new mysqli($host, $user, $pass, $db);
$conn->set_charset("utf8mb4");

if ($conn->connect_error) {
    die("Koneksi database gagal: " . $conn->connect_error);
}

if ($_SERVER["REQUEST_METHOD"] === "POST") {
    $wilayah   = $_POST['Wilayah'];
    $faskes    = $_POST['Faskes'];
    $alamat    = $_POST['Alamat'];
    $longitude = $_POST['Longitude'];
    $latitude  = $_POST['Latitude'];

    $stmt = $conn->prepare("INSERT INTO faskes_jakarta (Wilayah, Faskes, Alamat, Longitude, Latitude) VALUES (?, ?, ?, ?, ?)");
    $stmt->bind_param("sssss", $wilayah, $faskes, $alamat, $longitude, $latitude);
    $stmt->execute();

    header("Location: tabel.php?wilayah=" . urlencode($wilayah));
    exit;
}
?>
<!DOCTYPE html>
<html lang="id">
<head>
  <meta charset="UTF-8">
  <title>Input Data Faskes</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="p-4">
  <div class="container" style="max-width: 640px;">
    <h4 class="mb-3">Input Data Fasilitas Kesehatan</h4>
    <form method="POST">
      <div class="mb-2">
        <label class="form-label">Wilayah</label>
        <input type="text" name="Wilayah" class="form-control" value="Jakarta Timur" required>
      </div>
      <div class="mb-2">
        <label class="form-label">Faskes</label>
        <input type="text" name="Faskes" class="form-control" required>
      </div>
      <div class="mb-2">
        <label class="form-label">Alamat</label>
        <textarea name="Alamat" class="form-control" rows="2" required></textarea>
      </div>
      <div class="mb-2">
        <label class="form-label">Longitude</label>
        <input type="text" name="Longitude" class="form-control" required>
      </div>
      <div class="mb-3">
        <label class="form-label">Latitude</label>
        <input type="text" name="Latitude" class="form-control" required>
      </div>
      <button type="submit" class="btn btn-primary btn-sm">Simpan</button>
      <a href="tabel.php" class="btn btn-secondary btn-sm">Kembali</a>
    </form>
  </div>
</body>
</html>