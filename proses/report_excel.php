<?php
// 1. Definisikan Koneksi
require '../config/koneksi.php';

// 2. Tentukan Nama File
$filename = "Laporan_Stok_Sesuai_Format_" . date('Ymd_His') . ".xls";

// 3. Header agar browser mengenali ini sebagai file Excel
header("Content-Type: application/vnd-ms-excel");
header("Content-Disposition: attachment; filename=\"$filename\"");

// 4. Query Data (Join tabel untuk mendapatkan nama jenis, lokasi, dan status)
$sql = "SELECT b.*, j.nama_jenis, l.nama_lokasi, s.nama_status 
        FROM tbl_barang b
        LEFT JOIN tbl_jenis j ON b.id_jenis = j.id_jenis
        LEFT JOIN tbl_lokasi l ON b.id_lokasi = l.id_lokasi
        LEFT JOIN tbl_status s ON b.id_status = s.id_status
        ORDER BY b.id_barang DESC";

$result = $conn->query($sql);
?>

<!DOCTYPE html>
<html>
<head>
    <title>Laporan Stok</title>
    <style>
        body { font-family: Arial, sans-serif; font-size: 12px; }
        table { width: 100%; border-collapse: collapse; }
        th, td { border: 1px solid #000; padding: 5px; vertical-align: middle; }
        
        /* Style Header Sesuai Foto (Bold, Center) */
        th { 
            background-color: #f2f2f2; /* Warna abu muda */
            font-weight: bold; 
            text-align: center;
            text-transform: uppercase; /* Huruf Kapital Semua */
            height: 40px;
        }

        /* Format teks agar kode barang (misal 001) tidak berubah jadi angka 1 */
        .text-mode { mso-number-format:"\@"; }
        
        /* Alignment Isi Tabel */
        .center { text-align: center; }
        .left { text-align: left; }
    </style>
</head>
<body>

    <h3 style="text-align: center;">LAPORAN DATA BARANG</h3>

    <table>
        <thead>
            <tr>
                <th width="5%">NO</th>
                <th width="15%">KODE</th>
                <th width="15%">JENIS BARANG</th>
                <th width="25%">SPEK DAN TYPE</th>
                <th width="10%">STATUS BARANG</th>
                <th width="15%">LOKASI SAAT INI</th>
                <th width="15%">KETERANGAN</th>
            </tr>
        </thead>
        <tbody>
            <?php 
            $no = 1;
            if ($result->num_rows > 0) {
                while ($row = $result->fetch_assoc()) : 
                    // Menyiapkan variabel agar kode lebih rapi
                    $kode   = htmlspecialchars($row['kode_barang']);
                    // Jika di database nama_jenis kosong, tampilkan '-'
                    $jenis  = !empty($row['nama_jenis']) ? htmlspecialchars($row['nama_jenis']) : '-'; 
                    // Menggabungkan Nama Barang + Spesifikasi agar kolom 'SPEK DAN TYPE' lebih lengkap
                    // Atau hanya spesifikasi saja sesuai kebutuhan. Di sini saya gabung biar informatif.
                    $spek   = "<strong>" . htmlspecialchars($row['nama_barang']) . "</strong> " . htmlspecialchars($row['spesifikasi']);
                    
                    $status = htmlspecialchars($row['nama_status']);
                    $lokasi = htmlspecialchars($row['nama_lokasi']);
                    $ket    = htmlspecialchars($row['keterangan']);
            ?>
                <tr>
                    <td class="center"><?= $no++; ?></td>
                    <td class="left text-mode"><?= $kode; ?></td>
                    <td class="left"><?= $jenis; ?></td>
                    <td class="left"><?= $spek; ?></td> <td class="center"><?= $status; ?></td>
                    <td class="center"><?= $lokasi; ?></td>
                    <td class="left"><?= $ket; ?></td>
                </tr>
            <?php 
                endwhile;
            } else {
                echo "<tr><td colspan='7' class='center'>Data Barang Kosong</td></tr>";
            }
            ?>
        </tbody>
    </table>

</body>
</html>