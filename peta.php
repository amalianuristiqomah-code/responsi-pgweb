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

$wilayah = isset($_GET['wilayah']) ? trim($_GET['wilayah']) : 'Semua';

if ($wilayah !== '' && $wilayah !== 'Semua') {
    $stmt = $conn->prepare("SELECT ID, Wilayah, Faskes, Alamat, Longitude, Latitude FROM faskes_jakarta WHERE Wilayah = ? ORDER BY ID ASC");
    $stmt->bind_param("s", $wilayah);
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
  <title>Peta Interaktif Faskes DKI Jakarta</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <link rel="stylesheet" href="https://unpkg.com/leaflet@1.9.4/dist/leaflet.css">
  <link rel="stylesheet" href="https://unpkg.com/leaflet.markercluster@1.5.3/dist/MarkerCluster.css">
  <link rel="stylesheet" href="https://unpkg.com/leaflet.markercluster@1.5.3/dist/MarkerCluster.Default.css">
  <style>
    #map { height: 76vh; width: 100%; border-radius: 10px; }
  </style>
</head>
<body class="bg-light">

  <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container">
      <a class="navbar-brand fw-bold" href="index.php">WebGIS Faskes Jakarta</a>
      <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navMenu">
        <span class="navbar-toggler-icon"></span>
      </button>
      <div class="collapse navbar-collapse" id="navMenu">
        <ul class="navbar-nav ms-auto">
          <li class="nav-item"><a class="nav-link" href="index.php">Landing Page</a></li>
          <li class="nav-item"><a class="nav-link active" href="peta.php">Peta Interaktif</a></li>
          <li class="nav-item"><a class="nav-link" href="tabel.php">Tabel Database</a></li>
        </ul>
      </div>
    </div>
  </nav>

  <div class="container my-4">
    <div class="row g-2 mb-3 align-items-center">
      <div class="col-md-4">
        <form method="GET">
          <select name="wilayah" class="form-select" onchange="this.form.submit()">
            <option value="Semua" <?= $wilayah === 'Semua' ? 'selected' : '' ?>>Semua Wilayah</option>
            <option value="Jakarta Pusat" <?= $wilayah === 'Jakarta Pusat' ? 'selected' : '' ?>>Jakarta Pusat</option>
            <option value="Jakarta Utara" <?= $wilayah === 'Jakarta Utara' ? 'selected' : '' ?>>Jakarta Utara</option>
            <option value="Jakarta Barat" <?= $wilayah === 'Jakarta Barat' ? 'selected' : '' ?>>Jakarta Barat</option>
            <option value="Jakarta Selatan" <?= $wilayah === 'Jakarta Selatan' ? 'selected' : '' ?>>Jakarta Selatan</option>
            <option value="Jakarta Timur" <?= $wilayah === 'Jakarta Timur' ? 'selected' : '' ?>>Jakarta Timur</option>
          </select>
        </form>
      </div>
      <div class="col-md-8 text-md-end text-muted small">
        Tabel: `responsi.faskes_jakarta` • GeoServer WMS • Leaflet MarkerCluster
      </div>
    </div>

    <div id="map"></div>
  </div>

  <script src="https://unpkg.com/leaflet@1.9.4/dist/leaflet.js"></script>
  <script src="https://unpkg.com/leaflet.markercluster@1.5.3/dist/leaflet.markercluster.js"></script>
  <script>
    const dataFaskes = <?= json_encode($rows) ?>;
    const map = L.map('map').setView([-6.2088, 106.8456], 11);

    const osm = L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
      attribution: '&copy; OpenStreetMap contributors'
    }).addTo(map);

    // Sesuaikan URL workspace & layer WMS di GeoServer lokal kamu
    const wmsAdmin = L.tileLayer.wms('http://localhost:8080/geoserver/responsi/wms', {
      layers: 'responsi:batas_admin_jakarta',
      format: 'image/png',
      transparent: true,
      attribution: 'GeoServer WMS'
    }).addTo(map);

    const clusterGroup = L.markerClusterGroup();
    const bounds = [];

    dataFaskes.forEach(item => {
      const lat = parseFloat(item.Latitude);
      const lng = parseFloat(item.Longitude);
      if (isNaN(lat) || isNaN(lng)) return;

      bounds.push([lat, lng]);
      const marker = L.marker([lat, lng]).bindPopup(`
        <strong>${item.Faskes}</strong><br>
        <span>Wilayah: ${item.Wilayah}</span><br>
        <span>Alamat: ${item.Alamat}</span>
      `);
      clusterGroup.addLayer(marker);
    });

    map.addLayer(clusterGroup);

    L.control.layers(
      { "OpenStreetMap": osm },
      { "Batas Administrasi (WMS)": wmsAdmin, "Sebaran Faskes": clusterGroup }
    ).addTo(map);

    if (bounds.length > 0) {
      map.fitBounds(bounds, { padding: [30, 30] });
    }
  </script>
</body>
</html>