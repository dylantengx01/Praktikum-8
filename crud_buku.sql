CREATE DATABASE IF NOT EXISTS crud_buku
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_general_ci;
USE crud_buku;

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";

-- --------------------------------------------------------
-- Struktur tabel `kategori`
-- --------------------------------------------------------
CREATE TABLE `kategori` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `nama` varchar(50) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `kategori` (`id`, `nama`) VALUES
(1, 'Novel'),
(2, 'Pengembangan Diri'),
(3, 'Teknologi');

-- --------------------------------------------------------
-- Struktur tabel `buku`
-- --------------------------------------------------------
CREATE TABLE `buku` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `judul` varchar(150) NOT NULL,
  `penulis` varchar(100) NOT NULL,
  `penerbit` varchar(100) NOT NULL DEFAULT '',
  `tahun` int(11) NOT NULL,
  `stok` int(11) NOT NULL,
  `kategori_id` int(10) UNSIGNED DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `kategori_id` (`kategori_id`),
  CONSTRAINT `buku_ibfk_1` FOREIGN KEY (`kategori_id`) REFERENCES `kategori` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `buku` (`id`, `judul`, `penulis`, `penerbit`, `tahun`, `stok`, `kategori_id`) VALUES
(2, 'Bumi Manusia', 'Pramoedya A. Toer', 'Hasta Mitra', 1980, 10, 1),
(3, 'Filosofi Teras', 'Henry Manampiring', 'Kompas', 2018, 4, 2),
(10, 'Laskar Pelangi', 'Andrea Hirata', 'Bentang Pustaka', 2005, 5, 1);

-- --------------------------------------------------------
-- Pengaturan AUTO_INCREMENT
-- --------------------------------------------------------
ALTER TABLE `buku` AUTO_INCREMENT = 12;
ALTER TABLE `kategori` AUTO_INCREMENT = 4;

COMMIT;