<?php
require '../../includes/header.php';

// --- BAGIAN 1: QUERY DATA (DIREVISI) ---
// Logika: Ambil semua jenis dari tbl_jenis (Primary), lalu hitung barangnya (Left Join)
// Kondisi 'status_stok = ada' dipindahkan ke dalam ON agar jenis yang kosong tidak terfilter hilang
$sql = "SELECT j.nama_jenis, COUNT(b.id_barang) as total 
        FROM tbl_jenis j
        LEFT JOIN tbl_barang b ON j.id_jenis = b.id_jenis AND b.status_stok = 'ada'
        GROUP BY j.id_jenis, j.nama_jenis
        ORDER BY total DESC"; 

$result = $conn->query($sql);

// Menyiapkan array untuk Chart.js
$label_jenis = [];
$data_total = [];

while ($row = $result->fetch_assoc()) {
    $label_jenis[] = $row['nama_jenis'];
    $data_total[] = $row['total'];
}

// while ($row = $result->fetch_assoc()) {
//     // Jika nama jenis kosong (mungkin terhapus), ganti jadi 'Tanpa Kategori'
//     $label_jenis[] = $row['nama_jenis'] ? $row['nama_jenis'] : 'Tanpa Kategori';
//     $data_total[] = $row['total'];
// }
?>

<div class="container-fluid">

    <div class="d-sm-flex align-items-center justify-content-between mb-4">
        <h1 class="h3 mb-0 text-gray-800">Grafik Statistik Barang</h1>
        <a href="table.php" class="btn btn-sm btn-secondary shadow-sm">
            <i class="fas fa-arrow-left fa-sm text-white-50"></i> Kembali ke Tabel
        </a>
    </div>

    <div class="row">

        <div class="col-xl-8 col-lg-7">
            <div class="card shadow mb-4">
                <div class="card-header py-3 d-flex flex-row align-items-center justify-content-between">
                    <h6 class="m-0 font-weight-bold text-primary">Jumlah Stok per Jenis</h6>
                </div>
                <div class="card-body">
                    <div class="chart-bar">
                        <canvas id="myBarChart"></canvas>
                    </div>
                </div>
            </div>
        </div>

        <div class="col-xl-4 col-lg-5">
            <div class="card shadow mb-4">
                <div class="card-header py-3">
                    <h6 class="m-0 font-weight-bold text-primary">Rincian Angka</h6>
                </div>
                <div class="card-body">
                    <div class="table-responsive">
                        <table class="table table-bordered table-sm" width="100%" cellspacing="0">
                            <thead>
                                <tr>
                                    <th>Jenis Barang</th>
                                    <th class="text-center">Jumlah</th>
                                </tr>
                            </thead>
                            <tbody>
                                <?php 
                                // Kita reset pointer data karena sudah diloop di atas
                                $result->data_seek(0); 
                                $grand_total = 0;
                                while ($row = $result->fetch_assoc()) : 
                                    $grand_total += $row['total'];
                                ?>
                                <tr>
                                    <td><?= $row['nama_jenis'] ? $row['nama_jenis'] : 'Tanpa Kategori'; ?></td>
                                    <td class="text-center font-weight-bold"><?= $row['total']; ?></td>
                                </tr>
                                <?php endwhile; ?>
                            </tbody>
                            <tfoot class="bg-light">
                                <tr>
                                    <th class="text-right">Total Aset</th>
                                    <th class="text-center"><?= $grand_total; ?></th>
                                </tr>
                            </tfoot>
                        </table>
                    </div>
                    <p class="small text-muted mt-3">* Data dihitung berdasarkan stok fisik yang statusnya 'ada'.</p>
                </div>
            </div>
        </div>
    </div>

</div>

<?php require '../../includes/footer.php'; ?>

<script src="https://cdn.jsdelivr.net/npm/chart.js"></script> 

<script>
// Mengambil data PHP yang sudah di-encode ke JSON
var labelData = <?php echo json_encode($label_jenis); ?>;
var valueData = <?php echo json_encode($data_total); ?>;

// Pengaturan Chart
var ctx = document.getElementById("myBarChart");
var myBarChart = new Chart(ctx, {
  type: 'bar',
  data: {
    labels: labelData,
    datasets: [{
      label: "Jumlah Unit",
      backgroundColor: "#4e73df", // Warna Batang (Biru SB Admin)
      hoverBackgroundColor: "#2e59d9",
      borderColor: "#4e73df",
      data: valueData,
    }],
  },
  options: {
    maintainAspectRatio: false,
    layout: {
      padding: { left: 10, right: 25, top: 25, bottom: 0 }
    },
    scales: {
      xAxes: [{
        gridLines: { display: false, drawBorder: false },
        ticks: { maxTicksLimit: 6 },
        maxBarThickness: 25,
      }],
      yAxes: [{
        ticks: {
          min: 0,
          padding: 10,
          // Memastikan angka sumbu Y tidak pecahan (misal 1.5)
          callback: function(value, index, values) {
            if (Math.floor(value) === value) { return value; }
          }
        },
        gridLines: {
          color: "rgb(234, 236, 244)",
          zeroLineColor: "rgb(234, 236, 244)",
          drawBorder: false,
          borderDash: [2],
          zeroLineBorderDash: [2]
        }
      }],
    },
    legend: { display: false },
    tooltips: {
      titleMarginBottom: 10,
      titleFontColor: '#6e707e',
      titleFontSize: 14,
      backgroundColor: "rgb(255,255,255)",
      bodyFontColor: "#858796",
      borderColor: '#dddfeb',
      borderWidth: 1,
      xPadding: 15,
      yPadding: 15,
      displayColors: false,
      caretPadding: 10,
    },
  }
});
</script>