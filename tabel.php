<?php
$host = "localhost";
$user = "root";
$pass = "";
$db   = "responsi";

$conn = new mysqli($host, $user, $pass, $db);
$conn->set_charset("utf8mb4");

if ($conn->connect_error) {
    die("Koneksi database gagal: " . $conn->connect_error);
}

$wilayahFilter = isset($_GET['wilayah']) ? trim($_GET['wilayah']) : 'Jakarta Timur';

if ($wilayahFilter !== '' && $wilayahFilter !== 'Semua') {
    $stmt = $conn->prepare("SELECT ID, Wilayah, Faskes, Alamat, Longitude, Latitude FROM faskes_jakarta WHERE Wilayah = ? ORDER BY ID ASC");
    $stmt->bind_param("s", $wilayahFilter);
    $stmt->execute();
    $result = $stmt->get_result();
} else {
    $result = $conn->query("SELECT ID, Wilayah, Faskes, Alamat, Longitude, Latitude FROM faskes_jakarta ORDER BY ID ASC");
}

$rows = [];
while ($row = $result->fetch_assoc()) {
    $rows[] = $row;
}
?>
<!DOCTYPE html>
<html lang="id">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Tabel Data Fasilitas Kesehatan</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <link rel="stylesheet" href="https://unpkg.com/leaflet@1.9.4/dist/leaflet.css">
  <style>
    body {
      background-color: #ffffff;
      color: #111111;
      font-family: Arial, Helvetica, sans-serif;
    }
    #map {
      height: 350px;
      width: 100%;
      border-bottom: 1px solid #cccccc;
    }
    .section-wrap {
      padding: 18px 24px 36px 24px;
    }
    .section-title {
      font-size: 20px;
      font-weight: 600;
      margin-bottom: 10px;
    }
    .input-link {
      display: inline-block;
      margin-bottom: 14px;
      font-size: 15px;
    }
    .table-faskes {
      width: 100%;
      border-collapse: collapse;
      font-size: 14px;
    }
    .table-faskes th,
    .table-faskes td {
      border: 1px solid #888888;
      padding: 4px 8px;
      vertical-align: middle;
    }
    .table-faskes th {
      background-color: #f4f4f4;
      font-weight: 700;
      text-align: center;
    }
    .num-col {
      text-align: right;
      white-space: nowrap;
    }
    .center-col {
      text-align: center;
      white-space: nowrap;
    }
    .aksi-link {
      text-decoration: underline;
      margin: 0 2px;
    }
  </style>
</head>
<body>

  <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container">
      <a class="navbar-brand fw-bold" href="index.php">WebGIS Faskes Jakarta</a>
      <div class="navbar-nav ms-auto">
        <a class="nav-link" href="index.php">Landing Page</a>
        <a class="nav-link" href="peta.php">Peta Interaktif</a>
        <a class="nav-link active" href="tabel.php">Tabel Database</a>
      </div>
    </div>
  </nav>

  <div id="map"></div>

  <div class="section-wrap">
    <div class="d-flex flex-wrap justify-content-between align-items-center gap-2 mb-1">
      <div class="section-title mb-0">
        Data Fasilitas Kesehatan <?= htmlspecialchars($wilayahFilter ?: 'Semua Wilayah') ?>
      </div>
      <form method="GET" class="d-flex align-items-center gap-2">
        <select name="wilayah" class="form-select form-select-sm" onchange="this.form.submit()">
          <option value="Semua" <?= $wilayahFilter === 'Semua' ? 'selected' : '' ?>>Semua Wilayah</option>
          <option value="Jakarta Pusat" <?= $wilayahFilter === 'Jakarta Pusat' ? 'selected' : '' ?>>Jakarta Pusat</option>
          <option value="Jakarta Utara" <?= $wilayahFilter === 'Jakarta Utara' ? 'selected' : '' ?>>Jakarta Utara</option>
          <option value="Jakarta Barat" <?= $wilayahFilter === 'Jakarta Barat' ? 'selected' : '' ?>>Jakarta Barat</option>
          <option value="Jakarta Selatan" <?= $wilayahFilter === 'Jakarta Selatan' ? 'selected' : '' ?>>Jakarta Selatan</option>
          <option value="Jakarta Timur" <?= $wilayahFilter === 'Jakarta Timur' ? 'selected' : '' ?>>Jakarta Timur</option>
        </select>
      </form>
    </div>

    <a href="input.php" class="input-link">Input</a>

    <div class="table-responsive">
      <table class="table-faskes">
        <thead>
          <tr>
            <th>ID</th>
            <th>Wilayah</th>
            <th>Faskes</th>
            <th>Alamat</th>
            <th>Longitude</th>
            <th>Latitude</th>
            <th>Aksi</th>
          </tr>
        </thead>
        <tbody>
          <?php if (count($rows) > 0): ?>
            <?php foreach ($rows as $r): ?>
              <tr>
                <td class="num-col"><?= (int)$r['ID'] ?></td>
                <td><?= htmlspecialchars($r['Wilayah']) ?></td>
                <td><?= htmlspecialchars($r['Faskes']) ?></td>
                <td><?= htmlspecialchars($r['Alamat']) ?></td>
                <td class="num-col"><?= htmlspecialchars($r['Longitude']) ?></td>
                <td class="num-col"><?= htmlspecialchars($r['Latitude']) ?></td>
                <td class="center-col">
                  <a href="hapus.php?id=<?= (int)$r['ID'] ?>" class="aksi-link" onclick="return confirm('Yakin ingin menghapus data ini?')">hapus</a>
                  <a href="edit.php?id=<?= (int)$r['ID'] ?>" class="aksi-link">edit</a>
                </td>
              </tr>
            <?php endforeach; ?>
          <?php else: ?>
            <tr>
              <td colspan="7" class="text-center py-3">Belum ada data pada wilayah ini.</td>
            </tr>
          <?php endif; ?>
        </tbody>
      </table>
    </div>
  </div>

  <script src="https://unpkg.com/leaflet@1.9.4/dist/leaflet.js"></script>
  <script>
    const faskesData = <?= json_encode($rows) ?>;
    const defaultCenter = faskesData.length > 0
      ? [parseFloat(faskesData[0].Latitude), parseFloat(faskesData[0].Longitude)]
      : [-6.2250, 106.9004];

    const map = L.map('map').setView(defaultCenter, 12);

    L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
      attribution: '&copy; OpenStreetMap contributors'
    }).addTo(map);

    const bounds = [];
    faskesData.forEach(item => {
      const lat = parseFloat(item.Latitude);
      const lng = parseFloat(item.Longitude);
      if (!isNaN(lat) && !isNaN(lng)) {
        bounds.push([lat, lng]);
        L.marker([lat, lng])
          .addTo(map)
          .bindPopup(`<b>${item.Faskes}</b><br>${item.Wilayah}<br><small>${item.Alamat}</small>`);
      }
    });

    if (bounds.length > 1) {
      map.fitBounds(bounds, { padding: [25, 25] });
    }
  </script>
</body>
</html>