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

$totalRes = $conn->query("SELECT COUNT(*) AS total FROM faskes_jakarta");
$totalFaskes = $totalRes ? (int)$totalRes->fetch_assoc()['total'] : 0;

$wilayahRes = $conn->query("SELECT Wilayah, COUNT(*) AS jumlah FROM faskes_jakarta GROUP BY Wilayah ORDER BY Wilayah ASC");
$rekapWilayah = [];
if ($wilayahRes) {
    while ($w = $wilayahRes->fetch_assoc()) {
        $rekapWilayah[] = $w;
    }
}
?>
<!DOCTYPE html>
<html lang="id">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>WebGIS Tematik Kesehatan — Faskes DKI Jakarta</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
  <style>
    .hero-section {
      background: linear-gradient(135deg, #c6214d 0%, #d68de3 100%);
      color: #ffffff;
      padding: 64px 0;
    }
    .stat-card {
      border: 1px solid #e2e8f0;
      border-radius: 10px;
      background: #ffffff;
    }
  </style>
</head>
<body class="bg-light">

  <nav class="navbar navbar-expand-lg navbar-dark bg-dark sticky-top">
    <div class="container">
      <a class="navbar-brand fw-bold" href="index.php">
        <i class="bi bi-hospital"></i> WebGIS Faskes Jakarta</a>
      <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navMenu">
        <span class="navbar-toggler-icon"></span>
      </button>
      <div class="collapse navbar-collapse" id="navMenu">
      <ul class="navbar-nav ms-auto gap-1">
        <li class="nav-item">
          <a class="nav-link active" href="index.php">
            <i class="bi bi-house-door me-1"></i>Home
          </a>
        </li>
        <li class="nav-item">
          <a class="nav-link" href="peta.php">
            <i class="bi bi-map me-1"></i>Peta Interaktif
          </a>
        </li>
        <li class="nav-item">
          <a class="nav-link" href="tabel.php">
            <i class="bi bi-table me-1"></i>Tabel Database
          </a>
        </li>
      </ul>
    </div>
  </div>
</nav>

  <header class="hero-section">
    <div class="container">
      <div class="row align-items-center g-4">
        <div class="col-lg-8">
          <span class="badge bg-light text-dark mb-2">Tema Kesehatan • Praktikum PG Web</span>
          <h1 class="display-5 fw-bold mb-3">Pemetaan Spasial Fasilitas Kesehatan DKI Jakarta</h1>
          <p class="lead mb-4">
            Visualisasi interaktif sebaran fasilitas kesehatan berbasis data Surveilans Dinkes DKI Jakarta
            menggunakan MySQL, GeoServer WMS, dan Leaflet JS.
          </p>
          <div class="d-flex flex-wrap gap-2">
            <a href="peta.php" class="btn btn-light btn-lg text-dark fw-semibold">Buka Peta Interaktif</a>
            <a href="tabel.php" class="btn btn-outline-light btn-lg">Lihat Tabel Data</a>
          </div>
        </div>
        <div class="col-lg-4">
          <div class="stat-card text-dark p-4 shadow-sm">
            <div class="text-muted small">Total Data Faskes Tersimpan</div>
            <div class="display-6 fw-bold text-dark my-1"><?= $totalFaskes ?></div>
            <div class="small text-muted">Database: `responsi.faskes_jakarta`</div>
          </div>
        </div>
      </div>
    </div>
  </header>

  <main class="container my-5">
    <h2 class="h4 fw-bold mb-3">Ringkasan Data per Wilayah</h2>
    <div class="row g-3">
      <?php foreach ($rekapWilayah as $item): ?>
        <div class="col-sm-6 col-md-4 col-lg-3">
          <div class="stat-card p-3 h-100">
            <div class="fw-semibold"><?= htmlspecialchars($item['Wilayah']) ?></div>
            <div class="fs-4 fw-bold text-dark mt-1"><?= (int)$item['jumlah'] ?> <span class="fs-6 fw-normal text-muted">faskes</span></div>
            <a href="tabel.php?wilayah=<?= urlencode($item['Wilayah']) ?>" class="small text-decoration-none">Lihat tabel &rarr;</a>
          </div>
        </div>
      <?php endforeach; ?>
    </div>
  </main>

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>