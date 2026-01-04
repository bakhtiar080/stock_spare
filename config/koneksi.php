<?php

define('BASE_URL', 'http://localhost/Stock_spare/');
$db_host = 'localhost';
$db_user = 'root';
$db_pass = "";
$db_name = 'stock_spare';

$conn = new mysqli($db_host, $db_user, $db_pass, $db_name);

if($conn->connect_error){
    die("Koneksi gagal : " . $conn->connect_error);
}

?>