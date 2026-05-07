-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Server version:               9.4.0 - MySQL Community Server - GPL
-- Server OS:                    Win64
-- HeidiSQL Version:             12.12.0.7122
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Dumping database structure for spotify
CREATE DATABASE IF NOT EXISTS `spotify` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `spotify`;

-- Dumping structure for table spotify.albums
CREATE TABLE IF NOT EXISTS `albums` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(100) NOT NULL,
  `cover_image` text,
  `total_tracks` int NOT NULL DEFAULT '0',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `deletedAt` datetime(6) DEFAULT NULL,
  `artistId` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FK_ed378d7c337efd4d5c8396a77a1` (`artistId`),
  CONSTRAINT `FK_ed378d7c337efd4d5c8396a77a1` FOREIGN KEY (`artistId`) REFERENCES `artists` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table spotify.albums: ~5 rows (approximately)
INSERT INTO `albums` (`id`, `title`, `cover_image`, `total_tracks`, `created_at`, `updated_at`, `deletedAt`, `artistId`) VALUES
	(1, '2', 'https://guchat.vn/wp-content/uploads/2025/04/Anh-Meme-3-1.jpg', 0, '2025-10-25 09:54:18', '2025-12-01 14:19:15', NULL, 2),
	(2, 'Đánh đổi', 'https://guchat.vn/wp-content/uploads/2025/04/Anh-Meme-3-1.jpg', 0, '2025-10-28 08:32:16', '2025-12-01 14:19:16', NULL, 1),
	(3, 'Đánh đổi', 'https://guchat.vn/wp-content/uploads/2025/04/Anh-Meme-3-1.jpg', 0, '2025-10-28 08:32:58', '2025-12-01 14:19:17', NULL, 1),
	(5, 'Đánh đổi', 'https://guchat.vn/wp-content/uploads/2025/04/Anh-Meme-3-1.jpg', 0, '2025-12-01 14:03:42', '2025-12-01 14:19:17', NULL, 1),
	(8, '123', 'https://guchat.vn/wp-content/uploads/2025/04/Anh-Meme-3-1.jpg', 0, '2025-12-01 14:08:03', '2025-12-01 14:19:19', NULL, 1);

-- Dumping structure for table spotify.artists
CREATE TABLE IF NOT EXISTS `artists` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(40) NOT NULL,
  `bio` text,
  `avatar` text,
  `country` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `deletedAt` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=93 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table spotify.artists: ~7 rows (approximately)
INSERT INTO `artists` (`id`, `name`, `bio`, `avatar`, `country`, `created_at`, `updated_at`, `deletedAt`) VALUES
	(1, 'Taylor Swift', 'American singer-songwriter', 'https://guchat.vn/wp-content/uploads/2025/04/Anh-Meme-3-1.jpg', NULL, '2025-10-25 09:54:17', '2025-10-25 09:54:17', NULL),
	(2, 'abc', '123', 'https://guchat.vn/wp-content/uploads/2025/04/Anh-Meme-3-1.jpg', NULL, '2025-10-25 09:54:18', '2025-10-25 09:54:18', NULL),
	(5, 'Drake', 'Canadian rapper and singer known for his introspective lyrics.', 'https://guchat.vn/wp-content/uploads/2025/04/Anh-Meme-3-1.jpg', NULL, '2025-10-25 09:54:18', '2025-10-25 09:54:18', NULL),
	(87, 'Hoang Son', 'Hà Giang', '/uploads/images/user-1764561342939-709674448.jpg', NULL, '2025-12-01 03:55:42', '2025-12-01 03:55:42', NULL),
	(90, '123', 'gggggggggggg', 'https://guchat.vn/wp-content/uploads/2025/04/Anh-Meme-3-1.jpg', NULL, '2025-12-01 04:19:08', '2025-12-01 04:19:08', NULL),
	(91, 'qqqhqhq', 'bbbbbbbbbbbbbbbbb', '/uploads/images/user-1764595858154-588709864.jpg', NULL, '2025-12-01 13:30:58', '2025-12-01 13:30:58', NULL),
	(92, 'ddddd', 'sssssssss', '/uploads/images/user-1764595870398-342027922.jpg', NULL, '2025-12-01 13:31:10', '2025-12-01 13:31:10', NULL);

-- Dumping structure for table spotify.artist_track
CREATE TABLE IF NOT EXISTS `artist_track` (
  `artist_id` int NOT NULL,
  `track_id` int NOT NULL,
  PRIMARY KEY (`artist_id`,`track_id`),
  KEY `IDX_e272e7c530aaf66229ab1b0502` (`artist_id`),
  KEY `IDX_04fd2c77b6a3e8cc7ebb705874` (`track_id`),
  CONSTRAINT `FK_04fd2c77b6a3e8cc7ebb7058745` FOREIGN KEY (`track_id`) REFERENCES `tracks` (`id`) ON DELETE CASCADE,
  CONSTRAINT `FK_e272e7c530aaf66229ab1b0502c` FOREIGN KEY (`artist_id`) REFERENCES `artists` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table spotify.artist_track: ~5 rows (approximately)
INSERT INTO `artist_track` (`artist_id`, `track_id`) VALUES
	(5, 21),
	(5, 43),
	(87, 22),
	(91, 20),
	(91, 44);

-- Dumping structure for table spotify.followers
CREATE TABLE IF NOT EXISTS `followers` (
  `id` int NOT NULL AUTO_INCREMENT,
  `following_id` int NOT NULL,
  `following_type` varchar(20) NOT NULL,
  `created_at` timestamp(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `follower_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FK_e11d02e2a1197cfb61759da5a87` (`follower_id`),
  KEY `FK_95627c64d9f57814010a003032e` (`following_id`),
  CONSTRAINT `FK_95627c64d9f57814010a003032e` FOREIGN KEY (`following_id`) REFERENCES `artists` (`id`),
  CONSTRAINT `FK_e11d02e2a1197cfb61759da5a87` FOREIGN KEY (`follower_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table spotify.followers: ~0 rows (approximately)

-- Dumping structure for table spotify.liked_tracks
CREATE TABLE IF NOT EXISTS `liked_tracks` (
  `user_id` int NOT NULL,
  `track_id` int NOT NULL,
  PRIMARY KEY (`user_id`,`track_id`),
  KEY `IDX_5c4b33e8ced10c4f8b5f4cd678` (`user_id`),
  KEY `IDX_f60bf74d2769e239f9ccfbb43f` (`track_id`),
  CONSTRAINT `FK_5c4b33e8ced10c4f8b5f4cd6782` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_f60bf74d2769e239f9ccfbb43f4` FOREIGN KEY (`track_id`) REFERENCES `tracks` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table spotify.liked_tracks: ~1 rows (approximately)
INSERT INTO `liked_tracks` (`user_id`, `track_id`) VALUES
	(32, 16);

-- Dumping structure for table spotify.playlists
CREATE TABLE IF NOT EXISTS `playlists` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(100) NOT NULL,
  `description` text,
  `cover_image` text,
  `is_public` tinyint NOT NULL DEFAULT '1',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `deleted_at` datetime(6) DEFAULT NULL,
  `user_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FK_a3ea169575c25e5c55494d7f382` (`user_id`),
  CONSTRAINT `FK_a3ea169575c25e5c55494d7f382` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=150 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table spotify.playlists: ~11 rows (approximately)
INSERT INTO `playlists` (`id`, `title`, `description`, `cover_image`, `is_public`, `created_at`, `deleted_at`, `user_id`) VALUES
	(2, '2', '2', 'https://guchat.vn/wp-content/uploads/2025/04/Anh-Meme-3-1.jpg', 1, '2025-10-27 02:52:02', NULL, 1),
	(3, '3', '3', 'https://guchat.vn/wp-content/uploads/2025/04/Anh-Meme-3-1.jpg', 1, '2025-10-27 02:52:03', NULL, 1),
	(4, '4', '4', 'https://guchat.vn/wp-content/uploads/2025/04/Anh-Meme-3-1.jpg', 1, '2025-10-28 01:18:17', NULL, 1),
	(5, '5', '5', 'https://guchat.vn/wp-content/uploads/2025/04/Anh-Meme-3-1.jpg', 1, '2025-10-28 01:19:02', NULL, 1),
	(18, '6', '', 'https://guchat.vn/wp-content/uploads/2025/04/Anh-Meme-3-1.jpg', 1, '2025-10-29 14:43:49', NULL, 1),
	(19, '7', '7', 'https://guchat.vn/wp-content/uploads/2025/04/Anh-Meme-3-1.jpg', 1, '2025-10-29 14:44:31', NULL, 1),
	(76, 'New Playlist', NULL, 'https://guchat.vn/wp-content/uploads/2025/04/Anh-Meme-3-1.jpg', 1, '2025-11-08 16:38:53', NULL, 4),
	(119, 'New Playlist', '', '/uploads/images/119-1764642809177-597336381.jpg', 1, '2025-11-26 13:07:27', NULL, 32),
	(145, '123', '123444', '/uploads/images/145-1764642815025-142763879.jpg', 1, '2025-12-02 01:44:45', NULL, 32),
	(148, 'ádasd', 'ádasd', '/uploads/images/148-1764642829491-229120981.jpg', 1, '2025-12-02 02:06:06', NULL, 32),
	(149, '123', '4444', '/uploads/images/149-1764642822206-24076668.jpg', 1, '2025-12-02 02:08:08', NULL, 32);

-- Dumping structure for table spotify.playlist_track
CREATE TABLE IF NOT EXISTS `playlist_track` (
  `playlist_id` int NOT NULL,
  `track_id` int NOT NULL,
  PRIMARY KEY (`playlist_id`,`track_id`),
  KEY `IDX_48b6724a4dc2cdd3f7e0702252` (`playlist_id`),
  KEY `IDX_8f497bb916d5db4dbaea3d4408` (`track_id`),
  CONSTRAINT `FK_48b6724a4dc2cdd3f7e0702252b` FOREIGN KEY (`playlist_id`) REFERENCES `playlists` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_8f497bb916d5db4dbaea3d44088` FOREIGN KEY (`track_id`) REFERENCES `tracks` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table spotify.playlist_track: ~15 rows (approximately)
INSERT INTO `playlist_track` (`playlist_id`, `track_id`) VALUES
	(119, 43),
	(145, 20),
	(145, 21),
	(145, 22),
	(145, 43),
	(145, 44),
	(148, 16),
	(148, 17),
	(148, 20),
	(148, 21),
	(148, 22),
	(148, 43),
	(149, 20),
	(149, 21),
	(149, 43);

-- Dumping structure for table spotify.tracks
CREATE TABLE IF NOT EXISTS `tracks` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(100) NOT NULL,
  `duration` int NOT NULL,
  `image_url` text,
  `audio_url` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `albumId` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FK_5c52e761792791f57de2fec342d` (`albumId`),
  CONSTRAINT `FK_5c52e761792791f57de2fec342d` FOREIGN KEY (`albumId`) REFERENCES `albums` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=45 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table spotify.tracks: ~8 rows (approximately)
INSERT INTO `tracks` (`id`, `title`, `duration`, `image_url`, `audio_url`, `created_at`, `updated_at`, `deleted_at`, `albumId`) VALUES
	(13, 'panorama', 333, 'https://guchat.vn/wp-content/uploads/2025/04/Anh-Meme-3-1.jpg', '/uploads/audio/user-1762788044739-582374449.mp3', '2025-11-10 15:20:44', '2025-11-10 15:20:44', NULL, 1),
	(16, '123123', 333, 'https://guchat.vn/wp-content/uploads/2025/04/Anh-Meme-3-1.jpg', '/uploads/audio/user-1762788368031-297857206.mp3', '2025-11-10 15:26:08', '2025-11-10 15:26:08', NULL, 3),
	(17, 'vvvv', 333, 'https://guchat.vn/wp-content/uploads/2025/04/Anh-Meme-3-1.jpg', '/uploads/audio/user-1762789134521-289968903.mp3', '2025-11-10 15:38:54', '2025-11-10 15:38:54', NULL, NULL),
	(20, '123', 293, 'https://guchat.vn/wp-content/uploads/2025/04/Anh-Meme-3-1.jpg', '/uploads/audio/user-1763374476722-520645234.mp3', '2025-11-17 10:14:37', '2025-11-17 10:14:37', NULL, 1),
	(21, '123', 293, '/uploads/images/21-1764601942629-175821206.jpg', '/uploads/audio/user-1763374491837-120450401.mp3', '2025-11-17 10:14:52', '2025-11-17 10:14:52', NULL, 2),
	(22, '123', 293, 'https://guchat.vn/wp-content/uploads/2025/04/Anh-Meme-3-1.jpg', '/uploads/audio/user-1763450305550-67715025.mp3', '2025-11-18 07:18:26', '2025-11-18 07:18:26', NULL, 2),
	(43, '1', 293, '/uploads/images/43-1764600009770-604858472.jpg', '/uploads/audio/user-1764558848713-342663740.mp3', '2025-12-01 03:14:09', '2025-12-01 03:14:09', NULL, 1),
	(44, 'dá', 290, '/uploads/images/user-1764604429293-589789860.jpg', '/uploads/audio/user-1764604429302-858541408.mp3', '2025-12-01 15:53:49', '2025-12-01 15:53:49', NULL, 1);

-- Dumping structure for table spotify.users
CREATE TABLE IF NOT EXISTS `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(30) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(100) DEFAULT NULL,
  `avatar` text,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `deletedAt` datetime(6) DEFAULT NULL,
  `role` enum('user','admin') NOT NULL DEFAULT 'user',
  PRIMARY KEY (`id`),
  UNIQUE KEY `IDX_97672ac88f789774dd47f7c8be` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=34 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table spotify.users: ~8 rows (approximately)
INSERT INTO `users` (`id`, `name`, `email`, `password`, `avatar`, `created_at`, `updated_at`, `deletedAt`, `role`) VALUES
	(1, 'hoang son', 'hoangson@gmail.com', '$2b$10$JeZPQ/2bgv97CN2YarDXD.g/q9BLNSG1ESz7DtrtxSdmrH.x1Z7my', 'https://guchat.vn/wp-content/uploads/2025/04/Anh-Meme-3-1.jpg', '2025-10-26 14:52:52', '2025-12-02 14:34:17', NULL, 'admin'),
	(2, 'hoang', 'hoang1@gmail.com', '$2b$10$CzrmZeFoMEPUQvnwtg9IUeMzBbj6rBH/8NemElhSNwr00ySnlKoty', 'https://guchat.vn/wp-content/uploads/2025/04/Anh-Meme-3-1.jpg', '2025-10-27 08:41:46', '2025-12-01 14:19:48', NULL, 'user'),
	(4, 'Hoàng Sơn Trần', 'tranhoangson03@gmail.com', NULL, 'https://lh3.googleusercontent.com/a/ACg8ocKcuA2D_IbdbIuFiLpPiVmpm9lWFFhwXWmHCxP2E19d5woGAgAu=s96-c', '2025-10-28 13:12:15', '2025-10-28 13:12:15', NULL, 'user'),
	(5, 'hoaoaooa', 'abc@gmail.com', '$2b$10$Ocj4mtNIlq3JosA8.Ifd4eFH9Bb62ldVOGSFT4ah0vTIYuPyqV07K', '', '2025-11-12 15:28:43', '2025-12-02 14:56:39', NULL, 'user'),
	(30, 'Sơn Trần Hoàng', 'tranhoang171203@gmail.com', '$2b$10$N4NU85MjN6xMusyT0qRQzeBRBnIklYo9fHZicfhGt0A5ZtkbfzwQi', 'https://lh3.googleusercontent.com/a/ACg8ocLo0WiLommllOuqoyfVZH5JMX-3kjFnLCngTyhyoquU2Y4HL4Pz=s96-c', '2025-11-16 08:07:54', '2025-11-26 08:54:14', NULL, 'user'),
	(31, 'hoang', 'hoang2@gmail.com', '$2b$10$JLHtbA8OQeGXcQdMK8Ha1usrV8qiC2OWo459G2sB79FBpk0BRUQMK', NULL, '2025-11-18 07:18:56', '2025-11-27 10:02:12', NULL, 'admin'),
	(32, 'DoAn Demo', 'demodoan638@gmail.com', NULL, '/uploads/images/32-1764684215233-177873946.jpg', '2025-11-26 13:06:20', '2025-12-02 14:03:35', NULL, 'admin'),
	(33, 'hoang123', 'hoang22@gmail.com', '$2b$10$SR0flovKVWbHGKI/Pq1aKu3eQ/fy8IVhdtqkNvfxzCSItbrhfRgbW', NULL, '2025-12-02 15:10:00', '2025-12-02 15:14:03', NULL, 'user');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
