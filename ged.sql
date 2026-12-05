-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : lun. 11 mai 2026 à 09:48
-- Version du serveur : 10.4.32-MariaDB
-- Version de PHP : 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `ged`
--

-- --------------------------------------------------------

--
-- Structure de la table `consultationsdocuments`
--

CREATE TABLE `consultationsdocuments` (
  `id` int(11) NOT NULL,
  `document_id` int(11) NOT NULL,
  `employe_id` int(11) NOT NULL,
  `date_consultation` datetime DEFAULT current_timestamp(),
  `type_consultation` enum('OUVERTURE','TELECHARGEMENT') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déclencheurs `consultationsdocuments`
--
DELIMITER $$
CREATE TRIGGER `after_document_consultation` AFTER INSERT ON `consultationsdocuments` FOR EACH ROW BEGIN
    UPDATE Notifications 
    SET is_read = TRUE, date_lecture = NOW()
    WHERE document_id = NEW.document_id 
    AND recipient_id = NEW.employe_id
    AND is_read = FALSE;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Structure de la table `documents`
--

CREATE TABLE `documents` (
  `id` int(11) NOT NULL,
  `nom` varchar(255) NOT NULL,
  `nom_stockage` varchar(255) NOT NULL,
  `dossier_id` int(11) NOT NULL,
  `uploader_id` int(11) NOT NULL,
  `date_upload` datetime DEFAULT current_timestamp(),
  `date_modification` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `documents`
--

INSERT INTO `documents` (`id`, `nom`, `nom_stockage`, `dossier_id`, `uploader_id`, `date_upload`, `date_modification`) VALUES
(1, 'ALAIN.docx', '1757354858_68bf1b6ad0300.docx', 5, 2, '2025-09-08 20:07:38', '2025-09-08 20:07:38'),
(2, 'Anglais_cv.docx', '1757355267_68bf1d03c67af.docx', 6, 2, '2025-09-08 20:14:28', '2025-09-08 20:14:27'),
(3, 'CloudComputing.docx', '1757357028_68bf23e44156b_0.docx', 7, 2, '2025-09-08 20:43:48', '2025-09-08 20:43:48'),
(4, 'BD Avancees27092019.docx', '1757357312_68bf250009ca0_0.docx', 8, 2, '2025-09-08 20:48:32', '2025-09-08 20:48:32'),
(5, 'BD Avancees27092019.docx', '1757357422_68bf256e80694_0.docx', 9, 2, '2025-09-08 20:50:22', '2025-09-08 20:50:22'),
(6, 'Copy-Résultat_rusi.xlsx', '1757357459_68bf2593e3fa5_0.xlsx', 10, 2, '2025-09-08 20:50:59', '2025-09-08 20:50:59'),
(7, 'Examen_Rech.docx', '1757357824_68bf2700eadd6_0.docx', 11, 2, '2025-09-08 20:57:04', '2025-09-08 20:57:04'),
(8, 'Groupe 4.pdf', '1757357825_68bf270110d87_1.pdf', 11, 2, '2025-09-08 20:57:05', '2025-09-08 20:57:05'),
(9, 'Heritier CV_update.docx', '1757357825_68bf2701398b5_2.docx', 11, 2, '2025-09-08 20:57:05', '2025-09-08 20:57:05'),
(10, 'Le principe 80_20 PDF.pdf', '1757432967_68c04c8751f36_0.pdf', 12, 2, '2025-09-09 17:49:27', '2025-09-09 17:49:27'),
(11, 'Copy-Résultat_rusi.xlsx', '1757434155_68c0512b2f2ed_0.xlsx', 14, 2, '2025-09-09 18:09:15', '2025-09-09 18:09:15'),
(12, 'ALAIN.docx', 'tomber/1757436976_68c05c30b3b95.docx', 17, 2, '2025-09-09 18:56:16', '2025-09-09 18:56:16'),
(13, 'BD Avancees27092019.docx', 'casse/1757437887_68c05fbf51487.docx', 18, 2, '2025-09-09 19:11:27', '2025-09-09 19:11:27'),
(15, 'ALAIN.docx', '1757441977_68c06fb933ae4_0.docx', 24, 2, '2025-09-09 20:19:37', '2025-09-09 20:19:37'),
(20, 'cloud_Computing.docx', '1757454587_68c0a0fb1640b_0.docx', 28, 2, '2025-09-09 23:49:47', '2025-09-09 23:49:47'),
(22, 'ALAIN.docx', '1757454734_68c0a18e0468b_0.docx', 29, 2, '2025-09-09 23:52:14', '2025-09-09 23:52:14'),
(23, 'Anglais_cv.docx', '1757454734_68c0a18e1a510_1.docx', 29, 2, '2025-09-09 23:52:14', '2025-09-09 23:52:14'),
(24, 'BD Avancees.docx', '1757454734_68c0a18e2aa51_2.docx', 29, 2, '2025-09-09 23:52:14', '2025-09-09 23:52:14'),
(25, 'BD Avancees27092019.docx', '1757454734_68c0a18e47092_3.docx', 29, 2, '2025-09-09 23:52:14', '2025-09-09 23:52:14'),
(26, 'CANEVAS POUR LA REDACTION DU RAPPORT DE STAGE.docx', '1757454734_68c0a18e6c4d7_4.docx', 29, 2, '2025-09-09 23:52:14', '2025-09-09 23:52:14'),
(27, 'cloud_Computing.docx', '1757454734_68c0a18e78741_5.docx', 29, 2, '2025-09-09 23:52:14', '2025-09-09 23:52:14'),
(28, 'BD Avancees27092019.docx', '1757455448_68c0a4588ce4e_0.docx', 30, 2, '2025-09-10 00:04:08', '2025-09-10 00:04:08'),
(29, 'CANEVAS POUR LA REDACTION DU RAPPORT DE STAGE.docx', '1757455448_68c0a4589b5a0_1.docx', 30, 2, '2025-09-10 00:04:08', '2025-09-10 00:04:08'),
(31, 'Anglais_cv.docx', '1757456228_68c0a764570d9_0.docx', 31, 2, '2025-09-10 00:17:08', '2025-09-10 00:17:08'),
(32, 'BD Avancees.docx', '1757456228_68c0a76465e11_1.docx', 31, 2, '2025-09-10 00:17:08', '2025-09-10 00:17:08'),
(43, 'ALAIN.docx', '1757463021_68c0c1ed9d7e3_0.docx', 43, 2, '2025-09-10 02:10:21', '2025-09-10 02:10:21'),
(44, 'Anglais_cv.docx', '1757463021_68c0c1edafe66_1.docx', 43, 2, '2025-09-10 02:10:21', '2025-09-10 02:10:21'),
(46, 'ALAIN.docx', '1757463246_68c0c2ce6fd64_0.docx', 45, 2, '2025-09-10 02:14:06', '2025-09-10 02:14:06'),
(47, 'Anglais_cv.docx', '1757463246_68c0c2ce8cfc8_1.docx', 45, 2, '2025-09-10 02:14:06', '2025-09-10 02:14:06'),
(48, 'ALAIN.docx', 'rr/1757463290_68c0c2fad92c7.docx', 45, 2, '2025-09-10 02:14:50', '2025-09-10 02:14:50'),
(49, 'Anglais_cv.docx', 'rr/1757463290_68c0c2faeb707.docx', 45, 2, '2025-09-10 02:14:50', '2025-09-10 02:14:50'),
(50, 'ALAIN.docx', 'rr/1757463296_68c0c3007de5a.docx', 45, 2, '2025-09-10 02:14:56', '2025-09-10 02:14:56'),
(51, 'Anglais_cv.docx', 'rr/1757463296_68c0c30093ecc.docx', 45, 2, '2025-09-10 02:14:56', '2025-09-10 02:14:56'),
(53, 'ALAIN.docx', 'vv/1757463368_68c0c3489cf2b.docx', 47, 2, '2025-09-10 02:16:08', '2025-09-10 02:16:08'),
(54, 'Anglais_cv.docx', 'vv/1757463368_68c0c348b4c2e.docx', 47, 2, '2025-09-10 02:16:08', '2025-09-10 02:16:08'),
(56, 'Anglais_cv.docx', 'tt/1757463532_68c0c3ecc9cfe.docx', 48, 2, '2025-09-10 02:18:52', '2025-09-10 02:18:52'),
(57, 'BD Avancees.docx', 'tt/1757463532_68c0c3ecea362.docx', 48, 2, '2025-09-10 02:18:52', '2025-09-10 02:18:52'),
(58, 'Anglais_cv.docx', 'tt/1757463538_68c0c3f2000ad.docx', 48, 2, '2025-09-10 02:18:58', '2025-09-10 02:18:58'),
(59, 'BD Avancees.docx', 'tt/1757463538_68c0c3f20f3b3.docx', 48, 2, '2025-09-10 02:18:58', '2025-09-10 02:18:58'),
(61, 'ALAIN.docx', 'k/1757464065_68c0c601c4760.docx', 50, 2, '2025-09-10 02:27:45', '2025-09-10 02:27:45'),
(62, 'Anglais_cv.docx', 'k/1757464065_68c0c601d1218.docx', 50, 2, '2025-09-10 02:27:45', '2025-09-10 02:27:45'),
(64, 'ALAIN.docx', 'y/1757464116_68c0c63481a74.docx', 51, 2, '2025-09-10 02:28:36', '2025-09-10 02:28:36'),
(65, 'Anglais_cv.docx', 'y/1757464116_68c0c6349293e.docx', 51, 2, '2025-09-10 02:28:36', '2025-09-10 02:28:36'),
(66, 'ALAIN.docx', 'y/1757464120_68c0c638c8b73.docx', 51, 2, '2025-09-10 02:28:40', '2025-09-10 02:28:40'),
(67, 'Anglais_cv.docx', 'y/1757464120_68c0c638d9be1.docx', 51, 2, '2025-09-10 02:28:40', '2025-09-10 02:28:40'),
(68, 'ALAIN.docx', 'y/1757464126_68c0c63ec4be1.docx', 51, 2, '2025-09-10 02:28:46', '2025-09-10 02:28:46'),
(69, 'Anglais_cv.docx', 'y/1757464126_68c0c63ed1edb.docx', 51, 2, '2025-09-10 02:28:46', '2025-09-10 02:28:46'),
(71, 'ALAIN.docx', 'nn/1757465364_68c0cb144e24b.docx', 53, 2, '2025-09-10 02:49:24', '2025-09-10 02:49:24'),
(72, 'Anglais_cv.docx', 'nn/1757465364_68c0cb145cbd7.docx', 53, 2, '2025-09-10 02:49:24', '2025-09-10 02:49:24'),
(73, 'ALAIN.docx', 'll/1757466883_68c0d1033147f.docx', 57, 2, '2025-09-10 03:14:43', '2025-09-10 03:14:43'),
(74, 'Anglais_cv.docx', 'll/1757466883_68c0d1033d538.docx', 57, 2, '2025-09-10 03:14:43', '2025-09-10 03:14:43'),
(75, 'ALAIN.docx', 'Teste/1757467266_68c0d282d655f.docx', 58, 2, '2025-09-10 03:21:06', '2025-09-10 03:21:06'),
(76, 'Anglais_cv.docx', 'Teste/1757467266_68c0d282e647d.docx', 58, 2, '2025-09-10 03:21:06', '2025-09-10 03:21:06'),
(77, 'ALAIN.docx', '1757468336_68c0d6b07c1bc_0.docx', 60, 2, '2025-09-10 03:38:56', '2025-09-10 03:38:56'),
(78, 'Anglais_cv.docx', '1757468336_68c0d6b09dace_1.docx', 60, 2, '2025-09-10 03:38:56', '2025-09-10 03:38:56'),
(79, 'ALAIN.docx', '1757475532_68c0f2cc89c41_0.docx', 61, 2, '2025-09-10 05:38:52', '2025-09-10 05:38:52'),
(80, 'Anglais_cv.docx', '1757475532_68c0f2cca036d_1.docx', 61, 2, '2025-09-10 05:38:52', '2025-09-10 05:38:52'),
(81, 'ALAIN.docx', '1757476858_68c0f7fa8ee59_0.docx', 62, 2, '2025-09-10 06:00:58', '2025-09-10 06:00:58'),
(82, 'Anglais_cv.docx', '1757476858_68c0f7fa9698a_1.docx', 62, 2, '2025-09-10 06:00:58', '2025-09-10 06:00:58'),
(83, 'BD Avancees.docx', '1757476858_68c0f7fabbc8a_2.docx', 62, 2, '2025-09-10 06:00:58', '2025-09-10 06:00:58'),
(84, '7 Git Techniques and Shortcuts.pdf', '1757479932_68c103fc5bbaf_0.pdf', 63, 2, '2025-09-10 06:52:12', '2025-09-10 06:52:12'),
(85, '12-regles-pour-une-vie-french-edition-9782749937724.pdf', '1757479932_68c103fc6a11e_1.pdf', 63, 2, '2025-09-10 06:52:12', '2025-09-10 06:52:12'),
(86, 'ALAIN.docx', '1757479932_68c103fc7af80_2.docx', 63, 2, '2025-09-10 06:52:12', '2025-09-10 06:52:12'),
(87, 'Anglais_cv.docx', '1757479932_68c103fc9896d_3.docx', 63, 2, '2025-09-10 06:52:12', '2025-09-10 06:52:12'),
(88, 'BD Avancees.docx', '1757479932_68c103fca095d_4.docx', 63, 2, '2025-09-10 06:52:12', '2025-09-10 06:52:12'),
(89, 'ALAIN.docx', '1757487531_68c121abc6b37_0.docx', 64, 2, '2025-09-10 08:58:51', '2025-09-10 08:58:51'),
(90, 'Anglais_cv.docx', '1757487531_68c121abe1939_1.docx', 64, 2, '2025-09-10 08:58:51', '2025-09-10 08:58:51'),
(91, 'BD Avancees.docx', '1757487531_68c121abed2b9_2.docx', 64, 2, '2025-09-10 08:58:51', '2025-09-10 08:58:51'),
(92, 'ALAIN.docx', '1757888895_68c7417fde09c_0.docx', 65, 3, '2025-09-15 00:28:15', '2025-09-15 00:28:15'),
(93, 'ALAIN.docx', '1757889288_68c74308ed798_0.docx', 65, 3, '2025-09-15 00:34:48', '2025-09-15 00:34:48'),
(94, 'ALAIN.docx', '1757889556_68c7441431a2e_0.docx', 66, 3, '2025-09-15 00:39:16', '2025-09-15 00:39:16'),
(95, 'ALAIN.docx', '1757889619_68c7445366ecf_0.docx', 66, 3, '2025-09-15 00:40:19', '2025-09-15 00:40:19'),
(96, 'ALAIN.docx', '1757895421_68c75afd79a43_0.docx', 67, 3, '2025-09-15 02:17:01', '2025-09-15 02:17:01'),
(97, 'ALAIN.docx', '1757895481_68c75b391393a_0.docx', 67, 3, '2025-09-15 02:18:01', '2025-09-15 02:18:01'),
(98, 'ALAIN.docx', '1757906324_68c785946e513_0.docx', 67, 3, '2025-09-15 05:18:44', '2025-09-15 05:18:44'),
(99, 'ALAIN.docx', '1757978328_68c89ed8174d5_0.docx', 68, 2, '2025-09-16 01:18:48', '2025-09-16 01:18:48'),
(100, 'Anglais_cv.docx', '1757978328_68c89ed835f96_1.docx', 68, 2, '2025-09-16 01:18:48', '2025-09-16 01:18:48'),
(101, 'ALAIN.docx', '1758030782_68c96bbe01109_0.docx', 69, 3, '2025-09-16 15:53:02', '2025-09-16 15:53:02'),
(102, 'Anglais_cv.docx', '1758030782_68c96bbe97151_1.docx', 69, 3, '2025-09-16 15:53:02', '2025-09-16 15:53:02'),
(103, 'ALAIN.docx', '1758031544_68c96eb8b8fb9_0.docx', 70, 3, '2025-09-16 16:05:44', '2025-09-16 16:05:44'),
(104, 'ALAIN.docx', '1758098199_68ca73170c311_0.docx', 71, 3, '2025-09-17 10:36:39', '2025-09-17 10:36:39'),
(105, 'Anglais_cv.docx', '1758098199_68ca731758089_1.docx', 71, 3, '2025-09-17 10:36:39', '2025-09-17 10:36:39'),
(106, 'ALAIN.docx', '1758870858_68d63d4acb97b_0.docx', 72, 2, '2025-09-26 09:14:18', '2025-09-26 09:14:18'),
(107, 'Anglais_cv.docx', '1758870858_68d63d4ae203f_1.docx', 72, 2, '2025-09-26 09:14:18', '2025-09-26 09:14:18'),
(108, 'BD Avancees.docx', '1758870859_68d63d4b11b52_2.docx', 72, 2, '2025-09-26 09:14:19', '2025-09-26 09:14:19'),
(109, 'CANEVAS POUR LA REDACTION DU RAPPORT DE STAGE.docx', '1760021254_68e7cb0638c67_0.docx', 73, 2, '2025-10-09 16:47:34', '2025-10-09 16:47:34'),
(110, 'cloud_Computing.docx', '1760021254_68e7cb068d155_1.docx', 73, 2, '2025-10-09 16:47:34', '2025-10-09 16:47:34'),
(111, 'CloudComputing.docx', '1760021254_68e7cb06ae5fb_2.docx', 73, 2, '2025-10-09 16:47:34', '2025-10-09 16:47:34'),
(112, 'Copy-Résultat_rusi.xlsx', '1760021254_68e7cb06d7b52_3.xlsx', 73, 2, '2025-10-09 16:47:34', '2025-10-09 16:47:34'),
(113, 'BD Avancees.docx', '1760031268_68e7f2240230f_0.docx', 74, 3, '2025-10-09 19:34:28', '2025-10-09 19:34:28'),
(114, 'Part 1.pdf', '1760034009_68e7fcd9793e0_0.pdf', 75, 3, '2025-10-09 20:20:09', '2025-10-09 20:20:09'),
(115, 'Atelier Ia Compte Rendu.docx', '1760036375_68e8061729245_0.docx', 76, 4, '2025-10-09 20:59:35', '2025-10-09 20:59:35'),
(116, 'Atelier Ia Compte Rendu.docx', '1760112476_68e92f5c6a707_0.docx', 77, 3, '2025-10-10 18:07:56', '2025-10-10 18:07:56'),
(117, 'Part 1.pdf', '1760120620_68e94f2c9200b_0.pdf', 78, 4, '2025-10-10 20:23:40', '2025-10-10 20:23:40'),
(118, 'ALAIN.docx', '1760120885_68e95035cf973_0.docx', 79, 3, '2025-10-10 20:28:05', '2025-10-10 20:28:05'),
(119, 'ALAIN.docx', '1760261286_68eb74a69d5c9_0.docx', 80, 5, '2025-10-12 11:28:06', '2025-10-12 11:28:06'),
(120, 'ALAIN.docx', '1760265670_68eb85c6b212c_0.docx', 81, 5, '2025-10-12 12:41:10', '2025-10-12 12:41:10'),
(121, 'Anglais_cv.docx', '1760266736_68eb89f08307f_0.docx', 82, 5, '2025-10-12 12:58:56', '2025-10-12 12:58:56'),
(122, 'setic historique.docx', '1760285404_68ebd2dc74475_0.docx', 83, 4, '2025-10-12 18:10:04', '2025-10-12 18:10:04'),
(123, 'Anglais_cv.docx', '1760371357_68ed229d9caba_0.docx', 5, 2, '2025-10-13 18:02:37', '2025-10-13 18:02:37'),
(124, 'ALAIN.docx', '1760371776_68ed24409f431_0.docx', 84, 2, '2025-10-13 18:09:36', '2025-10-13 18:09:36'),
(125, '7 Git Techniques and Shortcuts.pdf', '1760376516_68ed36c49f2ea_0.pdf', 85, 3, '2025-10-13 19:28:36', '2025-10-13 19:28:36'),
(126, 'Copy-Résultat_rusi.xlsx', '1760427555_68edfe2359a07_0.xlsx', 86, 3, '2025-10-14 09:39:15', '2025-10-14 09:39:15'),
(127, 'G24LCQjW0AEBFBM.jpeg', '1760548402_68efd6320ef77_0.jpeg', 87, 2, '2025-10-15 19:13:22', '2025-10-15 19:13:22'),
(128, 'comment.PNG', '1760632472_68f11e98c7e25_0.PNG', 87, 2, '2025-10-16 18:34:32', '2025-10-16 18:34:32'),
(129, 'Capture.PNG', '1760632726_68f11f965b173_0.PNG', 88, 2, '2025-10-16 18:38:46', '2025-10-16 18:38:46'),
(130, 'AnglesFx_Fibonaci.PNG', '1760633222_68f121865ced8_0.PNG', 89, 2, '2025-10-16 18:47:02', '2025-10-16 18:47:02'),
(131, 'Asian_Session.PNG', '1760633222_68f1218673ca7_1.PNG', 89, 2, '2025-10-16 18:47:02', '2025-10-16 18:47:02'),
(132, 'auth-side-bg.png', '1760633222_68f12186b7e08_2.png', 89, 2, '2025-10-16 18:47:02', '2025-10-16 18:47:02'),
(133, 'bye bye.PNG', '1760633268_68f121b4d8ecb_0.PNG', 89, 2, '2025-10-16 18:47:48', '2025-10-16 18:47:48'),
(134, 'Capture.PNG', '1760633268_68f121b4e6762_1.PNG', 89, 2, '2025-10-16 18:47:48', '2025-10-16 18:47:48'),
(135, '2_feuille.xlsx', '1760659064_68f186789e4dd_0.xlsx', 86, 2, '2025-10-17 01:57:44', '2025-10-17 01:57:44'),
(136, 'Anglais_cv.docx', '1760659576_68f188781f4b2_0.docx', 84, 2, '2025-10-17 02:06:16', '2025-10-17 02:06:16'),
(137, 'Heritier_CV_Update.docx', '1760659610_68f1889a00858_0.docx', 84, 2, '2025-10-17 02:06:50', '2025-10-17 02:06:50'),
(138, '3b2af83-2235-1a5-ec76-8faebda11c4c_The_Ultimate_Pickup_Line_Guide_-_WingMan_Plus_2023.pdf', '1760701970_68f22e12c94ab_0.pdf', 90, 2, '2025-10-17 13:52:50', '2025-10-17 13:52:50'),
(139, 'ALAIN.docx', '1760706604_68f2402c9fcdb_0.docx', 91, 5, '2025-10-17 15:10:04', '2025-10-17 15:10:04'),
(140, '2_feuille.xlsx', '1760713477_68f25b05ca775_0.xlsx', 92, 2, '2025-10-17 17:04:37', '2025-10-17 17:04:37'),
(141, '2_feuille.xlsx', '1760719797_68f273b5c9b80_0.xlsx', 93, 2, '2025-10-17 18:49:57', '2025-10-17 18:49:57'),
(142, 'ALAIN.docx', '1760870296_68f4bf98110e2_0.docx', 94, 2, '2025-10-19 12:38:16', '2025-10-19 12:38:16'),
(143, 'ALAIN.docx', '1760872628_68f4c8b405907_0.docx', 95, 2, '2025-10-19 13:17:08', '2025-10-19 13:17:08'),
(144, 'ALAIN.docx', '1760881032_68f4e988e1dc2_0.docx', 96, 2, '2025-10-19 15:37:12', '2025-10-19 15:37:12'),
(145, '2_feuille.xlsx', '1761132639_68f8c05f85181_0.xlsx', 97, 2, '2025-10-22 13:30:39', '2025-10-22 13:30:39'),
(146, '7 Git Techniques and Shortcuts.pdf', '1761132639_68f8c05f9e72b_1.pdf', 97, 2, '2025-10-22 13:30:39', '2025-10-22 13:30:39'),
(147, 'BD Avancees.docx', '1761133355_68f8c32b39f99_0.docx', 97, 2, '2025-10-22 13:42:35', '2025-10-22 13:42:35'),
(148, 'BD Avancees.docx', '1761133394_68f8c3524ebc4_0.docx', 97, 2, '2025-10-22 13:43:14', '2025-10-22 13:43:14'),
(149, 'BD Avancees.docx', '1761133428_68f8c374531c7_0.docx', 97, 2, '2025-10-22 13:43:48', '2025-10-22 13:43:48'),
(150, 'BD Avancees27092019.docx', '1761133428_68f8c37463c01_1.docx', 97, 2, '2025-10-22 13:43:48', '2025-10-22 13:43:48'),
(151, 'CANEVAS POUR LA REDACTION DU RAPPORT DE STAGE.docx', '1761133428_68f8c37473e63_2.docx', 97, 2, '2025-10-22 13:43:48', '2025-10-22 13:43:48'),
(152, '7 Git Techniques and Shortcuts.pdf', '1761133718_68f8c49651a08_0.pdf', 98, 2, '2025-10-22 13:48:38', '2025-10-22 13:48:38'),
(153, '7 Git Techniques and Shortcuts.pdf', '1761133719_68f8c4978d7c3_0.pdf', 98, 2, '2025-10-22 13:48:39', '2025-10-22 13:48:39');

--
-- Déclencheurs `documents`
--
DELIMITER $$
CREATE TRIGGER `after_document_insert` AFTER INSERT ON `documents` FOR EACH ROW BEGIN
    DECLARE dossier_service_id INT;
    DECLARE uploader_employe_id INT;
    DECLARE dossier_nom VARCHAR(255);
    DECLARE notification_exists INT;
    DECLARE done INT DEFAULT FALSE;
    DECLARE employe_id INT;
    DECLARE employe_cursor CURSOR FOR 
        SELECT id FROM Employes 
        WHERE service_id = dossier_service_id 
        AND est_actif = TRUE 
        AND id != uploader_employe_id;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;
    
    -- Récupérer les informations du dossier
    SELECT service_id, createur_id, nom INTO dossier_service_id, uploader_employe_id, dossier_nom
    FROM Dossiers WHERE id = NEW.dossier_id;
    
    -- Vérifier si une notification existe déjà pour ce dossier aujourd'hui
    SELECT COUNT(*) INTO notification_exists
    FROM Notifications 
    WHERE dossier_id = NEW.dossier_id 
    AND DATE(date_notification) = CURDATE()
    AND uploader_id = uploader_employe_id;
    
    -- Si aucune notification n'existe pour ce dossier aujourd'hui, en créer une
    IF notification_exists = 0 THEN
        -- Parcourir tous les employés du même service (sauf l'uploader)
        OPEN employe_cursor;
        employe_loop: LOOP
            FETCH employe_cursor INTO employe_id;
            IF done THEN
                LEAVE employe_loop;
            END IF;
            
            -- Créer une notification pour chaque employé
            INSERT INTO Notifications (dossier_id, service_id, uploader_id, recipient_id, message)
            VALUES (
                NEW.dossier_id, 
                dossier_service_id, 
                uploader_employe_id, 
                employe_id,
                CONCAT('Nouveaux documents ajoutés dans le dossier "', dossier_nom, '"')
            );
        END LOOP;
        CLOSE employe_cursor;
    END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Structure de la table `dossiers`
--

CREATE TABLE `dossiers` (
  `id` int(11) NOT NULL,
  `nom` varchar(255) NOT NULL,
  `chemin` varchar(500) NOT NULL,
  `service_id` int(11) DEFAULT NULL,
  `date_creation` datetime DEFAULT current_timestamp(),
  `createur_id` int(11) NOT NULL,
  `est_archive` tinyint(1) DEFAULT 0,
  `est_envoye` tinyint(1) DEFAULT 0,
  `origine_envoi` enum('INTERNE','EXTERNE') DEFAULT 'INTERNE',
  `date_archivage` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `dossiers`
--

INSERT INTO `dossiers` (`id`, `nom`, `chemin`, `service_id`, `date_creation`, `createur_id`, `est_archive`, `est_envoye`, `origine_envoi`, `date_archivage`) VALUES
(5, 'Test', '', 1, '2025-09-08 20:05:59', 2, 1, 0, 'INTERNE', '2025-10-08 05:48:54'),
(6, 'Test de deux fichiers', '', 1, '2025-09-08 20:14:27', 2, 1, 0, 'INTERNE', '2025-10-09 19:31:49'),
(7, 'forever', '', 1, '2025-09-08 20:43:48', 2, 0, 0, 'INTERNE', NULL),
(8, 'Test de deux fichier', '', 1, '2025-09-08 20:48:31', 2, 1, 0, 'INTERNE', '2025-10-09 20:12:05'),
(9, 'reer', '', 1, '2025-09-08 20:50:22', 2, 1, 0, 'INTERNE', '2025-10-09 20:19:22'),
(10, 'vient', '', 1, '2025-09-08 20:50:59', 2, 0, 0, 'INTERNE', NULL),
(11, 'enother one', '', 1, '2025-09-08 20:57:04', 2, 0, 0, 'INTERNE', NULL),
(12, 'Ouest', '', NULL, '2025-09-09 17:48:21', 2, 0, 0, 'INTERNE', NULL),
(13, 'nana', '', NULL, '2025-09-09 17:57:50', 2, 0, 0, 'INTERNE', NULL),
(14, 'Rusi', '', NULL, '2025-09-09 18:08:57', 2, 0, 0, 'INTERNE', NULL),
(15, 'moi', '', NULL, '2025-09-09 18:12:33', 2, 0, 0, 'INTERNE', NULL),
(16, 'route', '', NULL, '2025-09-09 18:23:47', 2, 0, 0, 'INTERNE', NULL),
(17, 'tomber', '', NULL, '2025-09-09 18:55:05', 2, 0, 0, 'INTERNE', NULL),
(18, 'casse', '', NULL, '2025-09-09 19:10:12', 2, 0, 0, 'INTERNE', NULL),
(19, 'nuit', '', NULL, '2025-09-09 19:24:36', 2, 0, 0, 'INTERNE', NULL),
(20, 'Syphony', '', NULL, '2025-09-09 19:31:26', 2, 0, 0, 'INTERNE', NULL),
(21, 'Lab', '', NULL, '2025-09-09 19:46:31', 2, 0, 0, 'INTERNE', NULL),
(22, 'vien', '', NULL, '2025-09-09 19:47:47', 2, 0, 0, 'INTERNE', NULL),
(23, 'hyu', '', NULL, '2025-09-09 19:56:50', 2, 0, 0, 'INTERNE', NULL),
(24, 'haters', '', NULL, '2025-09-09 20:19:26', 2, 0, 0, 'INTERNE', NULL),
(25, 'washa', '', NULL, '2025-09-09 20:20:43', 2, 0, 0, 'INTERNE', NULL),
(26, 'ohoh', '', NULL, '2025-09-09 20:23:47', 2, 0, 0, 'INTERNE', NULL),
(27, 'ohoho', '', NULL, '2025-09-09 20:25:15', 2, 0, 0, 'INTERNE', NULL),
(28, 'jun', '', NULL, '2025-09-09 23:49:37', 2, 0, 0, 'INTERNE', NULL),
(29, 'junn', '', NULL, '2025-09-09 23:52:10', 2, 0, 0, 'INTERNE', NULL),
(30, 'jalo', '', NULL, '2025-09-10 00:04:08', 2, 0, 0, 'INTERNE', NULL),
(31, 'fr', '', NULL, '2025-09-10 00:17:05', 2, 0, 0, 'INTERNE', NULL),
(43, 'dfg', 'dfg', NULL, '2025-09-10 02:09:29', 2, 0, 0, 'INTERNE', NULL),
(44, 'eee', '', NULL, '2025-09-10 02:12:51', 2, 0, 0, 'INTERNE', NULL),
(45, 'rr', '', NULL, '2025-09-10 02:13:59', 2, 0, 0, 'INTERNE', NULL),
(46, 'ff', '', NULL, '2025-09-10 02:15:19', 2, 0, 0, 'INTERNE', NULL),
(47, 'vv', '', NULL, '2025-09-10 02:16:05', 2, 0, 0, 'INTERNE', NULL),
(48, 'tt', '', NULL, '2025-09-10 02:18:03', 2, 0, 0, 'INTERNE', NULL),
(49, 'kkk', '', NULL, '2025-09-10 02:25:44', 2, 0, 0, 'INTERNE', NULL),
(50, 'k', '', NULL, '2025-09-10 02:26:09', 2, 0, 0, 'INTERNE', NULL),
(51, 'y', '', NULL, '2025-09-10 02:28:23', 2, 0, 0, 'INTERNE', NULL),
(52, '123', '', NULL, '2025-09-10 02:32:58', 2, 0, 0, 'INTERNE', NULL),
(53, 'nn', '', NULL, '2025-09-10 02:49:19', 2, 0, 0, 'INTERNE', NULL),
(54, 'mm', '', NULL, '2025-09-10 02:56:44', 2, 0, 0, 'INTERNE', NULL),
(55, 'frfr', '', NULL, '2025-09-10 03:01:43', 2, 0, 0, 'INTERNE', NULL),
(56, 'ik', '', NULL, '2025-09-10 03:10:14', 2, 0, 0, 'INTERNE', NULL),
(57, 'll', '', NULL, '2025-09-10 03:14:19', 2, 0, 0, 'INTERNE', NULL),
(58, 'Teste', '', NULL, '2025-09-10 03:16:33', 2, 0, 0, 'INTERNE', NULL),
(59, 'da', '', NULL, '2025-09-10 03:21:19', 2, 0, 0, 'INTERNE', NULL),
(60, 'ml', '', NULL, '2025-09-10 03:38:56', 2, 0, 0, 'INTERNE', NULL),
(61, 're', 'uploads/documents/re/', NULL, '2025-09-10 05:38:52', 2, 0, 0, 'INTERNE', NULL),
(62, 'rap', 'uploads/documents/rap/', NULL, '2025-09-10 06:00:58', 2, 0, 0, 'INTERNE', NULL),
(63, 'vunja', 'uploads/documents/vunja/', NULL, '2025-09-10 06:52:12', 2, 0, 0, 'INTERNE', NULL),
(64, 'sawa', 'uploads/documents/sawa/', NULL, '2025-09-10 08:58:51', 2, 0, 0, 'INTERNE', NULL),
(65, 'EvrardDoc', 'uploads/documents/EvrardDoc/', 1, '2025-09-15 00:28:15', 3, 0, 0, 'INTERNE', NULL),
(66, 'non', 'uploads/documents/non/', 1, '2025-09-15 00:39:16', 3, 0, 0, 'INTERNE', NULL),
(67, 'EvrardDocs', 'uploads/documents/EvrardDocs/', 1, '2025-09-15 02:17:01', 3, 1, 0, 'INTERNE', '2025-10-09 18:27:09'),
(68, 'africano', 'uploads/documents/africano/', 1, '2025-09-16 01:18:47', 2, 0, 0, 'INTERNE', NULL),
(69, 'forevers', 'uploads/documents/forevers/', 1, '2025-09-16 15:53:01', 3, 0, 0, 'INTERNE', NULL),
(70, 'take', 'uploads/documents/take/', 1, '2025-09-16 16:05:44', 3, 1, 0, 'INTERNE', '2025-10-08 04:12:24'),
(71, 'all', 'uploads/documents/all/', 1, '2025-09-17 10:36:38', 3, 0, 0, 'INTERNE', NULL),
(72, 'test1', 'uploads/documents/test1/', 1, '2025-09-26 09:14:18', 2, 0, 0, 'INTERNE', NULL),
(73, 'Envoie', 'uploads/documents/Envoie/', 1, '2025-10-09 16:47:33', 2, 0, 0, 'INTERNE', NULL),
(74, 'Magic', 'uploads/documents/Magic/', 1, '2025-10-09 19:34:27', 3, 0, 0, 'INTERNE', NULL),
(75, 'sur', 'uploads/documents/sur/', 1, '2025-10-09 20:20:09', 3, 1, 0, 'INTERNE', '2025-10-09 20:21:09'),
(76, 'atelier', 'uploads/documents/atelier/', 2, '2025-10-09 20:59:34', 4, 1, 0, 'INTERNE', '2025-10-14 10:03:02'),
(77, 'Mac', 'uploads/documents/Mac/', 1, '2025-10-10 18:07:56', 3, 0, 0, 'INTERNE', NULL),
(78, 'Ring', 'uploads/documents/Ring/', 2, '2025-10-10 20:23:40', 4, 1, 0, 'INTERNE', '2025-10-12 12:35:00'),
(79, 'Days', 'uploads/documents/Days/', 1, '2025-10-10 20:28:05', 3, 1, 0, 'INTERNE', '2025-10-13 17:36:52'),
(80, 'wow', 'uploads/documents/wow/', 2, '2025-10-12 11:28:06', 5, 1, 0, 'INTERNE', '2025-10-12 12:03:03'),
(81, 'Number', 'uploads/documents/Number/', 2, '2025-10-12 12:41:10', 5, 0, 0, 'INTERNE', NULL),
(82, 'Plan', 'uploads/documents/Plan/', 2, '2025-10-12 12:58:56', 5, 0, 0, 'INTERNE', NULL),
(83, 'Setic', 'uploads/documents/Setic/', 2, '2025-10-12 18:10:03', 4, 0, 0, 'INTERNE', NULL),
(84, 'Kala', 'uploads/documents/Kala/', 1, '2025-10-13 18:09:36', 2, 0, 0, 'INTERNE', NULL),
(85, 'Git', 'uploads/documents/Git/', 1, '2025-10-13 19:28:36', 3, 0, 0, 'INTERNE', NULL),
(86, 'creation', 'uploads/documents/creation/', 1, '2025-10-14 09:36:25', 3, 0, 0, 'INTERNE', NULL),
(87, 'image', 'uploads/documents/image/', 1, '2025-10-15 19:13:21', 2, 0, 0, 'INTERNE', NULL),
(88, 'Self', 'uploads/documents/Self/', 1, '2025-10-16 18:38:45', 2, 0, 0, 'INTERNE', NULL),
(89, 'Selfs', 'uploads/documents/Selfs/', 1, '2025-10-16 18:47:02', 2, 0, 0, 'INTERNE', NULL),
(90, 'envoieTest', 'uploads/documents/envoieTest/', 1, '2025-10-17 13:52:50', 2, 0, 0, 'INTERNE', NULL),
(91, 'key', 'uploads/documents/key/', 2, '2025-10-17 15:10:04', 5, 0, 0, 'INTERNE', NULL),
(92, 'Services', 'uploads/documents/Services/', 1, '2025-10-17 17:04:37', 2, 0, 0, 'INTERNE', NULL),
(93, 'hack', 'uploads/documents/hack/', 1, '2025-10-17 18:49:57', 2, 0, 0, 'INTERNE', NULL),
(94, 'General', 'uploads/documents/General/', 1, '2025-10-19 12:38:15', 2, 0, 0, 'INTERNE', NULL),
(95, 'test sevice', 'uploads/documents/test sevice/', 1, '2025-10-19 13:17:07', 2, 0, 0, 'INTERNE', NULL),
(96, 'last', 'uploads/documents/last/', 1, '2025-10-19 15:37:11', 2, 0, 0, 'INTERNE', NULL),
(97, 'admin', 'uploads/documents/admin/', 1, '2025-10-22 13:30:39', 2, 0, 0, 'INTERNE', NULL),
(98, 'Servicess', 'uploads/documents/Servicess/', 1, '2025-10-22 13:48:37', 2, 0, 0, 'INTERNE', NULL);

--
-- Déclencheurs `dossiers`
--
DELIMITER $$
CREATE TRIGGER `after_dossier_insert` AFTER INSERT ON `dossiers` FOR EACH ROW BEGIN
    -- Créer les entrées d'état pour tous les employés du service (sauf le créateur)
    INSERT INTO etatdossierutilisateur (dossier_id, employe_id, etat)
    SELECT NEW.id, e.id, 'NON_OUVERT'
    FROM employes e
    WHERE e.service_id = NEW.service_id 
    AND e.est_actif = TRUE
    AND e.id != NEW.createur_id;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Structure de la table `employes`
--

CREATE TABLE `employes` (
  `id` int(11) NOT NULL,
  `nom` varchar(100) NOT NULL,
  `prenom` varchar(100) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `service_id` int(11) DEFAULT NULL,
  `est_actif` tinyint(1) DEFAULT 1,
  `date_creation` datetime DEFAULT current_timestamp(),
  `date_suppression` datetime DEFAULT NULL,
  `role` enum('ADMIN','USER') DEFAULT 'USER',
  `role_service` enum('EMPLOYE','CHEF_SERVICE','ADMIN_SERVICE','RESSOURCES_HUMAINES','SECRETAIRE_EXECUTIVE') DEFAULT 'EMPLOYE',
  `derniere_connexion` datetime DEFAULT NULL,
  `photo` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `employes`
--

INSERT INTO `employes` (`id`, `nom`, `prenom`, `email`, `password`, `service_id`, `est_actif`, `date_creation`, `date_suppression`, `role`, `role_service`, `derniere_connexion`, `photo`) VALUES
(2, 'Héritier', 'Ndireze', 'heritierndireze2@gmail.com', '$2y$10$IKC6deaa.JSnyCKxKvI45eUUmxwUQ9WbT9ebomPjaEx97bS/rDJlC', 1, 1, '2025-08-21 20:54:07', NULL, 'ADMIN', 'EMPLOYE', '2026-05-11 09:41:36', 'uploads/users/1760693138Screenshot_20221112-154729_1.png'),
(3, 'Munezero', 'Evrard', 'munezeroevrard@gmail.com', '$2y$10$CbYMBRo6e4hfPs10qtglYuwHkTnqrNgwM94xW6TyPkeF/Bxco06iG', 1, 1, '2025-09-15 00:23:58', NULL, 'USER', 'EMPLOYE', '2025-10-20 10:44:25', 'uploads/users/1760699101440841177_319689384275361_8658690916555856224_n.jpg'),
(4, 'Fabrice', 'Niyonzima', 'faba@gmail.com', '$2y$10$jV0//uN7FauVdHhQvUTC.OSvmOyzq/7fdQ9i0cyj5XOzUP8CETiBy', 2, 1, '2025-10-09 00:57:53', NULL, 'USER', 'EMPLOYE', '2025-10-22 13:45:28', NULL),
(5, 'Mathieu', 'Jean', 'jean@gmail.com', '$2y$10$qWEdQxLQ9XHeC1SLmEOXrOV/PeMGqI4WGwtOSXGDe.OD5NC7bfV6C', 2, 1, '2025-10-09 20:32:35', NULL, 'USER', 'CHEF_SERVICE', '2025-10-20 11:35:46', NULL),
(6, 'Bienvenu', 'IRAKOZE', 'bienvenu@gmail.com', '$2y$10$hsjneOrSqeOr1KD64aRJsueJArwt9IYNh66AxETF4.HGDLGrxvfMK', 1, 1, '2025-10-20 20:22:34', NULL, 'ADMIN', 'SECRETAIRE_EXECUTIVE', NULL, NULL);

-- --------------------------------------------------------

--
-- Structure de la table `envoidossiers`
--

CREATE TABLE `envoidossiers` (
  `id` int(11) NOT NULL,
  `dossier_id` int(11) NOT NULL,
  `type_envoi` enum('SERVICE','ROLE_SERVICE') NOT NULL,
  `service_id` int(11) DEFAULT NULL,
  `role_service` enum('EMPLOYE','CHEF_SERVICE','ADMIN_SERVICE') DEFAULT NULL,
  `date_envoi` datetime DEFAULT current_timestamp(),
  `envoyeur_id` int(11) NOT NULL,
  `est_actif` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `envoidossiers`
--

INSERT INTO `envoidossiers` (`id`, `dossier_id`, `type_envoi`, `service_id`, `role_service`, `date_envoi`, `envoyeur_id`, `est_actif`) VALUES
(1, 71, 'SERVICE', 2, NULL, '2025-10-09 00:59:09', 2, 0),
(3, 72, 'SERVICE', 2, NULL, '2025-10-09 01:03:18', 2, 0),
(4, 69, 'SERVICE', 2, NULL, '2025-10-09 15:36:34', 2, 1),
(5, 72, 'SERVICE', 2, NULL, '2025-10-09 15:45:39', 2, 0),
(6, 72, 'SERVICE', 2, NULL, '2025-10-09 16:19:27', 2, 1),
(7, 67, 'SERVICE', 2, NULL, '2025-10-09 16:30:10', 2, 1),
(8, 6, 'SERVICE', 2, NULL, '2025-10-09 18:30:13', 2, 1),
(9, 9, 'SERVICE', 2, NULL, '2025-10-09 20:13:00', 3, 1),
(10, 74, 'SERVICE', 2, NULL, '2025-10-09 20:31:08', 2, 1),
(11, 71, 'SERVICE', 2, NULL, '2025-10-09 20:33:53', 2, 1),
(12, 10, 'SERVICE', 2, NULL, '2025-10-09 20:40:19', 2, 1),
(13, 76, 'SERVICE', 1, NULL, '2025-10-09 20:59:51', 4, 1),
(14, 77, 'SERVICE', 2, NULL, '2025-10-10 18:08:12', 3, 0),
(15, 80, 'SERVICE', 1, NULL, '2025-10-12 11:34:58', 5, 0),
(16, 78, 'SERVICE', 1, NULL, '2025-10-12 12:21:16', 4, 0),
(17, 78, 'SERVICE', 1, NULL, '2025-10-12 12:27:06', 4, 1),
(18, 82, 'SERVICE', 1, NULL, '2025-10-12 12:59:07', 5, 0),
(19, 82, 'SERVICE', 1, NULL, '2025-10-12 17:42:28', 5, 0),
(20, 82, 'SERVICE', 1, NULL, '2025-10-12 18:05:58', 4, 1),
(21, 83, 'SERVICE', 1, NULL, '2025-10-12 18:10:20', 4, 0),
(22, 83, 'SERVICE', 1, NULL, '2025-10-12 18:46:00', 4, 1),
(23, 79, 'SERVICE', 2, NULL, '2025-10-13 17:32:17', 2, 1),
(27, 86, 'SERVICE', 2, NULL, '2025-10-14 09:41:22', 3, 0),
(28, 86, 'SERVICE', 2, NULL, '2025-10-14 10:15:08', 2, 1),
(29, 88, 'SERVICE', 2, NULL, '2025-10-17 13:05:40', 3, 0),
(30, 88, 'SERVICE', 2, NULL, '2025-10-17 13:22:26', 2, 0),
(31, 89, 'SERVICE', 2, NULL, '2025-10-17 13:22:46', 2, 0),
(32, 88, 'SERVICE', 2, NULL, '2025-10-17 13:24:21', 2, 0),
(33, 88, 'SERVICE', 2, NULL, '2025-10-17 13:52:17', 2, 1),
(34, 90, 'SERVICE', 2, NULL, '2025-10-17 13:53:08', 2, 0),
(35, 89, 'SERVICE', 2, NULL, '2025-10-17 13:54:02', 2, 0),
(36, 89, 'SERVICE', 2, NULL, '2025-10-17 13:54:40', 2, 0),
(37, 87, 'SERVICE', 2, NULL, '2025-10-17 14:00:52', 2, 0),
(38, 87, 'SERVICE', 2, NULL, '2025-10-17 14:02:21', 2, 0),
(39, 87, 'SERVICE', 2, NULL, '2025-10-17 14:55:20', 2, 1),
(40, 90, 'SERVICE', 2, NULL, '2025-10-17 14:58:56', 2, 1),
(44, 90, 'ROLE_SERVICE', NULL, 'CHEF_SERVICE', '2025-10-17 17:01:46', 2, 0),
(45, 92, 'ROLE_SERVICE', 2, 'CHEF_SERVICE', '2025-10-17 17:05:08', 2, 0),
(66, 92, 'ROLE_SERVICE', NULL, 'CHEF_SERVICE', '2025-10-17 18:41:22', 2, 1),
(69, 44, 'ROLE_SERVICE', NULL, 'CHEF_SERVICE', '2025-10-17 18:51:41', 2, 1),
(80, 93, 'ROLE_SERVICE', NULL, 'CHEF_SERVICE', '2025-10-17 19:14:24', 2, 1),
(81, 77, 'ROLE_SERVICE', NULL, 'CHEF_SERVICE', '2025-10-17 19:15:40', 2, 1),
(82, 93, 'SERVICE', 2, NULL, '2025-10-17 19:40:03', 3, 1),
(83, 94, 'ROLE_SERVICE', NULL, 'CHEF_SERVICE', '2025-10-19 12:44:45', 2, 1),
(84, 95, 'ROLE_SERVICE', NULL, 'CHEF_SERVICE', '2025-10-19 13:17:18', 2, 1),
(85, 96, 'SERVICE', 2, NULL, '2025-10-19 15:37:24', 2, 1),
(86, 97, 'SERVICE', 2, NULL, '2025-10-22 13:44:45', 2, 1),
(87, 98, 'SERVICE', 2, NULL, '2025-10-22 13:50:20', 2, 1);

--
-- Déclencheurs `envoidossiers`
--
DELIMITER $$
CREATE TRIGGER `after_envoi_dossier_insert` AFTER INSERT ON `envoidossiers` FOR EACH ROW BEGIN
	DECLARE v_dossier_nom VARCHAR(255);
	DECLARE v_done INT DEFAULT 0;
	DECLARE v_recipient_id INT;
	DECLARE cur_recipients CURSOR FOR
		-- Cas 1: envoi par service → tous les employés actifs du service destinataire
		SELECT e.id FROM Employes e
		WHERE NEW.type_envoi = 'SERVICE'
		  AND e.service_id = NEW.service_id
		  AND e.est_actif = TRUE
		  AND e.id <> NEW.envoyeur_id
		UNION
		-- Cas 2: envoi par rôle → employés du service du dossier avec ce rôle
		SELECT e2.id FROM Employes e2
		JOIN Dossiers d2 ON d2.id = NEW.dossier_id
		WHERE NEW.type_envoi = 'ROLE_SERVICE'
		  AND e2.service_id = d2.service_id
		  AND e2.role_service = NEW.role_service
		  AND e2.est_actif = TRUE
		  AND e2.id <> NEW.envoyeur_id;
	DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_done = 1;

	-- Nom du dossier pour le message
	SELECT nom INTO v_dossier_nom FROM Dossiers WHERE id = NEW.dossier_id;

	OPEN cur_recipients;
	recipients_loop:LOOP
		FETCH cur_recipients INTO v_recipient_id;
		IF v_done = 1 THEN
			LEAVE recipients_loop;
		END IF;
		INSERT INTO Notifications (dossier_id, service_id, uploader_id, recipient_id, message)
		VALUES (
			NEW.dossier_id,
			COALESCE(NEW.service_id, (SELECT service_id FROM Dossiers WHERE id = NEW.dossier_id)),
			NEW.envoyeur_id,
			v_recipient_id,
			CONCAT('Vous avez reçu le dossier "', v_dossier_nom, '"')
		);
	END LOOP;
	CLOSE cur_recipients;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Structure de la table `etatdossierutilisateur`
--

CREATE TABLE `etatdossierutilisateur` (
  `id` int(11) NOT NULL,
  `dossier_id` int(11) NOT NULL,
  `employe_id` int(11) NOT NULL,
  `etat` enum('NON_OUVERT','TRAITEMENT','CLOTURE') DEFAULT 'NON_OUVERT',
  `date_ouverture` datetime DEFAULT NULL,
  `date_cloture` datetime DEFAULT NULL,
  `date_derniere_modification` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `etatdossierutilisateur`
--

INSERT INTO `etatdossierutilisateur` (`id`, `dossier_id`, `employe_id`, `etat`, `date_ouverture`, `date_cloture`, `date_derniere_modification`) VALUES
(1, 72, 3, 'TRAITEMENT', '2025-10-09 18:05:59', NULL, '2025-10-09 18:11:13'),
(2, 68, 3, 'TRAITEMENT', '2025-10-08 02:51:03', '2025-10-08 02:51:54', '2025-10-08 02:51:54'),
(3, 68, 2, 'TRAITEMENT', '2025-10-07 18:20:06', NULL, '2025-10-08 03:04:39'),
(4, 11, 3, 'CLOTURE', '2025-10-08 03:39:29', '2025-10-08 03:53:52', '2025-10-08 03:53:52'),
(5, 11, 2, 'TRAITEMENT', '2025-10-07 18:20:14', NULL, '2025-10-07 18:20:14'),
(6, 69, 2, 'TRAITEMENT', '2025-10-07 18:25:12', NULL, '2025-10-09 15:36:34'),
(7, 71, 2, 'TRAITEMENT', '2025-10-07 18:31:33', NULL, '2025-10-09 20:39:56'),
(8, 65, 2, 'TRAITEMENT', '2025-10-08 03:04:48', '2025-10-08 03:30:49', '2025-10-08 04:17:34'),
(9, 65, 3, 'TRAITEMENT', '2025-10-08 02:53:06', '2025-10-08 03:23:39', '2025-10-08 03:23:44'),
(10, 71, 3, 'TRAITEMENT', '2025-10-08 03:24:00', '2025-10-08 03:24:07', '2025-10-08 03:39:19'),
(11, 70, 2, 'CLOTURE', '2025-10-08 04:00:40', '2025-10-08 04:01:00', '2025-10-08 04:01:00'),
(12, 70, 3, 'CLOTURE', '2025-10-08 03:54:31', '2025-10-08 03:55:05', '2025-10-08 03:55:05'),
(13, 5, 3, 'CLOTURE', '2025-10-08 05:46:50', '2025-10-08 05:47:54', '2025-10-08 05:47:54'),
(14, 5, 2, 'CLOTURE', '2025-10-08 05:43:44', '2025-10-08 05:45:33', '2025-10-08 05:45:33'),
(15, 72, 2, 'TRAITEMENT', '2025-10-08 22:40:13', NULL, '2025-10-12 17:40:55'),
(16, 67, 2, 'CLOTURE', '2025-10-09 00:56:37', '2025-10-09 18:14:13', '2025-10-09 18:14:13'),
(17, 69, 4, 'TRAITEMENT', '2025-10-09 15:38:20', NULL, '2025-10-09 15:38:20'),
(18, 72, 4, 'TRAITEMENT', '2025-10-09 15:38:29', NULL, '2025-10-09 15:46:07'),
(19, 67, 4, 'CLOTURE', '2025-10-09 16:31:21', '2025-10-09 18:13:06', '2025-10-09 18:13:06'),
(20, 73, 3, 'NON_OUVERT', NULL, NULL, '2025-10-09 16:47:33'),
(21, 73, 2, 'TRAITEMENT', '2025-10-09 16:47:40', NULL, '2025-10-16 13:58:11'),
(22, 67, 3, 'CLOTURE', '2025-10-09 18:11:26', '2025-10-09 18:13:30', '2025-10-09 18:13:30'),
(23, 6, 3, 'CLOTURE', '2025-10-09 19:27:34', '2025-10-09 19:27:46', '2025-10-09 19:27:46'),
(24, 6, 2, 'CLOTURE', '2025-10-09 18:28:14', '2025-10-09 19:20:22', '2025-10-09 19:20:22'),
(25, 6, 4, 'CLOTURE', '2025-10-09 18:30:43', '2025-10-09 19:27:06', '2025-10-09 19:27:06'),
(26, 74, 2, 'TRAITEMENT', '2025-10-09 20:21:30', NULL, '2025-10-09 20:33:40'),
(27, 8, 3, 'CLOTURE', '2025-10-09 20:11:30', '2025-10-09 20:11:38', '2025-10-09 20:11:38'),
(28, 9, 3, 'CLOTURE', '2025-10-09 20:12:29', '2025-10-09 20:19:17', '2025-10-09 20:19:17'),
(29, 9, 4, 'CLOTURE', '2025-10-09 20:13:14', '2025-10-09 20:19:05', '2025-10-09 20:19:05'),
(30, 75, 2, 'CLOTURE', '2025-10-09 20:20:44', '2025-10-09 20:21:02', '2025-10-09 20:21:02'),
(31, 74, 3, 'TRAITEMENT', '2025-10-09 20:22:03', NULL, '2025-10-09 20:22:05'),
(32, 74, 4, 'TRAITEMENT', '2025-10-09 20:31:28', NULL, '2025-10-09 20:31:28'),
(33, 74, 5, 'TRAITEMENT', '2025-10-09 20:33:29', NULL, '2025-10-14 09:55:31'),
(34, 71, 5, 'TRAITEMENT', '2025-10-09 20:34:21', NULL, '2025-10-09 20:34:21'),
(35, 10, 3, 'TRAITEMENT', '2025-10-09 20:44:49', NULL, '2025-10-09 20:45:50'),
(36, 10, 2, 'CLOTURE', '2025-10-09 20:40:11', '2025-10-09 20:41:29', '2025-10-09 20:41:29'),
(37, 10, 4, 'CLOTURE', '2025-10-09 20:41:57', '2025-10-09 20:42:09', '2025-10-09 20:42:09'),
(38, 10, 5, 'CLOTURE', '2025-10-09 20:40:35', '2025-10-09 20:41:17', '2025-10-09 20:41:17'),
(40, 76, 5, 'CLOTURE', '2025-10-09 21:56:33', '2025-10-09 21:56:47', '2025-10-09 21:56:47'),
(41, 76, 4, 'CLOTURE', '2025-10-09 20:59:39', '2025-10-09 21:48:40', '2025-10-09 21:48:40'),
(42, 76, 2, 'CLOTURE', '2025-10-09 21:00:13', '2025-10-09 21:46:09', '2025-10-09 21:46:09'),
(43, 76, 3, 'CLOTURE', '2025-10-09 21:42:29', '2025-10-09 21:43:10', '2025-10-09 21:43:10'),
(44, 77, 2, 'TRAITEMENT', '2025-10-16 19:52:32', NULL, '2025-10-17 19:15:40'),
(45, 77, 3, 'TRAITEMENT', '2025-10-10 18:08:01', NULL, '2025-10-17 19:33:35'),
(46, 77, 4, 'TRAITEMENT', '2025-10-10 18:09:48', NULL, '2025-10-10 18:09:48'),
(47, 77, 5, 'NON_OUVERT', NULL, NULL, '2025-10-10 18:09:47'),
(49, 78, 5, 'CLOTURE', '2025-10-12 12:33:51', '2025-10-12 12:33:56', '2025-10-12 12:33:56'),
(50, 79, 2, 'CLOTURE', '2025-10-13 17:31:58', '2025-10-13 17:36:22', '2025-10-13 17:36:22'),
(51, 80, 4, 'CLOTURE', '2025-10-12 12:02:47', '2025-10-12 12:02:58', '2025-10-12 12:02:58'),
(52, 80, 5, 'CLOTURE', '2025-10-12 11:34:38', '2025-10-12 11:37:21', '2025-10-12 11:37:21'),
(53, 78, 4, 'CLOTURE', '2025-10-12 12:21:05', '2025-10-12 12:32:26', '2025-10-12 12:32:26'),
(54, 81, 4, 'NON_OUVERT', NULL, NULL, '2025-10-12 12:41:10'),
(55, 82, 4, 'CLOTURE', '2025-10-12 17:56:08', '2025-10-13 19:22:00', '2025-10-13 19:22:00'),
(56, 82, 5, 'CLOTURE', '2025-10-12 12:59:00', '2025-10-12 17:52:51', '2025-10-12 17:52:51'),
(57, 83, 5, 'TRAITEMENT', '2025-10-14 09:58:56', NULL, '2025-10-14 09:58:56'),
(58, 83, 4, 'TRAITEMENT', '2025-10-12 18:10:13', NULL, '2025-10-12 18:46:00'),
(59, 82, 2, 'CLOTURE', '2025-10-13 17:29:02', '2025-10-13 17:30:25', '2025-10-13 17:30:25'),
(60, 82, 3, 'CLOTURE', '2025-10-13 19:22:49', '2025-10-13 19:22:54', '2025-10-13 19:22:54'),
(62, 79, 3, 'CLOTURE', '2025-10-13 17:32:43', '2025-10-13 17:35:33', '2025-10-13 17:35:33'),
(63, 79, 4, 'CLOTURE', '2025-10-13 17:34:46', '2025-10-13 17:35:11', '2025-10-13 17:35:11'),
(64, 79, 5, 'CLOTURE', '2025-10-13 17:33:31', '2025-10-13 17:33:56', '2025-10-13 17:33:56'),
(66, 84, 3, 'CLOTURE', '2025-10-13 19:01:39', '2025-10-13 19:01:48', '2025-10-13 19:01:48'),
(67, 84, 2, 'TRAITEMENT', '2025-10-13 19:10:57', NULL, '2026-04-04 10:02:12'),
(68, 85, 2, 'TRAITEMENT', '2025-10-14 17:56:30', NULL, '2025-10-16 19:03:39'),
(69, 85, 3, 'TRAITEMENT', '2025-10-13 19:28:39', NULL, '2025-10-19 12:40:41'),
(70, 86, 2, 'TRAITEMENT', '2025-10-14 10:13:04', NULL, '2025-10-17 01:57:44'),
(71, 86, 3, 'CLOTURE', '2025-10-14 09:39:31', '2025-10-20 10:59:25', '2025-10-20 10:59:25'),
(72, 86, 4, 'NON_OUVERT', NULL, NULL, '2025-10-14 09:41:51'),
(73, 86, 5, 'TRAITEMENT', '2025-10-14 09:41:51', NULL, '2025-10-14 09:41:51'),
(74, 87, 3, 'NON_OUVERT', NULL, NULL, '2025-10-15 19:13:21'),
(75, 87, 2, 'TRAITEMENT', '2025-10-15 19:13:26', NULL, '2025-10-17 14:55:20'),
(76, 88, 3, 'CLOTURE', '2025-10-17 13:05:29', '2025-10-20 10:57:36', '2025-10-20 10:57:36'),
(77, 88, 2, 'TRAITEMENT', '2025-10-16 18:38:50', NULL, '2025-10-17 13:52:17'),
(78, 89, 3, 'NON_OUVERT', NULL, NULL, '2025-10-16 18:47:02'),
(79, 89, 2, 'TRAITEMENT', '2025-10-16 18:47:18', NULL, '2025-10-17 13:54:40'),
(80, 88, 4, 'TRAITEMENT', '2025-10-17 13:07:38', NULL, '2025-10-17 13:07:38'),
(81, 88, 5, 'CLOTURE', '2025-10-19 13:15:53', '2025-10-20 11:37:23', '2025-10-20 11:37:23'),
(83, 90, 3, 'NON_OUVERT', NULL, NULL, '2025-10-17 13:52:50'),
(84, 90, 2, 'TRAITEMENT', '2025-10-17 13:52:54', NULL, '2025-10-22 13:27:46'),
(85, 91, 4, 'NON_OUVERT', NULL, NULL, '2025-10-17 15:10:04'),
(86, 91, 5, 'TRAITEMENT', '2025-10-17 15:10:08', NULL, '2025-10-17 15:10:08'),
(87, 92, 3, 'NON_OUVERT', NULL, NULL, '2025-10-17 17:04:37'),
(88, 92, 2, 'TRAITEMENT', '2025-10-17 17:04:42', NULL, '2025-10-22 13:27:53'),
(89, 93, 3, 'CLOTURE', '2025-10-17 19:39:47', '2025-10-20 10:58:35', '2025-10-20 10:58:35'),
(90, 93, 2, 'TRAITEMENT', '2025-10-17 18:50:02', NULL, '2025-10-17 19:14:24'),
(91, 94, 3, 'NON_OUVERT', NULL, NULL, '2025-10-19 12:38:15'),
(92, 94, 2, 'TRAITEMENT', '2025-10-19 12:38:19', NULL, '2025-10-19 13:15:57'),
(93, 95, 3, 'CLOTURE', '2025-10-20 10:44:33', '2025-10-20 10:44:42', '2025-10-20 10:44:42'),
(94, 95, 2, 'CLOTURE', '2025-10-19 13:17:10', '2025-10-20 10:40:53', '2025-10-20 10:40:53'),
(95, 95, 5, 'CLOTURE', '2025-10-19 15:07:46', '2025-10-20 10:43:15', '2025-10-20 10:43:15'),
(96, 96, 3, 'NON_OUVERT', NULL, NULL, '2025-10-19 15:37:11'),
(97, 96, 2, 'TRAITEMENT', '2025-10-19 15:37:15', NULL, '2025-10-22 08:57:14'),
(98, 96, 4, 'NON_OUVERT', NULL, NULL, '2025-10-19 15:38:57'),
(99, 96, 5, 'CLOTURE', '2025-10-19 15:38:57', '2025-10-20 11:36:09', '2025-10-20 11:36:09'),
(100, 97, 3, 'NON_OUVERT', NULL, NULL, '2025-10-22 13:30:39'),
(101, 97, 6, 'NON_OUVERT', NULL, NULL, '2025-10-22 13:30:39'),
(103, 97, 2, 'TRAITEMENT', '2025-10-22 13:31:09', NULL, '2025-10-22 13:46:01'),
(104, 97, 4, 'TRAITEMENT', '2025-10-22 13:45:48', NULL, '2025-10-22 13:47:51'),
(105, 97, 5, 'NON_OUVERT', NULL, NULL, '2025-10-22 13:45:48'),
(107, 98, 3, 'NON_OUVERT', NULL, NULL, '2025-10-22 13:48:37'),
(108, 98, 6, 'NON_OUVERT', NULL, NULL, '2025-10-22 13:48:37'),
(110, 98, 2, 'TRAITEMENT', '2025-10-22 13:50:12', NULL, '2026-04-04 10:01:11'),
(111, 98, 4, 'CLOTURE', '2025-10-22 13:50:44', '2025-10-22 13:51:11', '2025-10-22 13:51:11'),
(112, 98, 5, 'NON_OUVERT', NULL, NULL, '2025-10-22 13:50:44');

-- --------------------------------------------------------

--
-- Structure de la table `historiqueactions`
--

CREATE TABLE `historiqueactions` (
  `id` int(11) NOT NULL,
  `employe_id` int(11) NOT NULL,
  `type_action_id` int(11) NOT NULL,
  `document_id` int(11) DEFAULT NULL,
  `dossier_id` int(11) DEFAULT NULL,
  `employe_cible_id` int(11) DEFAULT NULL,
  `details` text DEFAULT NULL,
  `date_action` datetime DEFAULT current_timestamp(),
  `adresse_ip` varchar(45) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `historiqueactions`
--

INSERT INTO `historiqueactions` (`id`, `employe_id`, `type_action_id`, `document_id`, `dossier_id`, `employe_cible_id`, `details`, `date_action`, `adresse_ip`) VALUES
(1, 3, 11, NULL, NULL, NULL, 'Connexion au système', '2025-10-10 20:19:04', '::1'),
(2, 3, 11, NULL, NULL, NULL, 'Connexion au système', '2025-10-10 20:23:11', '::1'),
(3, 4, 11, NULL, NULL, NULL, 'Connexion au système', '2025-10-10 20:23:40', '::1'),
(4, 4, 11, NULL, NULL, NULL, 'Connexion au système', '2025-10-10 20:23:40', '::1'),
(5, 4, 11, NULL, NULL, NULL, 'Connexion au système', '2025-10-10 20:23:48', '::1'),
(6, 3, 11, NULL, NULL, NULL, 'Connexion au système', '2025-10-10 20:24:27', '::1'),
(7, 3, 11, NULL, NULL, NULL, 'Connexion au système', '2025-10-10 20:25:19', '::1'),
(8, 3, 12, NULL, NULL, NULL, 'Déconnexion du système', '2025-10-10 20:28:53', '::1'),
(9, 2, 12, NULL, NULL, NULL, 'Déconnexion du système', '2025-10-10 20:35:48', '::1'),
(10, 2, 12, NULL, NULL, NULL, 'Déconnexion du système', '2025-10-10 20:37:04', '::1'),
(11, 3, 12, NULL, NULL, NULL, 'Déconnexion du système', '2025-10-12 10:59:43', '::1'),
(12, 3, 11, NULL, NULL, NULL, 'Connexion au système', '2025-10-12 11:26:01', '::1'),
(13, 3, 12, NULL, NULL, NULL, 'Déconnexion du système', '2025-10-12 11:26:22', '::1'),
(14, 5, 11, NULL, NULL, NULL, 'Connexion au système', '2025-10-12 11:27:38', '::1'),
(15, 5, 15, NULL, 80, NULL, 'Retrait de l\'envoi du dossier \"wow\" à Service ID: 1', '2025-10-12 11:36:23', '::1'),
(16, 5, 12, NULL, NULL, NULL, 'Déconnexion du système', '2025-10-12 11:41:40', '::1'),
(17, 5, 11, NULL, NULL, NULL, 'Connexion au système', '2025-10-12 11:58:17', '::1'),
(18, 5, 12, NULL, NULL, NULL, 'Déconnexion du système', '2025-10-12 12:02:12', '::1'),
(19, 4, 11, NULL, NULL, NULL, 'Connexion au système', '2025-10-12 12:02:16', '::1'),
(20, 4, 15, NULL, 78, NULL, 'Retrait de l\'envoi du dossier \"Ring\" à Service ID: 1', '2025-10-12 12:26:58', '::1'),
(21, 4, 12, NULL, NULL, NULL, 'Déconnexion du système', '2025-10-12 12:33:33', '::1'),
(22, 5, 11, NULL, NULL, NULL, 'Connexion au système', '2025-10-12 12:33:42', '::1'),
(23, 5, 17, NULL, 78, NULL, 'Archivage du dossier \"Ring\"', '2025-10-12 12:35:00', '::1'),
(24, 5, 20, NULL, 81, NULL, 'Création du dossier \"Number\"', '2025-10-12 12:41:10', '::1'),
(25, 5, 20, NULL, 82, NULL, 'Création du dossier \"Plan\"', '2025-10-12 12:58:56', '::1'),
(26, 5, 15, NULL, 82, NULL, 'Retrait de l\'envoi du dossier \"Plan\" à Service ID: 1', '2025-10-12 17:40:58', '::1'),
(27, 5, 15, NULL, 82, NULL, 'Retrait de l\'envoi du dossier \"Plan\" à Service ID: 1', '2025-10-12 17:52:45', '::1'),
(28, 5, 12, NULL, NULL, NULL, 'Déconnexion du système', '2025-10-12 17:55:54', '::1'),
(29, 4, 11, NULL, NULL, NULL, 'Connexion au système', '2025-10-12 17:56:01', '::1'),
(30, 4, 20, NULL, 83, NULL, 'Création du dossier \"Setic\"', '2025-10-12 18:10:04', '::1'),
(31, 4, 15, NULL, 83, NULL, 'Retrait de l\'envoi du dossier \"Setic\" à Service ID: 1', '2025-10-12 18:45:50', '::1'),
(32, 5, 11, NULL, NULL, NULL, 'Connexion au système', '2025-10-13 17:26:04', '::1'),
(33, 2, 12, NULL, NULL, NULL, 'Déconnexion du système', '2025-10-13 17:32:34', '::1'),
(34, 3, 11, NULL, NULL, NULL, 'Connexion au système', '2025-10-13 17:32:39', '::1'),
(35, 5, 12, NULL, NULL, NULL, 'Déconnexion du système', '2025-10-13 17:34:31', '::1'),
(36, 4, 11, NULL, NULL, NULL, 'Connexion au système', '2025-10-13 17:34:37', '::1'),
(37, 3, 12, NULL, NULL, NULL, 'Déconnexion du système', '2025-10-13 17:35:37', '::1'),
(38, 2, 11, NULL, NULL, NULL, 'Connexion au système', '2025-10-13 17:35:59', '::1'),
(39, 2, 17, NULL, 79, NULL, 'Archivage du dossier \"Days\"', '2025-10-13 17:36:52', '::1'),
(40, 2, 20, NULL, 84, NULL, 'Création du dossier \"Kala\"', '2025-10-13 18:09:36', '::1'),
(41, 2, 12, NULL, NULL, NULL, 'Déconnexion du système', '2025-10-13 19:01:03', '::1'),
(42, 3, 11, NULL, NULL, NULL, 'Connexion au système', '2025-10-13 19:01:09', '::1'),
(43, 3, 12, NULL, NULL, NULL, 'Déconnexion du système', '2025-10-13 19:06:25', '::1'),
(44, 2, 11, NULL, NULL, NULL, 'Connexion au système', '2025-10-13 19:06:32', '::1'),
(45, 2, 12, NULL, NULL, NULL, 'Déconnexion du système', '2025-10-13 19:22:06', '::1'),
(46, 3, 11, NULL, NULL, NULL, 'Connexion au système', '2025-10-13 19:22:15', '::1'),
(47, 3, 20, NULL, 85, NULL, 'Création du dossier \"Git\"', '2025-10-13 19:28:36', '::1'),
(48, 2, 11, NULL, NULL, NULL, 'Connexion au système', '2025-10-13 20:02:55', '::1'),
(49, 5, 11, NULL, NULL, NULL, 'Connexion au système', '2025-10-14 08:50:40', '::1'),
(50, 3, 20, NULL, 86, NULL, 'Création du dossier \"creation\"', '2025-10-14 09:36:25', '::1'),
(51, 3, 15, NULL, 86, NULL, 'Retrait de l\'envoi du dossier \"creation\" à Service ID: 2', '2025-10-14 09:42:21', '::1'),
(52, 5, 17, NULL, 76, NULL, 'Archivage du dossier \"atelier\"', '2025-10-14 10:03:02', '::1'),
(53, 5, 12, NULL, NULL, NULL, 'Déconnexion du système', '2025-10-14 10:09:52', '::1'),
(54, 4, 11, NULL, NULL, NULL, 'Connexion au système', '2025-10-14 10:10:28', '::1'),
(55, 3, 12, NULL, NULL, NULL, 'Déconnexion du système', '2025-10-14 10:10:42', '::1'),
(56, 2, 11, NULL, NULL, NULL, 'Connexion au système', '2025-10-14 10:10:49', '::1'),
(57, 2, 20, NULL, 87, NULL, 'Création du dossier \"image\"', '2025-10-15 19:13:21', '::1'),
(59, 2, 11, NULL, NULL, NULL, 'Connexion au système', '2025-10-16 14:47:54', '::1'),
(60, 2, 20, NULL, 88, NULL, 'Création du dossier \"Self\"', '2025-10-16 18:38:46', '::1'),
(61, 2, 20, NULL, 89, NULL, 'Création du dossier \"Selfs\"', '2025-10-16 18:47:02', '::1'),
(62, 2, 12, NULL, NULL, NULL, 'Déconnexion du système', '2025-10-17 02:28:45', '::1'),
(63, 2, 11, NULL, NULL, NULL, 'Connexion au système', '2025-10-17 02:28:50', '::1'),
(64, 2, 12, NULL, NULL, NULL, 'Déconnexion du système', '2025-10-17 11:26:37', '::1'),
(65, 2, 11, NULL, NULL, NULL, 'Connexion au système', '2025-10-17 11:26:46', '::1'),
(66, 2, 12, NULL, NULL, NULL, 'Déconnexion du système', '2025-10-17 11:43:33', '::1'),
(67, 3, 11, NULL, NULL, NULL, 'Connexion au système', '2025-10-17 11:43:38', '::1'),
(68, 3, 18, NULL, NULL, NULL, 'Modification d\'un utilisateur 3', '2025-10-17 12:25:25', '::1'),
(69, 3, 18, NULL, NULL, NULL, 'Modification d\'un utilisateur 3', '2025-10-17 12:31:10', '::1'),
(70, 3, 18, NULL, NULL, NULL, NULL, '2025-10-17 12:33:23', '::1'),
(71, 3, 18, NULL, NULL, NULL, 'Modification d\'un utilisateur (\'prenom\')', '2025-10-17 12:53:15', '::1'),
(72, 3, 18, NULL, NULL, NULL, 'Modification d\'un utilisateur Munezero', '2025-10-17 13:03:57', '::1'),
(73, 3, 18, NULL, NULL, NULL, 'Modification d\'un utilisateur Munezero Evrard', '2025-10-17 13:05:02', '::1'),
(74, 4, 11, NULL, NULL, NULL, 'Connexion au système', '2025-10-17 13:06:51', '::1'),
(75, 3, 12, NULL, NULL, NULL, 'Déconnexion du système', '2025-10-17 13:18:51', '::1'),
(76, 2, 11, NULL, NULL, NULL, 'Connexion au système', '2025-10-17 13:18:57', '::1'),
(77, 2, 15, NULL, 88, NULL, 'Retrait de l\'envoi du dossier \"Self\" à Service ID: 2', '2025-10-17 13:19:19', '::1'),
(78, 2, 15, NULL, 89, NULL, 'Retrait de l\'envoi du dossier \"Selfs\" à Service ID: 2', '2025-10-17 13:24:01', '::1'),
(79, 2, 15, NULL, 88, NULL, 'Retrait de l\'envoi du dossier \"Self\" à Service ID: 2', '2025-10-17 13:24:12', '::1'),
(80, 2, 15, NULL, 88, NULL, 'Retrait de l\'envoi du dossier \"Self\" à Service ID: 2', '2025-10-17 13:52:05', '::1'),
(81, 2, 20, NULL, 90, NULL, 'Création du dossier \"envoieTest\"', '2025-10-17 13:52:50', '::1'),
(82, 2, 15, NULL, 89, NULL, 'Retrait de l\'envoi du dossier \"Selfs\" à Service ID: 2', '2025-10-17 13:54:28', '::1'),
(83, 2, 15, NULL, 89, NULL, 'Retrait de l\'envoi du dossier \"Selfs\" à Service ID: 2', '2025-10-17 14:00:31', '::1'),
(84, 2, 15, NULL, 87, NULL, 'Retrait de l\'envoi du dossier \"image\" à Service ID: 2', '2025-10-17 14:02:08', '::1'),
(85, 2, 15, NULL, 87, NULL, 'Retrait de l\'envoi du dossier \"image\" à Service ID: 2', '2025-10-17 14:54:58', '::1'),
(86, 2, 15, NULL, 90, NULL, 'Retrait de l\'envoi du dossier \"envoieTest\" à Service ID: 2', '2025-10-17 14:58:49', '::1'),
(87, 2, 14, NULL, 90, NULL, 'Envoi du dossier \"envoieTest\" service', '2025-10-17 14:58:56', '::1'),
(88, 5, 11, NULL, NULL, NULL, 'Connexion au système', '2025-10-17 15:00:32', '::1'),
(89, 5, 20, NULL, 91, NULL, 'Création du dossier \"key\"', '2025-10-17 15:10:04', '::1'),
(90, 2, 14, NULL, 90, NULL, 'Envoi du dossier \"envoieTest\" au rôle CHEF_SERVICE', '2025-10-17 17:01:46', '::1'),
(91, 2, 20, NULL, 92, NULL, 'Création du dossier \"Services\"', '2025-10-17 17:04:37', '::1'),
(92, 2, 14, NULL, 92, NULL, 'Envoi du dossier \"Services\" au rôle CHEF_SERVICE', '2025-10-17 17:05:08', '::1'),
(93, 2, 15, NULL, 92, NULL, 'Retrait de l\'envoi du dossier \"Services\" à Rôle: CHEF_SERVICE dans Service: 2', '2025-10-17 17:09:29', '::1'),
(94, 5, 11, NULL, NULL, NULL, 'Connexion au système', '2025-10-17 18:42:20', '::1'),
(95, 2, 20, NULL, 93, NULL, 'Création du dossier \"hack\"', '2025-10-17 18:49:57', '::1'),
(96, 2, 12, NULL, NULL, NULL, 'Déconnexion du système', '2025-10-17 19:33:12', '::1'),
(97, 3, 11, NULL, NULL, NULL, 'Connexion au système', '2025-10-17 19:33:17', '::1'),
(98, 3, 15, NULL, 77, NULL, 'Retrait de l\'envoi du dossier \"Mac\" à Service ID: 2', '2025-10-17 19:33:32', '::1'),
(99, 2, 11, NULL, NULL, NULL, 'Connexion au système', '2025-10-19 12:33:53', '::1'),
(100, 5, 11, NULL, NULL, NULL, 'Connexion au système', '2025-10-19 12:36:23', '::1'),
(101, 2, 20, NULL, 94, NULL, 'Création du dossier \"General\"', '2025-10-19 12:38:15', '::1'),
(102, 3, 12, NULL, NULL, NULL, 'Déconnexion du système', '2025-10-19 12:45:42', '::1'),
(103, 5, 11, NULL, NULL, NULL, 'Connexion au système', '2025-10-19 12:45:53', '::1'),
(104, 2, 20, NULL, 95, NULL, 'Création du dossier \"test sevice\"', '2025-10-19 13:17:07', '::1'),
(105, 5, 12, NULL, NULL, NULL, 'Déconnexion du système', '2025-10-19 13:19:24', '::1'),
(106, 5, 11, NULL, NULL, NULL, 'Connexion au système', '2025-10-19 13:19:33', '::1'),
(107, 5, 12, NULL, NULL, NULL, 'Déconnexion du système', '2025-10-19 13:23:17', '::1'),
(108, 4, 11, NULL, NULL, NULL, 'Connexion au système', '2025-10-19 13:23:23', '::1'),
(109, 4, 12, NULL, NULL, NULL, 'Déconnexion du système', '2025-10-19 13:33:55', '::1'),
(110, 5, 11, NULL, NULL, NULL, 'Connexion au système', '2025-10-19 13:34:04', '::1'),
(111, 5, 12, NULL, NULL, NULL, 'Déconnexion du système', '2025-10-19 14:15:03', '::1'),
(112, 4, 11, NULL, NULL, NULL, 'Connexion au système', '2025-10-19 14:15:09', '::1'),
(113, 4, 12, NULL, NULL, NULL, 'Déconnexion du système', '2025-10-19 14:26:28', '::1'),
(114, 5, 11, NULL, NULL, NULL, 'Connexion au système', '2025-10-19 14:26:41', '::1'),
(115, 2, 20, NULL, 96, NULL, 'Création du dossier \"last\"', '2025-10-19 15:37:12', '::1'),
(116, 5, 12, NULL, NULL, NULL, 'Déconnexion du système', '2025-10-20 10:16:17', '::1'),
(117, 2, 11, NULL, NULL, NULL, 'Connexion au système', '2025-10-20 10:16:26', '::1'),
(118, 5, 11, NULL, NULL, NULL, 'Connexion au système', '2025-10-20 10:24:02', '::1'),
(119, 2, 15, NULL, 90, NULL, 'Retrait de l\'envoi du dossier \"envoieTest\" à Rôle: CHEF_SERVICE dans Service: ', '2025-10-20 10:26:25', '::1'),
(120, 2, 12, NULL, NULL, NULL, 'Déconnexion du système', '2025-10-20 10:44:19', '::1'),
(121, 3, 11, NULL, NULL, NULL, 'Connexion au système', '2025-10-20 10:44:25', '::1'),
(122, 5, 11, NULL, NULL, NULL, 'Connexion au système', '2025-10-20 11:35:46', '::1'),
(123, 5, 16, NULL, 88, NULL, 'Clôture du dossier \"Self\"', '2025-10-20 11:37:23', '::1'),
(124, 3, 12, NULL, NULL, NULL, 'Déconnexion du système', '2025-10-20 19:09:32', '::1'),
(125, 2, 11, NULL, NULL, NULL, 'Connexion au système', '2025-10-20 19:09:39', '::1'),
(126, 2, 20, NULL, 97, NULL, 'Création du dossier \"admin\"', '2025-10-22 13:30:39', '::1'),
(127, 4, 11, NULL, NULL, NULL, 'Connexion au système', '2025-10-22 13:45:29', '::1'),
(128, 2, 20, NULL, 98, NULL, 'Création du dossier \"Servicess\"', '2025-10-22 13:48:38', '::1'),
(129, 4, 16, NULL, 98, NULL, 'Clôture du dossier \"Servicess\"', '2025-10-22 13:51:11', '::1'),
(130, 2, 11, NULL, NULL, NULL, 'Connexion au système', '2025-11-18 13:02:39', '::1'),
(131, 2, 12, NULL, NULL, NULL, 'Déconnexion du système', '2025-11-18 13:23:10', '::1'),
(132, 2, 11, NULL, NULL, NULL, 'Connexion au système', '2026-01-13 13:28:17', '::1'),
(133, 2, 11, NULL, NULL, NULL, 'Connexion au système', '2026-04-04 09:49:24', '::1'),
(134, 2, 11, NULL, NULL, NULL, 'Connexion au système', '2026-05-10 22:39:29', '::1'),
(135, 2, 11, NULL, NULL, NULL, 'Connexion au système', '2026-05-11 09:41:36', '::1');

-- --------------------------------------------------------

--
-- Structure de la table `notifications`
--

CREATE TABLE `notifications` (
  `id` int(11) NOT NULL,
  `service_id` int(11) NOT NULL,
  `uploader_id` int(11) NOT NULL,
  `recipient_id` int(11) NOT NULL,
  `dossier_id` int(11) NOT NULL,
  `date_notification` datetime DEFAULT current_timestamp(),
  `message` varchar(500) DEFAULT 'Nouveau document uploadé',
  `is_read` tinyint(1) DEFAULT 0,
  `date_lecture` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `notifications`
--

INSERT INTO `notifications` (`id`, `service_id`, `uploader_id`, `recipient_id`, `dossier_id`, `date_notification`, `message`, `is_read`, `date_lecture`) VALUES
(9, 1, 3, 2, 69, '2025-09-16 15:53:02', 'Nouveaux documents ajoutés dans le dossier \"forevers\"', 1, '2025-09-16 15:57:49'),
(10, 1, 3, 2, 70, '2025-09-16 16:05:44', 'Nouveaux documents ajoutés dans le dossier \"take\"', 1, '2025-09-16 16:06:31'),
(11, 1, 3, 2, 71, '2025-09-17 10:36:39', 'Nouveaux documents ajoutés dans le dossier \"all\"', 1, '2025-09-17 10:36:58'),
(12, 1, 2, 3, 72, '2025-09-26 09:14:18', 'Nouveaux documents ajoutés dans le dossier \"test1\"', 1, '2025-10-08 02:51:00'),
(13, 1, 2, 3, 73, '2025-10-09 16:47:34', 'Nouveaux documents ajoutés dans le dossier \"Envoie\"', 1, '2025-10-09 18:05:57'),
(14, 1, 3, 2, 74, '2025-10-09 19:34:28', 'Nouveaux documents ajoutés dans le dossier \"Magic\"', 1, '2025-10-09 20:20:39'),
(15, 1, 3, 2, 75, '2025-10-09 20:20:09', 'Nouveaux documents ajoutés dans le dossier \"sur\"', 1, '2025-10-09 20:20:39'),
(16, 2, 4, 5, 76, '2025-10-09 20:59:35', 'Nouveaux documents ajoutés dans le dossier \"atelier\"', 1, '2025-10-09 21:56:29'),
(17, 1, 3, 2, 77, '2025-10-10 18:07:56', 'Nouveaux documents ajoutés dans le dossier \"Mac\"', 1, '2025-10-13 17:27:40'),
(18, 2, 3, 4, 77, '2025-10-10 18:08:12', 'Vous avez reçu le dossier \"Mac\"', 1, '2025-10-10 18:09:33'),
(19, 2, 3, 5, 77, '2025-10-10 18:08:12', 'Vous avez reçu le dossier \"Mac\"', 1, '2025-10-12 11:27:45'),
(20, 2, 4, 5, 78, '2025-10-10 20:23:40', 'Nouveaux documents ajoutés dans le dossier \"Ring\"', 1, '2025-10-12 11:27:45'),
(21, 1, 3, 2, 79, '2025-10-10 20:28:05', 'Nouveaux documents ajoutés dans le dossier \"Days\"', 1, '2025-10-13 17:27:40'),
(22, 2, 5, 4, 80, '2025-10-12 11:28:06', 'Nouveaux documents ajoutés dans le dossier \"wow\"', 1, '2025-10-12 12:02:44'),
(23, 1, 5, 2, 80, '2025-10-12 11:34:58', 'Vous avez reçu le dossier \"wow\"', 1, '2025-10-13 17:27:40'),
(24, 1, 5, 3, 80, '2025-10-12 11:34:58', 'Vous avez reçu le dossier \"wow\"', 1, '2025-10-13 17:32:41'),
(25, 1, 4, 2, 78, '2025-10-12 12:21:16', 'Vous avez reçu le dossier \"Ring\"', 1, '2025-10-13 17:27:40'),
(26, 1, 4, 3, 78, '2025-10-12 12:21:16', 'Vous avez reçu le dossier \"Ring\"', 1, '2025-10-13 17:32:41'),
(27, 1, 4, 2, 78, '2025-10-12 12:27:06', 'Vous avez reçu le dossier \"Ring\"', 1, '2025-10-13 17:27:40'),
(28, 1, 4, 3, 78, '2025-10-12 12:27:06', 'Vous avez reçu le dossier \"Ring\"', 1, '2025-10-13 17:32:41'),
(29, 2, 5, 4, 81, '2025-10-12 12:41:10', 'Nouveaux documents ajoutés dans le dossier \"Number\"', 1, '2025-10-12 17:56:04'),
(30, 2, 5, 4, 82, '2025-10-12 12:58:56', 'Nouveaux documents ajoutés dans le dossier \"Plan\"', 1, '2025-10-12 17:56:04'),
(31, 1, 5, 2, 82, '2025-10-12 12:59:07', 'Vous avez reçu le dossier \"Plan\"', 1, '2025-10-13 17:27:40'),
(32, 1, 5, 3, 82, '2025-10-12 12:59:07', 'Vous avez reçu le dossier \"Plan\"', 1, '2025-10-13 17:32:41'),
(33, 1, 5, 2, 82, '2025-10-12 17:42:28', 'Vous avez reçu le dossier \"Plan\"', 1, '2025-10-13 17:27:40'),
(34, 1, 5, 3, 82, '2025-10-12 17:42:28', 'Vous avez reçu le dossier \"Plan\"', 1, '2025-10-13 17:32:41'),
(35, 1, 4, 2, 82, '2025-10-12 18:05:58', 'Vous avez reçu le dossier \"Plan\"', 1, '2025-10-13 17:27:40'),
(36, 1, 4, 3, 82, '2025-10-12 18:05:58', 'Vous avez reçu le dossier \"Plan\"', 1, '2025-10-13 17:32:41'),
(37, 2, 4, 5, 83, '2025-10-12 18:10:04', 'Nouveaux documents ajoutés dans le dossier \"Setic\"', 1, '2025-10-13 17:33:15'),
(38, 1, 4, 2, 83, '2025-10-12 18:10:20', 'Vous avez reçu le dossier \"Setic\"', 1, '2025-10-13 17:27:40'),
(39, 1, 4, 3, 83, '2025-10-12 18:10:20', 'Vous avez reçu le dossier \"Setic\"', 1, '2025-10-13 17:32:41'),
(40, 1, 4, 2, 83, '2025-10-12 18:46:00', 'Vous avez reçu le dossier \"Setic\"', 1, '2025-10-13 17:27:40'),
(41, 1, 4, 3, 83, '2025-10-12 18:46:00', 'Vous avez reçu le dossier \"Setic\"', 1, '2025-10-13 17:32:41'),
(42, 2, 2, 4, 79, '2025-10-13 17:32:17', 'Vous avez reçu le dossier \"Days\"', 1, '2025-10-13 17:34:39'),
(43, 2, 2, 5, 79, '2025-10-13 17:32:17', 'Vous avez reçu le dossier \"Days\"', 1, '2025-10-13 17:33:15'),
(44, 1, 2, 3, 5, '2025-10-13 18:02:37', 'Nouveaux documents ajoutés dans le dossier \"Test\"', 1, '2025-10-13 19:22:34'),
(45, 1, 2, 3, 84, '2025-10-13 18:09:36', 'Nouveaux documents ajoutés dans le dossier \"Kala\"', 1, '2025-10-13 19:01:38'),
(46, 1, 3, 2, 85, '2025-10-13 19:28:36', 'Nouveaux documents ajoutés dans le dossier \"Git\"', 1, '2025-10-14 10:12:47'),
(47, 1, 3, 2, 86, '2025-10-14 09:39:15', 'Nouveaux documents ajoutés dans le dossier \"creation\"', 1, '2025-10-14 10:12:47'),
(48, 2, 3, 4, 86, '2025-10-14 09:41:22', 'Vous avez reçu le dossier \"creation\"', 1, '2025-10-14 10:16:04'),
(49, 2, 3, 5, 86, '2025-10-14 09:41:22', 'Vous avez reçu le dossier \"creation\"', 1, '2025-10-14 09:41:51'),
(50, 2, 2, 4, 86, '2025-10-14 10:15:08', 'Vous avez reçu le dossier \"creation\"', 1, '2025-10-14 10:16:04'),
(51, 2, 2, 5, 86, '2025-10-14 10:15:08', 'Vous avez reçu le dossier \"creation\"', 1, '2025-10-17 15:00:37'),
(52, 1, 2, 3, 87, '2025-10-15 19:13:22', 'Nouveaux documents ajoutés dans le dossier \"image\"', 1, '2025-10-17 13:05:24'),
(53, 1, 2, 3, 87, '2025-10-16 18:34:32', 'Nouveaux documents ajoutés dans le dossier \"image\"', 1, '2025-10-17 13:05:24'),
(54, 1, 2, 3, 88, '2025-10-16 18:38:46', 'Nouveaux documents ajoutés dans le dossier \"Self\"', 1, '2025-10-17 13:05:24'),
(55, 1, 2, 3, 89, '2025-10-16 18:47:02', 'Nouveaux documents ajoutés dans le dossier \"Selfs\"', 1, '2025-10-17 13:05:24'),
(56, 1, 3, 2, 86, '2025-10-17 01:57:44', 'Nouveaux documents ajoutés dans le dossier \"creation\"', 1, '2025-10-17 01:58:29'),
(57, 1, 2, 3, 84, '2025-10-17 02:06:16', 'Nouveaux documents ajoutés dans le dossier \"Kala\"', 1, '2025-10-17 13:05:24'),
(58, 2, 3, 4, 88, '2025-10-17 13:05:40', 'Vous avez reçu le dossier \"Self\"', 1, '2025-10-17 13:07:29'),
(59, 2, 3, 5, 88, '2025-10-17 13:05:40', 'Vous avez reçu le dossier \"Self\"', 1, '2025-10-17 15:00:37'),
(60, 2, 2, 4, 88, '2025-10-17 13:22:26', 'Vous avez reçu le dossier \"Self\"', 1, '2025-10-19 13:23:25'),
(61, 2, 2, 5, 88, '2025-10-17 13:22:26', 'Vous avez reçu le dossier \"Self\"', 1, '2025-10-17 15:00:37'),
(62, 2, 2, 4, 89, '2025-10-17 13:22:46', 'Vous avez reçu le dossier \"Selfs\"', 1, '2025-10-19 13:23:25'),
(63, 2, 2, 5, 89, '2025-10-17 13:22:46', 'Vous avez reçu le dossier \"Selfs\"', 1, '2025-10-17 15:00:37'),
(64, 2, 2, 4, 88, '2025-10-17 13:24:21', 'Vous avez reçu le dossier \"Self\"', 1, '2025-10-19 13:23:25'),
(65, 2, 2, 5, 88, '2025-10-17 13:24:21', 'Vous avez reçu le dossier \"Self\"', 1, '2025-10-17 15:00:37'),
(66, 2, 2, 4, 88, '2025-10-17 13:52:17', 'Vous avez reçu le dossier \"Self\"', 1, '2025-10-19 13:23:25'),
(67, 2, 2, 5, 88, '2025-10-17 13:52:17', 'Vous avez reçu le dossier \"Self\"', 1, '2025-10-17 15:00:37'),
(68, 1, 2, 3, 90, '2025-10-17 13:52:50', 'Nouveaux documents ajoutés dans le dossier \"envoieTest\"', 1, '2025-10-17 19:33:20'),
(69, 2, 2, 4, 90, '2025-10-17 13:53:08', 'Vous avez reçu le dossier \"envoieTest\"', 1, '2025-10-19 13:23:25'),
(70, 2, 2, 5, 90, '2025-10-17 13:53:08', 'Vous avez reçu le dossier \"envoieTest\"', 1, '2025-10-17 15:00:37'),
(71, 2, 2, 4, 89, '2025-10-17 13:54:02', 'Vous avez reçu le dossier \"Selfs\"', 1, '2025-10-19 13:23:25'),
(72, 2, 2, 5, 89, '2025-10-17 13:54:02', 'Vous avez reçu le dossier \"Selfs\"', 1, '2025-10-17 15:00:37'),
(73, 2, 2, 4, 89, '2025-10-17 13:54:40', 'Vous avez reçu le dossier \"Selfs\"', 1, '2025-10-19 13:23:25'),
(74, 2, 2, 5, 89, '2025-10-17 13:54:40', 'Vous avez reçu le dossier \"Selfs\"', 1, '2025-10-17 15:00:37'),
(75, 2, 2, 4, 87, '2025-10-17 14:00:52', 'Vous avez reçu le dossier \"image\"', 1, '2025-10-19 13:23:25'),
(76, 2, 2, 5, 87, '2025-10-17 14:00:52', 'Vous avez reçu le dossier \"image\"', 1, '2025-10-17 15:00:37'),
(77, 2, 2, 4, 87, '2025-10-17 14:02:21', 'Vous avez reçu le dossier \"image\"', 1, '2025-10-19 13:23:25'),
(78, 2, 2, 5, 87, '2025-10-17 14:02:21', 'Vous avez reçu le dossier \"image\"', 1, '2025-10-17 15:00:37'),
(79, 2, 2, 4, 87, '2025-10-17 14:55:20', 'Vous avez reçu le dossier \"image\"', 1, '2025-10-19 13:23:25'),
(80, 2, 2, 5, 87, '2025-10-17 14:55:20', 'Vous avez reçu le dossier \"image\"', 1, '2025-10-17 15:00:37'),
(81, 2, 2, 4, 90, '2025-10-17 14:58:56', 'Vous avez reçu le dossier \"envoieTest\"', 1, '2025-10-19 13:23:25'),
(82, 2, 2, 5, 90, '2025-10-17 14:58:56', 'Vous avez reçu le dossier \"envoieTest\"', 1, '2025-10-17 15:00:37'),
(83, 2, 5, 4, 91, '2025-10-17 15:10:04', 'Nouveaux documents ajoutés dans le dossier \"key\"', 1, '2025-10-19 13:23:25'),
(84, 1, 2, 3, 92, '2025-10-17 17:04:37', 'Nouveaux documents ajoutés dans le dossier \"Services\"', 1, '2025-10-17 19:33:20'),
(85, 1, 2, 3, 93, '2025-10-17 18:49:57', 'Nouveaux documents ajoutés dans le dossier \"hack\"', 1, '2025-10-17 19:33:20'),
(86, 2, 3, 4, 93, '2025-10-17 19:40:03', 'Vous avez reçu le dossier \"hack\"', 1, '2025-10-19 13:23:25'),
(87, 2, 3, 5, 93, '2025-10-17 19:40:03', 'Vous avez reçu le dossier \"hack\"', 1, '2025-10-17 19:40:33'),
(88, 1, 2, 3, 94, '2025-10-19 12:38:16', 'Nouveaux documents ajoutés dans le dossier \"General\"', 1, '2025-10-20 10:44:30'),
(89, 1, 2, 3, 95, '2025-10-19 13:17:08', 'Nouveaux documents ajoutés dans le dossier \"test sevice\"', 1, '2025-10-20 10:44:30'),
(90, 1, 2, 3, 96, '2025-10-19 15:37:12', 'Nouveaux documents ajoutés dans le dossier \"last\"', 1, '2025-10-20 10:44:30'),
(91, 2, 2, 4, 96, '2025-10-19 15:37:24', 'Vous avez reçu le dossier \"last\"', 1, '2025-10-22 13:45:43'),
(92, 2, 2, 5, 96, '2025-10-19 15:37:24', 'Vous avez reçu le dossier \"last\"', 1, '2025-10-19 15:37:32'),
(93, 1, 2, 3, 97, '2025-10-22 13:30:39', 'Nouveaux documents ajoutés dans le dossier \"admin\"', 0, NULL),
(94, 1, 2, 6, 97, '2025-10-22 13:30:39', 'Nouveaux documents ajoutés dans le dossier \"admin\"', 0, NULL),
(95, 2, 2, 4, 97, '2025-10-22 13:44:45', 'Vous avez reçu le dossier \"admin\"', 1, '2025-10-22 13:45:43'),
(96, 2, 2, 5, 97, '2025-10-22 13:44:45', 'Vous avez reçu le dossier \"admin\"', 0, NULL),
(97, 1, 2, 3, 98, '2025-10-22 13:48:38', 'Nouveaux documents ajoutés dans le dossier \"Servicess\"', 0, NULL),
(98, 1, 2, 6, 98, '2025-10-22 13:48:38', 'Nouveaux documents ajoutés dans le dossier \"Servicess\"', 0, NULL),
(99, 2, 2, 4, 98, '2025-10-22 13:50:20', 'Vous avez reçu le dossier \"Servicess\"', 1, '2025-10-22 13:50:34'),
(100, 2, 2, 5, 98, '2025-10-22 13:50:20', 'Vous avez reçu le dossier \"Servicess\"', 0, NULL);

-- --------------------------------------------------------

--
-- Structure de la table `notificationsconsultees`
--

CREATE TABLE `notificationsconsultees` (
  `id` int(11) NOT NULL,
  `notification_id` int(11) NOT NULL,
  `employe_id` int(11) NOT NULL,
  `a_ouvert_document` tinyint(1) DEFAULT 0,
  `date_ouverture` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `services`
--

CREATE TABLE `services` (
  `id` int(11) NOT NULL,
  `nom` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `date_creation` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `services`
--

INSERT INTO `services` (`id`, `nom`, `description`, `date_creation`) VALUES
(1, 'Développement', 'Service dédié au développement logiciel et applications', '2025-08-21 16:54:34'),
(2, 'Réseaux', 'Service responsable de l\'infrastructure réseau et télécommunications', '2025-08-21 16:54:34');

-- --------------------------------------------------------

--
-- Structure de la table `typesaction`
--

CREATE TABLE `typesaction` (
  `id` int(11) NOT NULL,
  `code` varchar(50) NOT NULL,
  `description` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `typesaction`
--

INSERT INTO `typesaction` (`id`, `code`, `description`) VALUES
(1, 'UPLOAD_DOC', 'Upload d\'un document'),
(2, 'VIEW_DOC', 'Consultation d\'un document'),
(3, 'DOWNLOAD_DOC', 'Téléchargement d\'un document'),
(4, 'MODIFY_DOC', 'Modification d\'un document'),
(5, 'DELETE_DOC', 'Suppression d\'un document'),
(6, 'CREATE_FOLDER', 'Création d\'un dossier'),
(7, 'DELETE_FOLDER', 'Suppression d\'un dossier'),
(8, 'CREATE_USER', 'Création d\'un utilisateur'),
(9, 'MODIFY_USER', 'Modification d\'un utilisateur'),
(10, 'DELETE_USER', 'Désactivation d\'un utilisateur'),
(11, 'LOGIN', 'Connexion au système'),
(12, 'LOGOUT', 'Déconnexion du système'),
(13, 'NOTIFICATION_SENT', 'Envoi d\'une notification'),
(14, 'ENVOI_DOSSIER', 'Envoi d\'un dossier à un service ou rôle'),
(15, 'RETRAIT_ENVOI_DOSSIER', 'Retrait d\'un envoi de dossier'),
(16, 'CLOTURE_DOSSIER', 'Clôture d\'un dossier'),
(17, 'ARCHIVAGE_DOSSIER', 'Archivage d\'un dossier'),
(18, 'MODIFICATION_UTILISATEUR', 'Modification d\'un utilisateur'),
(19, 'SUPPRESSION_UTILISATEUR', 'Suppression/désactivation d\'un utilisateur'),
(20, 'CREATION_DOSSIER', 'Création d\'un nouveau dossier'),
(21, 'MODIFICATION_DOSSIER', 'Modification d\'un dossier'),
(22, 'UPLOAD_DOCUMENT', 'Upload d\'un document'),
(23, 'SUPPRESSION_DOCUMENT', 'Suppression d\'un document'),
(24, 'CONSULTATION_DOCUMENT', 'Consultation d\'un document'),
(25, 'TELECHARGEMENT_DOCUMENT', 'Téléchargement d\'un document');

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `consultationsdocuments`
--
ALTER TABLE `consultationsdocuments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `employe_id` (`employe_id`),
  ADD KEY `idx_document_employe` (`document_id`,`employe_id`),
  ADD KEY `idx_date_consultation` (`date_consultation`);

--
-- Index pour la table `documents`
--
ALTER TABLE `documents`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nom_stockage` (`nom_stockage`),
  ADD KEY `idx_dossier` (`dossier_id`),
  ADD KEY `idx_uploader` (`uploader_id`),
  ADD KEY `idx_date_upload` (`date_upload`);

--
-- Index pour la table `dossiers`
--
ALTER TABLE `dossiers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `createur_id` (`createur_id`),
  ADD KEY `idx_service` (`service_id`),
  ADD KEY `idx_chemin` (`chemin`);

--
-- Index pour la table `employes`
--
ALTER TABLE `employes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `idx_service_actif` (`service_id`,`est_actif`),
  ADD KEY `idx_email` (`email`);

--
-- Index pour la table `envoidossiers`
--
ALTER TABLE `envoidossiers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_envoi_dossier` (`dossier_id`,`service_id`,`role_service`),
  ADD KEY `envoyeur_id` (`envoyeur_id`),
  ADD KEY `idx_dossier_type` (`dossier_id`,`type_envoi`),
  ADD KEY `idx_service_role` (`service_id`,`role_service`);

--
-- Index pour la table `etatdossierutilisateur`
--
ALTER TABLE `etatdossierutilisateur`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_dossier_employe` (`dossier_id`,`employe_id`),
  ADD KEY `idx_dossier_etat` (`dossier_id`,`etat`),
  ADD KEY `idx_employe_etat` (`employe_id`,`etat`);

--
-- Index pour la table `historiqueactions`
--
ALTER TABLE `historiqueactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `dossier_id` (`dossier_id`),
  ADD KEY `employe_cible_id` (`employe_cible_id`),
  ADD KEY `idx_employe_date` (`employe_id`,`date_action`),
  ADD KEY `idx_type_action` (`type_action_id`),
  ADD KEY `idx_document_action` (`document_id`,`type_action_id`),
  ADD KEY `idx_date_action` (`date_action`);

--
-- Index pour la table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `uploader_id` (`uploader_id`),
  ADD KEY `idx_service_date` (`service_id`,`date_notification`),
  ADD KEY `idx_recipient` (`recipient_id`),
  ADD KEY `idx_read_status` (`is_read`),
  ADD KEY `idx_notifications_dossier_read` (`dossier_id`,`is_read`);

--
-- Index pour la table `notificationsconsultees`
--
ALTER TABLE `notificationsconsultees`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_notif_employe` (`notification_id`,`employe_id`),
  ADD KEY `idx_employe_ouvert` (`employe_id`,`a_ouvert_document`),
  ADD KEY `idx_notification` (`notification_id`);

--
-- Index pour la table `services`
--
ALTER TABLE `services`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_nom` (`nom`);

--
-- Index pour la table `typesaction`
--
ALTER TABLE `typesaction`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `consultationsdocuments`
--
ALTER TABLE `consultationsdocuments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `documents`
--
ALTER TABLE `documents`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=154;

--
-- AUTO_INCREMENT pour la table `dossiers`
--
ALTER TABLE `dossiers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=99;

--
-- AUTO_INCREMENT pour la table `employes`
--
ALTER TABLE `employes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT pour la table `envoidossiers`
--
ALTER TABLE `envoidossiers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=88;

--
-- AUTO_INCREMENT pour la table `etatdossierutilisateur`
--
ALTER TABLE `etatdossierutilisateur`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=113;

--
-- AUTO_INCREMENT pour la table `historiqueactions`
--
ALTER TABLE `historiqueactions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=136;

--
-- AUTO_INCREMENT pour la table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=101;

--
-- AUTO_INCREMENT pour la table `notificationsconsultees`
--
ALTER TABLE `notificationsconsultees`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `services`
--
ALTER TABLE `services`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT pour la table `typesaction`
--
ALTER TABLE `typesaction`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `consultationsdocuments`
--
ALTER TABLE `consultationsdocuments`
  ADD CONSTRAINT `consultationsdocuments_ibfk_1` FOREIGN KEY (`document_id`) REFERENCES `documents` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `consultationsdocuments_ibfk_2` FOREIGN KEY (`employe_id`) REFERENCES `employes` (`id`) ON DELETE NO ACTION;

--
-- Contraintes pour la table `documents`
--
ALTER TABLE `documents`
  ADD CONSTRAINT `documents_ibfk_1` FOREIGN KEY (`dossier_id`) REFERENCES `dossiers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `documents_ibfk_2` FOREIGN KEY (`uploader_id`) REFERENCES `employes` (`id`) ON DELETE NO ACTION;

--
-- Contraintes pour la table `dossiers`
--
ALTER TABLE `dossiers`
  ADD CONSTRAINT `dossiers_ibfk_1` FOREIGN KEY (`service_id`) REFERENCES `services` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `dossiers_ibfk_2` FOREIGN KEY (`createur_id`) REFERENCES `employes` (`id`) ON DELETE NO ACTION;

--
-- Contraintes pour la table `employes`
--
ALTER TABLE `employes`
  ADD CONSTRAINT `employes_ibfk_1` FOREIGN KEY (`service_id`) REFERENCES `services` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `envoidossiers`
--
ALTER TABLE `envoidossiers`
  ADD CONSTRAINT `envoidossiers_ibfk_1` FOREIGN KEY (`dossier_id`) REFERENCES `dossiers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `envoidossiers_ibfk_2` FOREIGN KEY (`service_id`) REFERENCES `services` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `envoidossiers_ibfk_3` FOREIGN KEY (`envoyeur_id`) REFERENCES `employes` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `etatdossierutilisateur`
--
ALTER TABLE `etatdossierutilisateur`
  ADD CONSTRAINT `etatdossierutilisateur_ibfk_1` FOREIGN KEY (`dossier_id`) REFERENCES `dossiers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `etatdossierutilisateur_ibfk_2` FOREIGN KEY (`employe_id`) REFERENCES `employes` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `historiqueactions`
--
ALTER TABLE `historiqueactions`
  ADD CONSTRAINT `historiqueactions_ibfk_1` FOREIGN KEY (`employe_id`) REFERENCES `employes` (`id`) ON DELETE NO ACTION,
  ADD CONSTRAINT `historiqueactions_ibfk_2` FOREIGN KEY (`type_action_id`) REFERENCES `typesaction` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `historiqueactions_ibfk_3` FOREIGN KEY (`document_id`) REFERENCES `documents` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `historiqueactions_ibfk_4` FOREIGN KEY (`dossier_id`) REFERENCES `dossiers` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `historiqueactions_ibfk_5` FOREIGN KEY (`employe_cible_id`) REFERENCES `employes` (`id`) ON DELETE NO ACTION;

--
-- Contraintes pour la table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `fk_notifications_recipient` FOREIGN KEY (`recipient_id`) REFERENCES `employes` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `notifications_ibfk_1` FOREIGN KEY (`dossier_id`) REFERENCES `dossiers` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `notificationsconsultees`
--
ALTER TABLE `notificationsconsultees`
  ADD CONSTRAINT `notificationsconsultees_ibfk_1` FOREIGN KEY (`notification_id`) REFERENCES `notifications` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `notificationsconsultees_ibfk_2` FOREIGN KEY (`employe_id`) REFERENCES `employes` (`id`) ON DELETE NO ACTION;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
