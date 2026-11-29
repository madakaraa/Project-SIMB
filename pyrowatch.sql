-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 29 Nov 2026 pada 02.49
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `pyrowatch`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `dampak_karhutla`
--

CREATE TABLE `dampak_karhutla` (
  `id` int(10) UNSIGNED NOT NULL,
  `jenis` enum('negatif','positif') NOT NULL,
  `judul` varchar(100) NOT NULL,
  `deskripsi` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `dampak_karhutla`
--

INSERT INTO `dampak_karhutla` (`id`, `jenis`, `judul`, `deskripsi`) VALUES
(1, 'negatif', 'Kerusakan Ekosistem', 'Musnahnya flora langka dan habitat satwa liar endemik (orangutan, harimau).'),
(2, 'negatif', 'Perubahan Iklim', 'Pelepasan gas rumah kaca masif mempercepat laju pemanasan global.'),
(3, 'negatif', 'Dampak Sosial', 'Warga kehilangan rumah, fasilitas publik tutup, aktivitas sosial lumpuh.'),
(4, 'negatif', 'Polusi Udara (ISPA)', 'Asap beracun (PM2.5) memicu lonjakan penyakit pernapasan, asma, dan iritasi mata.'),
(5, 'negatif', 'Kerugian Ekonomi', 'Lumpuhnya pertanian, penerbangan, pariwisata, serta biaya pemadaman triliunan.'),
(6, 'negatif', 'Bencana Lanjutan', 'Hutan gundul tak mampu menyerap air, memicu banjir bandang & longsor saat hujan.'),
(7, 'positif', 'Jaga Keanekaragaman', 'Membersihkan gulma invasif, memberi ruang tanaman asli tumbuh seimbang.'),
(8, 'positif', 'Habitat Baru', 'Kayu mati jadi sarang baru/sumber nutrisi bagi serangga dan burung tertentu.'),
(9, 'positif', 'Perkaya Nutrisi Tanah', 'Abu sisa bakaran kembalikan mineral (Kalium, Fosfor) ke tanah, percepat regenerasi.'),
(10, 'positif', 'Kontrol Bahan Bakar', 'Bakar serasah mati skala kecil mencegah penumpukan pemicu kebakaran raksasa.');

-- --------------------------------------------------------

--
-- Struktur dari tabel `jenis_kebakaran`
--

CREATE TABLE `jenis_kebakaran` (
  `id` int(10) UNSIGNED NOT NULL,
  `kelompok` enum('umum','kawasan','vertikal') NOT NULL,
  `nama` varchar(100) NOT NULL,
  `tingkat` varchar(30) DEFAULT NULL COMMENT 'Tingkat Atas / Permukaan / Bawah Tanah',
  `deskripsi` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `jenis_kebakaran`
--

INSERT INTO `jenis_kebakaran` (`id`, `kelompok`, `nama`, `tingkat`, `deskripsi`) VALUES
(1, 'umum', 'Pengertian Karhutla', NULL, 'Peristiwa terbakarnya vegetasi di suatu wilayah yang meluas secara tidak terkendali dan menimbulkan dampak kerugian ekologi, sosial, maupun ekonomi secara masif.'),
(2, 'kawasan', 'Kebakaran Hutan', NULL, 'Terjadi di dalam kawasan hutan yang didominasi oleh tegakan pepohonan alami, keanekaragaman flora liar, dan ekosistem primer/sekunder. Berdampak pada kerusakan habitat satwa.'),
(3, 'kawasan', 'Kebakaran Lahan', NULL, 'Terjadi di luar kawasan hutan, seperti area perkebunan (sawit/karet), lahan pertanian, rawa belukar, atau area kosong milik warga. Sering terkait pembukaan lahan.'),
(4, 'vertikal', 'Api Tajuk (Crown Fire)', 'Tingkat Atas', 'Membakar pucuk pohon tinggi dan melompat antar-pohon dengan bantuan angin. Paling spektakuler & sulit dipadamkan dari darat.'),
(5, 'vertikal', 'Api Permukaan (Surface Fire)', 'Permukaan', 'Membakar serasah dedaunan kering dan semak belukar di atas tanah. Umumnya pemicu awal, dipadamkan dengan sekat bakar.'),
(6, 'vertikal', 'Api Bawah (Ground Fire)', 'Bawah Tanah', 'Merambat perlahan di bawah tanah (lahan gambut tebal) tanpa nyala lidah api. Asap pekat, sangat sulit dideteksi & dipadamkan.');

-- --------------------------------------------------------

--
-- Struktur dari tabel `jenis_laporan`
--

CREATE TABLE `jenis_laporan` (
  `id` tinyint(3) UNSIGNED NOT NULL,
  `nama` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `jenis_laporan`
--

INSERT INTO `jenis_laporan` (`id`, `nama`) VALUES
(1, 'Api terbuka di permukaan lahan'),
(2, 'Asap mengepul dari celah tanah gambut'),
(3, 'Asap tebal memasuki permukiman'),
(5, 'Coba'),
(4, 'Lainnya');

-- --------------------------------------------------------

--
-- Struktur dari tabel `kategori_aqi`
--

CREATE TABLE `kategori_aqi` (
  `id` tinyint(3) UNSIGNED NOT NULL,
  `batas_atas` smallint(5) UNSIGNED DEFAULT NULL COMMENT 'NULL = tanpa batas atas',
  `label` varchar(60) NOT NULL,
  `warna_hex` char(7) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `kategori_aqi`
--

INSERT INTO `kategori_aqi` (`id`, `batas_atas`, `label`, `warna_hex`) VALUES
(1, 50, 'Baik', '#5fc27a'),
(2, 100, 'Sedang', '#e3d655'),
(3, 150, 'Tidak sehat bagi kelompok sensitif', '#f0a040'),
(4, 200, 'Tidak sehat', '#e8604a'),
(5, 300, 'Sangat tidak sehat', '#a05a9c'),
(6, NULL, 'Berbahaya', '#c23a5e');

-- --------------------------------------------------------

--
-- Struktur dari tabel `kebakaran_indonesia`
--

CREATE TABLE `kebakaran_indonesia` (
  `id` int(10) UNSIGNED NOT NULL,
  `judul` varchar(150) NOT NULL COMMENT 'Nama kejadian / wilayah karhutla',
  `lokasi` varchar(120) NOT NULL COMMENT 'Kabupaten / Kota / Kawasan',
  `provinsi` varchar(80) NOT NULL,
  `tahun` smallint(5) UNSIGNED NOT NULL,
  `luas_terbakar_ha` decimal(10,2) DEFAULT NULL COMMENT 'Estimasi luas terbakar (hektare)',
  `korban_meninggal` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `korban_ispa_luka` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `warga_mengungsi` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `keterangan` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `kebakaran_indonesia`
--

INSERT INTO `kebakaran_indonesia` (`id`, `judul`, `lokasi`, `provinsi`, `tahun`, `luas_terbakar_ha`, `korban_meninggal`, `korban_ispa_luka`, `warga_mengungsi`, `keterangan`) VALUES
(1, 'Karhutla KHG Sungai Sebangau & Sekitarnya', 'Kab. Pulang Pisau & Kota Palangka Raya', 'Kalimantan Tengah', 2023, 18450.00, 2, 4820, 640, 'Kebakaran lahan gambut meluas saat puncak kemarau El Ni?o, memicu kabut asap pekat dan lonjakan kasus ISPA warga.'),
(2, 'Kebakaran Lahan Gambut Ogan Komering Ilir', 'Kab. Ogan Komering Ilir (OKI)', 'Sumatera Selatan', 2023, 21300.50, 1, 6150, 890, 'Api bawah tanah (ground fire) membakar rawa gambut kering hingga jarak pandang di Palembang menurun drastis.'),
(3, 'Karhutla Pesisir Kampar & Siak', 'Kab. Pelalawan, Siak & Kota Dumai', 'Riau', 2024, 9420.00, 0, 3290, 310, 'Pembukaan lahan dan angin kencang memicu titik panas beruntun di kawasan hidrologis gambut pesisir timur.'),
(4, 'Kebakaran Hutan & Semak Kubu Raya', 'Kab. Kubu Raya & Ketapang', 'Kalimantan Barat', 2024, 7860.75, 1, 2410, 275, 'Pemadaman gabungan darat dan water bombing dilakukan untuk menahan rambatan api mendekati permukiman warga.');

-- --------------------------------------------------------

--
-- Struktur dari tabel `khg_koordinat`
--

CREATE TABLE `khg_koordinat` (
  `id` int(10) UNSIGNED NOT NULL,
  `khg_id` int(10) UNSIGNED NOT NULL,
  `urutan` smallint(5) UNSIGNED NOT NULL,
  `longitude` decimal(9,6) NOT NULL,
  `latitude` decimal(9,6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `khg_koordinat`
--

INSERT INTO `khg_koordinat` (`id`, `khg_id`, `urutan`, `longitude`, `latitude`) VALUES
(1, 1, 1, 113.000000, -2.200000),
(2, 1, 2, 113.900000, -2.300000),
(3, 1, 3, 114.000000, -3.000000),
(4, 1, 4, 113.400000, -3.300000),
(5, 1, 5, 112.900000, -2.900000),
(6, 2, 1, 101.600000, 0.200000),
(7, 2, 2, 102.400000, 0.200000),
(8, 2, 3, 102.500000, 0.900000),
(9, 2, 4, 101.900000, 1.100000),
(10, 2, 5, 101.500000, 0.700000),
(11, 3, 1, 109.200000, -0.500000),
(12, 3, 2, 109.800000, -0.500000),
(13, 3, 3, 109.900000, -0.100000),
(14, 3, 4, 109.400000, 0.200000),
(15, 3, 5, 109.100000, -0.200000),
(16, 4, 1, 103.700000, -1.200000),
(17, 4, 2, 104.300000, -1.200000),
(18, 4, 3, 104.400000, -1.800000),
(19, 4, 4, 103.900000, -2.000000),
(20, 4, 5, 103.600000, -1.600000),
(21, 5, 1, 105.000000, -2.800000),
(22, 5, 2, 105.900000, -2.900000),
(23, 5, 3, 106.100000, -3.500000),
(24, 5, 4, 105.400000, -3.700000),
(25, 5, 5, 104.900000, -3.300000);

-- --------------------------------------------------------

--
-- Struktur dari tabel `khg_zona`
--

CREATE TABLE `khg_zona` (
  `id` int(10) UNSIGNED NOT NULL,
  `nama` varchar(100) NOT NULL,
  `kedalaman_cm` smallint(5) UNSIGNED NOT NULL COMMENT 'Perkiraan kedalaman gambut (cm)',
  `provinsi` varchar(60) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `khg_zona`
--

INSERT INTO `khg_zona` (`id`, `nama`, `kedalaman_cm`, `provinsi`) VALUES
(1, 'KHG Sungai Sebangau', 300, 'Kalimantan Tengah'),
(2, 'KHG Kampar–Siak', 400, 'Riau'),
(3, 'KHG Kubu Raya', 350, 'Kalimantan Barat'),
(4, 'KHG Tanjung Jabung', 250, 'Jambi'),
(5, 'KHG Ogan Komering Ilir', 200, 'Sumatra Selatan');

-- --------------------------------------------------------

--
-- Struktur dari tabel `kota_aqi`
--

CREATE TABLE `kota_aqi` (
  `id` int(10) UNSIGNED NOT NULL,
  `nama` varchar(60) NOT NULL,
  `latitude` decimal(9,6) NOT NULL,
  `longitude` decimal(9,6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `kota_aqi`
--

INSERT INTO `kota_aqi` (`id`, `nama`, `latitude`, `longitude`) VALUES
(1, 'Banda Aceh', 5.550000, 95.320000),
(2, 'Medan', 3.590000, 98.670000),
(3, 'Padang', -0.950000, 100.350000),
(4, 'Pekanbaru', 0.510000, 101.450000),
(5, 'Dumai', 1.670000, 101.450000),
(6, 'Batam', 1.050000, 104.030000),
(7, 'Jambi', -1.610000, 103.610000),
(8, 'Bengkulu', -3.800000, 102.260000),
(9, 'Palembang', -2.990000, 104.760000),
(10, 'Pangkal Pinang', -2.130000, 106.110000),
(11, 'Bandar Lampung', -5.430000, 105.260000),
(12, 'Jakarta', -6.210000, 106.850000),
(13, 'Bandung', -6.910000, 107.610000),
(14, 'Semarang', -6.970000, 110.420000),
(15, 'Yogyakarta', -7.800000, 110.360000),
(16, 'Surabaya', -7.250000, 112.750000),
(17, 'Denpasar', -8.650000, 115.220000),
(18, 'Mataram', -8.580000, 116.120000),
(19, 'Kupang', -10.180000, 123.580000),
(20, 'Pontianak', -0.030000, 109.330000),
(21, 'Singkawang', 0.910000, 108.980000),
(22, 'Sintang', 0.080000, 111.490000),
(23, 'Pangkalan Bun', -2.680000, 111.620000),
(24, 'Sampit', -2.540000, 112.950000),
(25, 'Palangka Raya', -2.210000, 113.920000),
(26, 'Muara Teweh', -0.950000, 114.890000),
(27, 'Banjarmasin', -3.320000, 114.590000),
(28, 'Balikpapan', -1.240000, 116.830000),
(29, 'Samarinda', -0.500000, 117.150000),
(30, 'Tarakan', 3.300000, 117.630000),
(31, 'Manado', 1.470000, 124.840000),
(32, 'Gorontalo', 0.540000, 123.060000),
(33, 'Palu', -0.900000, 119.870000),
(34, 'Makassar', -5.150000, 119.430000),
(35, 'Kendari', -3.970000, 122.510000),
(36, 'Ternate', 0.790000, 127.380000),
(37, 'Ambon', -3.700000, 128.180000),
(38, 'Sorong', -0.880000, 131.260000),
(39, 'Jayapura', -2.530000, 140.720000),
(40, 'Merauke', -8.500000, 140.400000);

-- --------------------------------------------------------

--
-- Struktur dari tabel `laporan_warga`
--

CREATE TABLE `laporan_warga` (
  `id` int(10) UNSIGNED NOT NULL,
  `jenis_id` tinyint(3) UNSIGNED NOT NULL,
  `latitude` decimal(9,6) NOT NULL,
  `longitude` decimal(9,6) NOT NULL,
  `keterangan` text DEFAULT NULL COMMENT 'Detail situasi lapangan',
  `status` enum('belum_diverifikasi','terverifikasi','ditolak','selesai') NOT NULL DEFAULT 'belum_diverifikasi',
  `waktu_lapor` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `laporan_warga`
--

INSERT INTO `laporan_warga` (`id`, `jenis_id`, `latitude`, `longitude`, `keterangan`, `status`, `waktu_lapor`) VALUES
(1, 1, -7.734200, 138.841100, 'konsentrasi titik panas tertinggi', 'belum_diverifikasi', '2026-11-25 08:01:29'),
(2, 1, -7.963600, 139.801500, 'uji coba', 'terverifikasi', '2026-11-25 08:40:40'),
(3, 1, -2.499970, 114.845580, 'cek', 'belum_diverifikasi', '2026-11-25 08:55:13'),
(4, 1, -2.499970, 114.845580, '', 'belum_diverifikasi', '2026-11-25 08:55:13'),
(5, 1, -1.120530, 102.260740, 'tessss', 'ditolak', '2026-11-25 08:58:04');

-- --------------------------------------------------------

--
-- Struktur dari tabel `mitigasi`
--

CREATE TABLE `mitigasi` (
  `id` int(10) UNSIGNED NOT NULL,
  `fase` enum('pra','tanggap','pasca') NOT NULL,
  `urutan` tinyint(3) UNSIGNED NOT NULL,
  `judul` varchar(100) NOT NULL,
  `deskripsi` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `mitigasi`
--

INSERT INTO `mitigasi` (`id`, `fase`, `urutan`, `judul`, `deskripsi`) VALUES
(1, 'pra', 1, 'Pencegahan', 'Penegakan hukum tegas larangan bakar lahan dan sosialisasi metode pertanian tanpa bakar (zero burning).'),
(2, 'pra', 2, 'Deteksi Dini Hotspot', 'Memantau sebaran titik panas satelit BMKG untuk deteksi awal sebelum api membesar.'),
(3, 'pra', 3, 'Patroli Rawan', 'Pengerahan tim terpadu (Manggala Agni, TNI/Polri, MPA) di kawasan risiko tinggi kemarau.'),
(4, 'pra', 4, 'Edukasi Masyarakat', 'Penyuluhan tata kelola sekat bakar desa & bahaya karhutla bagi kesehatan dan ekonomi.'),
(5, 'tanggap', 1, 'Pemadaman Cepat', 'Operasi darat, water bombing helikopter, dan Teknologi Modifikasi Cuaca (TMC/Hujan Buatan).'),
(6, 'tanggap', 2, 'Evakuasi', 'Memindahkan warga rentan (balita/lansia) dari ancaman api langsung dan zona asap beracun.'),
(7, 'tanggap', 3, 'Perlindungan Asap', 'Distribusi masker N95, meliburkan sekolah, dan menyiapkan safe room berfiltrasi udara.'),
(8, 'tanggap', 4, 'Penanganan Medis', 'Membuka posko darurat ISPA, suplai oksigen, obat-obatan, serta logistik air bersih.'),
(9, 'pasca', 1, 'Rehabilitasi Lahan', 'Menstabilkan tanah bekas terbakar mencegah erosi dan sedimentasi parah saat hujan tiba.'),
(10, 'pasca', 2, 'Reboisasi', 'Menanam bibit pohon endemik (tahan api) untuk mengembalikan fungsi tutupan kanopi hutan.'),
(11, 'pasca', 3, 'Pemulihan Gambut', 'Restorasi hidrologis (rewetting) via sekat kanal (canal blocking) agar gambut kembali basah.'),
(12, 'pasca', 4, 'Pemantauan & Hukum', 'Awasi sisa bara tersembunyi & proses penegakan hukum bagi pelaku pembakaran sengaja.');

-- --------------------------------------------------------

--
-- Struktur dari tabel `pengukuran_aqi`
--

CREATE TABLE `pengukuran_aqi` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `kota_id` int(10) UNSIGNED NOT NULL,
  `us_aqi` smallint(5) UNSIGNED NOT NULL,
  `pm25` decimal(6,2) DEFAULT NULL COMMENT 'ug/m3',
  `waktu` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `penyebab_karhutla`
--

CREATE TABLE `penyebab_karhutla` (
  `id` int(10) UNSIGNED NOT NULL,
  `no_urut` tinyint(3) UNSIGNED NOT NULL,
  `judul` varchar(100) NOT NULL,
  `deskripsi` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `penyebab_karhutla`
--

INSERT INTO `penyebab_karhutla` (`id`, `no_urut`, `judul`, `deskripsi`) VALUES
(1, 1, 'Pembukaan Lahan (Bakar)', 'Metode tebas-bakar dipilih oknum karena dianggap cara tercepat & termurah membersihkan lahan, meski berisiko lepas kendali.'),
(2, 2, 'Kelalaian Manusia', 'Membuang puntung rokok sembarangan, api unggun tak padam tuntas, atau membakar sampah saat angin kencang.'),
(3, 3, 'Cuaca Panas & Kemarau', 'Suhu tinggi dan minim hujan (anomali El Niño) menyusutkan kadar air vegetasi, menjadikannya bahan bakar yang mudah terpercik.'),
(4, 4, 'Angin Kencang', 'Menyuplai oksigen berlimpah ke pusat api serta menerbangkan bara (firebrands), mempercepat penyebaran & lompatan api.'),
(5, 5, 'Lahan Gambut Kering', 'Drainase berlebihan mengeringkan gambut. Material organik ini berubah menjadi bahan bakar padat yang membara hingga ke kedalaman.'),
(6, 6, 'Sambaran Petir', 'Faktor murni alam berupa petir kering (dry lightning) tanpa hujan lebat dapat memicu api langsung di kawasan hutan terpencil.'),
(7, 7, 'Aktivitas Ilegal & Perambahan Hutan', 'Kegiatan illegal logging atau pembalakan liar yang meninggalkan sisa ranting kering serta pembukaan akses manusia ke dalam hutan rawan api.');

-- --------------------------------------------------------

--
-- Struktur dari tabel `studi_kasus`
--

CREATE TABLE `studi_kasus` (
  `id` int(10) UNSIGNED NOT NULL,
  `judul` varchar(150) NOT NULL,
  `lokasi` varchar(100) NOT NULL,
  `tahun` smallint(5) UNSIGNED NOT NULL,
  `sumber` varchar(150) DEFAULT NULL,
  `deskripsi` text NOT NULL,
  `gambar` varchar(255) DEFAULT NULL,
  `link_berita` varchar(500) DEFAULT NULL,
  `tipe_dominan` varchar(120) DEFAULT NULL,
  `faktor_pemicu` varchar(160) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `studi_kasus`
--

INSERT INTO `studi_kasus` (`id`, `judul`, `lokasi`, `tahun`, `sumber`, `deskripsi`, `gambar`, `link_berita`, `tipe_dominan`, `faktor_pemicu`) VALUES
(1, 'Kebakaran Dahsyat British Columbia', 'White Rock, Kanada', 2021, 'CTV News, 13 Juli 2021', 'Dokumentasi visual memperlihatkan kebakaran dahsyat melanda British Columbia. Dipicu gelombang panas ekstrem (heat dome), api membakar vegetasi konifer memicu Api Tajuk (Crown Fire). Ratusan insiden terjadi serentak, membuktikan api dapat merusak ekosistem luas dan menurunkan kualitas udara secara global lintas batas negara.', 'uploads/studi/karhutla-bc-2021.jpg', 'https://news.detik.com/foto-news/d-6805129/kobaran-api-yang-membakar-hutan-di-british-columbia-kanada', 'Api Tajuk (Crown Fire)', 'Gelombang Panas (Heat Dome)'),
(2, 'Kebakaran Hutan Kalimantan 2026', 'Kalimantan', 2026, 'BBC', 'Karhutla membara di lahan gambut Kalimantan Tengah, sengaja dibakar?', 'uploads/studi/studi-20261118-050804-8016176d.webp', 'https://www.bbc.com/indonesia/articles/cn8ey6p78ngo', NULL, 'Simpang Siur (?)');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tim_pengembang`
--

CREATE TABLE `tim_pengembang` (
  `id` int(10) UNSIGNED NOT NULL,
  `nama` varchar(100) NOT NULL,
  `nim` varchar(20) NOT NULL,
  `kelompok` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `tim_pengembang`
--

INSERT INTO `tim_pengembang` (`id`, `nama`, `nim`, `kelompok`) VALUES
(1, 'Yunita Rachmawati', '124250151', 'Kelompok 6'),
(2, 'Sayyira Ulhaq R.', '124250156', 'Kelompok 6'),
(3, 'Amalia Aryanti', '124250158', 'Kelompok 6'),
(4, 'Satria Arya M.', '124250160', 'Kelompok 6'),
(5, 'Farel Zepika M.', '124250163', 'Kelompok 6');

-- --------------------------------------------------------

--
-- Struktur dari tabel `titik_panas`
--

CREATE TABLE `titik_panas` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `longitude` decimal(9,6) NOT NULL,
  `latitude` decimal(9,6) NOT NULL,
  `frp` decimal(8,2) NOT NULL DEFAULT 0.00 COMMENT 'Fire Radiative Power (MW)',
  `confidence` enum('l','n','h') NOT NULL DEFAULT 'n' COMMENT 'l=rendah, n=sedang, h=tinggi',
  `tgl_akuisisi` date NOT NULL,
  `jam_akuisisi` char(4) NOT NULL COMMENT 'HHMM (UTC) dari kolom acq_time',
  `satelit` varchar(10) DEFAULT NULL,
  `bright_ti4` decimal(6,2) DEFAULT NULL COMMENT 'Suhu kecerahan (Kelvin)',
  `khg_id` int(10) UNSIGNED DEFAULT NULL COMMENT 'NULL = di luar kawasan gambut',
  `lapisan` enum('permukaan','gambut') NOT NULL DEFAULT 'permukaan' COMMENT 'gambut = FRP di bawah ambang di dalam KHG (indikasi bara bawah tanah)',
  `penyebab` enum('alam','manusia','investigasi') NOT NULL DEFAULT 'investigasi',
  `dibuat_pada` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Stand-in struktur untuk tampilan `v_laporan_warga`
-- (Lihat di bawah untuk tampilan aktual)
--
CREATE TABLE `v_laporan_warga` (
`id` int(10) unsigned
,`jenis` varchar(100)
,`latitude` decimal(9,6)
,`longitude` decimal(9,6)
,`keterangan` text
,`status` enum('belum_diverifikasi','terverifikasi','ditolak','selesai')
,`waktu_lapor` datetime
);

-- --------------------------------------------------------

--
-- Stand-in struktur untuk tampilan `v_status_khg`
-- (Lihat di bawah untuk tampilan aktual)
--
CREATE TABLE `v_status_khg` (
`id` int(10) unsigned
,`nama` varchar(100)
,`provinsi` varchar(60)
,`kedalaman_cm` smallint(5) unsigned
,`total_titik_panas` bigint(21)
,`api_permukaan` decimal(23,0)
,`bara_gambut` decimal(23,0)
,`deteksi_terakhir` date
);

-- --------------------------------------------------------

--
-- Struktur dari tabel `wilayah`
--

CREATE TABLE `wilayah` (
  `id` int(10) UNSIGNED NOT NULL,
  `nama` varchar(50) NOT NULL,
  `longitude` decimal(9,6) NOT NULL,
  `latitude` decimal(9,6) NOT NULL,
  `zoom` decimal(4,2) NOT NULL,
  `pitch` smallint(6) NOT NULL DEFAULT 0,
  `bearing` smallint(6) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `wilayah`
--

INSERT INTO `wilayah` (`id`, `nama`, `longitude`, `latitude`, `zoom`, `pitch`, `bearing`) VALUES
(1, 'Indonesia', 113.000000, -1.500000, 4.60, 0, 0),
(2, 'Kalteng', 113.600000, -2.600000, 8.20, 60, 20),
(3, 'Riau', 102.000000, 0.600000, 8.30, 60, -20),
(4, 'Jambi', 103.900000, -1.600000, 8.30, 60, 10),
(5, 'Sumsel', 105.400000, -3.300000, 8.20, 60, -10),
(6, 'Kalbar', 109.500000, -0.200000, 8.20, 60, 0);

-- --------------------------------------------------------

--
-- Struktur untuk view `v_laporan_warga`
--
DROP TABLE IF EXISTS `v_laporan_warga`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_laporan_warga`  AS SELECT `l`.`id` AS `id`, `j`.`nama` AS `jenis`, `l`.`latitude` AS `latitude`, `l`.`longitude` AS `longitude`, `l`.`keterangan` AS `keterangan`, `l`.`status` AS `status`, `l`.`waktu_lapor` AS `waktu_lapor` FROM (`laporan_warga` `l` join `jenis_laporan` `j` on(`j`.`id` = `l`.`jenis_id`)) ORDER BY `l`.`waktu_lapor` DESC ;

-- --------------------------------------------------------

--
-- Struktur untuk view `v_status_khg`
--
DROP TABLE IF EXISTS `v_status_khg`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_status_khg`  AS SELECT `z`.`id` AS `id`, `z`.`nama` AS `nama`, `z`.`provinsi` AS `provinsi`, `z`.`kedalaman_cm` AS `kedalaman_cm`, count(`h`.`id`) AS `total_titik_panas`, coalesce(sum(`h`.`lapisan` = 'permukaan'),0) AS `api_permukaan`, coalesce(sum(`h`.`lapisan` = 'gambut'),0) AS `bara_gambut`, max(`h`.`tgl_akuisisi`) AS `deteksi_terakhir` FROM (`khg_zona` `z` left join `titik_panas` `h` on(`h`.`khg_id` = `z`.`id`)) GROUP BY `z`.`id`, `z`.`nama`, `z`.`provinsi`, `z`.`kedalaman_cm` ;

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `dampak_karhutla`
--
ALTER TABLE `dampak_karhutla`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `jenis_kebakaran`
--
ALTER TABLE `jenis_kebakaran`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `jenis_laporan`
--
ALTER TABLE `jenis_laporan`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_jenis_laporan` (`nama`);

--
-- Indeks untuk tabel `kategori_aqi`
--
ALTER TABLE `kategori_aqi`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `kebakaran_indonesia`
--
ALTER TABLE `kebakaran_indonesia`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `khg_koordinat`
--
ALTER TABLE `khg_koordinat`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_khg_urutan` (`khg_id`,`urutan`);

--
-- Indeks untuk tabel `khg_zona`
--
ALTER TABLE `khg_zona`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_khg_nama` (`nama`);

--
-- Indeks untuk tabel `kota_aqi`
--
ALTER TABLE `kota_aqi`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_kota_nama` (`nama`);

--
-- Indeks untuk tabel `laporan_warga`
--
ALTER TABLE `laporan_warga`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_laporan_status` (`status`),
  ADD KEY `idx_laporan_waktu` (`waktu_lapor`),
  ADD KEY `fk_laporan_jenis` (`jenis_id`);

--
-- Indeks untuk tabel `mitigasi`
--
ALTER TABLE `mitigasi`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_mitigasi_fase_urut` (`fase`,`urutan`);

--
-- Indeks untuk tabel `pengukuran_aqi`
--
ALTER TABLE `pengukuran_aqi`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_aqi_kota_waktu` (`kota_id`,`waktu`);

--
-- Indeks untuk tabel `penyebab_karhutla`
--
ALTER TABLE `penyebab_karhutla`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_penyebab_urut` (`no_urut`);

--
-- Indeks untuk tabel `studi_kasus`
--
ALTER TABLE `studi_kasus`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `tim_pengembang`
--
ALTER TABLE `tim_pengembang`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_tim_nim` (`nim`);

--
-- Indeks untuk tabel `titik_panas`
--
ALTER TABLE `titik_panas`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_hotspot` (`longitude`,`latitude`,`tgl_akuisisi`,`jam_akuisisi`),
  ADD KEY `idx_hotspot_tgl` (`tgl_akuisisi`),
  ADD KEY `idx_hotspot_khg` (`khg_id`);

--
-- Indeks untuk tabel `wilayah`
--
ALTER TABLE `wilayah`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_wilayah_nama` (`nama`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `dampak_karhutla`
--
ALTER TABLE `dampak_karhutla`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT untuk tabel `jenis_kebakaran`
--
ALTER TABLE `jenis_kebakaran`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT untuk tabel `jenis_laporan`
--
ALTER TABLE `jenis_laporan`
  MODIFY `id` tinyint(3) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT untuk tabel `kategori_aqi`
--
ALTER TABLE `kategori_aqi`
  MODIFY `id` tinyint(3) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT untuk tabel `kebakaran_indonesia`
--
ALTER TABLE `kebakaran_indonesia`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT untuk tabel `khg_koordinat`
--
ALTER TABLE `khg_koordinat`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT untuk tabel `khg_zona`
--
ALTER TABLE `khg_zona`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT untuk tabel `kota_aqi`
--
ALTER TABLE `kota_aqi`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT untuk tabel `laporan_warga`
--
ALTER TABLE `laporan_warga`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT untuk tabel `mitigasi`
--
ALTER TABLE `mitigasi`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT untuk tabel `pengukuran_aqi`
--
ALTER TABLE `pengukuran_aqi`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `penyebab_karhutla`
--
ALTER TABLE `penyebab_karhutla`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT untuk tabel `studi_kasus`
--
ALTER TABLE `studi_kasus`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `tim_pengembang`
--
ALTER TABLE `tim_pengembang`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT untuk tabel `titik_panas`
--
ALTER TABLE `titik_panas`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `wilayah`
--
ALTER TABLE `wilayah`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `khg_koordinat`
--
ALTER TABLE `khg_koordinat`
  ADD CONSTRAINT `fk_koord_khg` FOREIGN KEY (`khg_id`) REFERENCES `khg_zona` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `laporan_warga`
--
ALTER TABLE `laporan_warga`
  ADD CONSTRAINT `fk_laporan_jenis` FOREIGN KEY (`jenis_id`) REFERENCES `jenis_laporan` (`id`) ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `pengukuran_aqi`
--
ALTER TABLE `pengukuran_aqi`
  ADD CONSTRAINT `fk_aqi_kota` FOREIGN KEY (`kota_id`) REFERENCES `kota_aqi` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `titik_panas`
--
ALTER TABLE `titik_panas`
  ADD CONSTRAINT `fk_hotspot_khg` FOREIGN KEY (`khg_id`) REFERENCES `khg_zona` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
