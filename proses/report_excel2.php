<?php
// 1. Definisikan Koneksi
require '../config/koneksi.php';

// 2. Nama File Output
$filename = "Laporan_Pergerakan_Bulanan_" . date('Ymd_His') . ".xls";

// 3. Header Excel
header("Content-Type: application/vnd-ms-excel");
header("Content-Disposition: attachment; filename=\"$filename\"");

// 4. Query Data
// Tetap urutkan berdasarkan tanggal agar bulan yang sama berkumpul
$sql = "SELECT t.*, 
               b.kode_barang, b.nama_barang, b.spesifikasi, 
               j.nama_jenis, 
               l.nama_lokasi 
        FROM tbl_transaksi_keluar t
        LEFT JOIN tbl_barang b ON t.id_barang = b.id_barang
        LEFT JOIN tbl_jenis j ON b.id_jenis = j.id_jenis
        LEFT JOIN tbl_lokasi l ON b.id_lokasi = l.id_lokasi
        ORDER BY t.tgl_keluar DESC, t.id_transaksi DESC";

$result = $conn->query($sql);
?>

<!DOCTYPE html>
<html>
<head>
    <title>Laporan Pergerakan Barang</title>
    <style>
        body { font-family: Arial, sans-serif; font-size: 12px; }
        table { width: 100%; border-collapse: collapse; }
        th, td { border: 1px solid #000; padding: 6px; vertical-align: middle; }
        
        /* Style Header Kolom */
        th { 
            background-color: #f2f2f2;
            font-weight: bold; 
            text-align: center;
            text-transform: uppercase;
            height: 35px;
        }

        /* Style untuk Header Grouping (Bulan) */
        .group-header {
            background-color: #ffff99; /* Warna Kuning */
            font-weight: bold;
            font-size: 14px;
            text-align: left;
            padding: 8px;
            text-transform: uppercase;
        }

        .text-mode { mso-number-format:"\@"; }
        .center { text-align: center; }
        .left { text-align: left; }
    </style>
</head>
<body>

    <h3 style="text-align: center; text-transform: uppercase;">
        LAPORAN PERGERAKAN BARANG (GROUP BY BULAN)
    </h3>

    <table>
        <thead>
            <tr>
                <th width="5%">NO</th>
                <th width="10%">KODE</th>
                <th width="15%">JENIS BARANG</th>
                <th width="25%">SPEK DAN TYPE</th>
                <th width="10%">ASAL BARANG</th> 
                <th width="15%">PENERIMA</th>
                <th width="10%">TANGGAL KELUAR</th> <th width="10%">KETERANGAN</th>
            </tr>
        </thead>
        <tbody>
            <?php 
            // Variabel Logika Grouping
            $current_month = ""; 
            $no = 1;

            if ($result && $result->num_rows > 0) {
                while ($row = $result->fetch_assoc()) : 
                    
                    // Ambil Tanggal Database
                    $tgl_raw = $row['tgl_keluar'];
                    
                    // 1. Ambil format BULAN & TAHUN saja untuk grouping (Contoh: January 2026)
                    $month_check = date('F Y', strtotime($tgl_raw));
                    
                    // 2. Ambil format TANGGAL LENGKAP untuk isi tabel (Contoh: 04-01-2026)
                    $tgl_display = date('d-m-Y', strtotime($tgl_raw));

                    // --- LOGIKA GROUPING ---
                    // Jika Bulan baris ini BEDA dengan Bulan baris sebelumnya -> Buat Header Baru
                    if ($month_check != $current_month) {
                        echo "<tr>
                                <td colspan='8' class='group-header'>
                                    PERIODE: " . $month_check . "
                                </td>
                              </tr>";
                        
                        $current_month = $month_check; // Update penanda bulan
                        $no = 1; // Reset nomor urut jadi 1 lagi tiap ganti bulan
                    }

                    // -- Data Lainnya --
                    $kode   = htmlspecialchars($row['kode_barang']);
                    $jenis  = !empty($row['nama_jenis']) ? htmlspecialchars($row['nama_jenis']) : '-';
                    $spek   = "<strong>" . htmlspecialchars($row['nama_barang']) . "</strong><br>" . htmlspecialchars($row['spesifikasi']);
                    $asal   = !empty($row['nama_lokasi']) ? htmlspecialchars($row['nama_lokasi']) : '-';
                    $guna   = !empty($row['penerima']) ? htmlspecialchars($row['penerima']) : '-';
                    $ket    = !empty($row['keterangan']) ? htmlspecialchars($row['keterangan']) : '-';
            ?>
                <tr>
                    <td class="center"><?= $no++; ?></td>
                    <td class="left text-mode"><?= $kode; ?></td>
                    <td class="left"><?= $jenis; ?></td>
                    <td class="left"><?= $spek; ?></td>
                    <td class="center"><?= $asal; ?></td>
                    <td class="left"><?= $guna; ?></td>
                    <td class="center"><?= $tgl_display; ?></td> <td class="left"><?= $ket; ?></td>
                </tr>
            <?php 
                endwhile;
            } else {
                echo "<tr><td colspan='8' class='center'>Belum ada data barang keluar.</td></tr>";
            }
            ?>
        </tbody>
    </table>

</body>
</html>