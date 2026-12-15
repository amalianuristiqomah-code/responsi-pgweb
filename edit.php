<?php
// edit.php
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
if ($id <= 0) {
    header("Location: tabel.php");
    exit;
}

if ($_SERVER["REQUEST_METHOD"] === "POST") {
    $wilayah   = $_POST['Wilayah'];
    $faskes    = $_POST['Faskes'];
    $alamat    = $_POST['Alamat'];
    $longitude = $_POST['Longitude'];
    $latitude  = $_POST['Latitude'];

    $stmt = $conn->prepare("UPDATE faskes_jakarta SET Wilayah = ?, Faskes = ?, Alamat = ?, Longitude = ?, Latitude = ? WHERE ID = ?");
    $stmt->bind_param("sssssi", $wilayah, $faskes, $alamat, $longitude, $latitude, $id);
    $stmt->execute();

    header("Location: tabel.php?wilayah=" . urlencode($wilayah));
    exit;
}

$stmt = $conn->prepare("SELECT ID, Wilayah, Faskes, Alamat, Longitude, Latitude FROM faskes_jakarta WHERE ID = ?");
$stmt->bind_param("i", $id);
$stmt->execute();
$data = $stmt->get_result()->fetch_assoc();

if (!$data) {
    die("Data tidak ditemukan.");
}
?>
<!DOCTYPE html>
<html lang="id">
<head>
  <meta charset="UTF-8">
  <title>Edit Data Faskes</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="p-4">
  <div class="container" style="max-width: 640px;">
    <h4 class="mb-3">Edit Data Faskes (#<?= (int)$data['ID'] ?>)</h4>
    <form method="POST">
      <div class="mb-2">
        <label class="form-label">Wilayah</label>
        <input type="text" name="Wilayah" class="form-control" value="<?= htmlspecialchars($data['Wilayah']) ?>" required>
      </div>
      <div class="mb-2">
        <label class="form-label">Faskes</label>
        <input type="text" name="Faskes" class="form-control" value="<?= htmlspecialchars($data['Faskes']) ?>" required>
      </div>
      <div class="mb-2">
        <label class="form-label">Alamat</label>
        <textarea name="Alamat" class="form-control" rows="2" required><?= htmlspecialchars($data['Alamat']) ?></textarea>
      </div>
      <div class="mb-2">
        <label class="form-label">Longitude</label>
        <input type="text" name="Longitude" class="form-control" value="<?= htmlspecialchars($data['Longitude']) ?>" required>
      </div>
      <div class="mb-3">
        <label class="form-label">Latitude</label>
        <input type="text" name="Latitude" class="form-control" value="<?= htmlspecialchars($data['Latitude']) ?>" required>
      </div>
      <button type="submit" class="btn btn-primary btn-sm">Update</button>
      <a href="tabel.php" class="btn btn-secondary btn-sm">Batal</a>
    </form>
  </div>
</body>
</html>