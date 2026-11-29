<?php
// Konten edukasi untuk index.php
require __DIR__.'/koneksi.php';

if (!function_exists('pastikan_tabel_karhutla_id')) {
    function pastikan_tabel_karhutla_id(PDO $d): void {
        try {
            $ada = $d->query("SHOW TABLES LIKE 'kebakaran_indonesia'")->fetchColumn();
            if (!$ada) {
                $d->exec("CREATE TABLE `kebakaran_indonesia` (
                    `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
                    `judul` varchar(150) NOT NULL,
                    `lokasi` varchar(120) NOT NULL,
                    `provinsi` varchar(80) NOT NULL,
                    `tahun` smallint(5) UNSIGNED NOT NULL,
                    `luas_terbakar_ha` decimal(10,2) DEFAULT NULL,
                    `korban_meninggal` int(10) UNSIGNED NOT NULL DEFAULT 0,
                    `korban_ispa_luka` int(10) UNSIGNED NOT NULL DEFAULT 0,
                    `warga_mengungsi` int(10) UNSIGNED NOT NULL DEFAULT 0,
                    `keterangan` text DEFAULT NULL,
                    PRIMARY KEY (`id`)
                ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci");

                $d->exec("INSERT INTO `kebakaran_indonesia`
                    (`judul`, `lokasi`, `provinsi`, `tahun`, `luas_terbakar_ha`, `korban_meninggal`, `korban_ispa_luka`, `warga_mengungsi`, `keterangan`) VALUES
                    ('Karhutla KHG Sungai Sebangau & Sekitarnya', 'Kab. Pulang Pisau & Kota Palangka Raya', 'Kalimantan Tengah', 2023, 18450.00, 2, 4820, 640, 'Kebakaran lahan gambut meluas saat puncak kemarau El Niño, memicu kabut asap pekat dan lonjakan kasus ISPA warga.'),
                    ('Kebakaran Lahan Gambut Ogan Komering Ilir', 'Kab. Ogan Komering Ilir (OKI)', 'Sumatera Selatan', 2023, 21300.50, 1, 6150, 890, 'Api bawah tanah (ground fire) membakar rawa gambut kering hingga jarak pandang di Palembang menurun drastis.'),
                    ('Karhutla Pesisir Kampar & Siak', 'Kab. Pelalawan, Siak & Kota Dumai', 'Riau', 2024, 9420.00, 0, 3290, 310, 'Pembukaan lahan dan angin kencang memicu titik panas beruntun di kawasan hidrologis gambut pesisir timur.'),
                    ('Kebakaran Hutan & Semak Kubu Raya', 'Kab. Kubu Raya & Ketapang', 'Kalimantan Barat', 2024, 7860.75, 1, 2410, 275, 'Pemadaman gabungan darat dan water bombing dilakukan untuk menahan rambatan api mendekati permukiman warga.')");
            }
        } catch (Throwable $e) {
            error_log('pastikan_tabel_karhutla_id: '.$e->getMessage());
        }
    }
}

try {
    $d = db();
    pastikan_tabel_karhutla_id($d);
    $q = fn($sql) => $d->query($sql)->fetchAll();
    out([
        'ok'                  => true,
        'jenis'               => $q('SELECT kelompok,nama,tingkat,deskripsi FROM jenis_kebakaran ORDER BY id'),
        'penyebab'            => $q('SELECT no_urut,judul,deskripsi FROM penyebab_karhutla ORDER BY no_urut'),
        'dampak'              => $q('SELECT jenis,judul,deskripsi FROM dampak_karhutla ORDER BY id'),
        'mitigasi'            => $q("SELECT fase,urutan,judul,deskripsi FROM mitigasi ORDER BY FIELD(fase,'pra','tanggap','pasca'),urutan"),
        'studi'               => $q('SELECT * FROM studi_kasus ORDER BY id'),
        'kebakaran_indonesia' => $q('SELECT * FROM kebakaran_indonesia ORDER BY tahun DESC, id DESC'),
        'tim'                 => $q('SELECT nama,nim,kelompok FROM tim_pengembang ORDER BY id'),
    ]);
} catch (Throwable $e) { gagal($e); }