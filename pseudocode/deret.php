<?php
    // Input
    $nilai_pertama = 5;
    $nilai_kedua = 8;
    $jumlah_elemen = 7;

    // Hitung selisih
    $selisih = $nilai_kedua - $nilai_pertama;

    // Set angka sekarang
    $angka_sekarang = $nilai_pertama;

    // Looping untuk cetak deret
    for ($i = 1; $i <= $jumlah_elemen; $i++) {
        echo $angka_sekarang . " ";
        $angka_sekarang = $angka_sekarang + $selisih;
    }
?>