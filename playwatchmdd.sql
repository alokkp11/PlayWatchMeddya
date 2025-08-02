-- phpMyAdmin SQL Dump
-- version 5.1.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 08, 2022 at 12:11 PM
-- Server version: 10.4.20-MariaDB
-- PHP Version: 8.0.8

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `playwatchmdd`
--

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_resets_table', 2),
(3, '2016_06_01_000001_create_oauth_auth_codes_table', 3),
(4, '2016_06_01_000002_create_oauth_access_tokens_table', 4),
(5, '2016_06_01_000003_create_oauth_refresh_tokens_table', 5),
(6, '2016_06_01_000004_create_oauth_clients_table', 6),
(7, '2016_06_01_000005_create_oauth_personal_access_clients_table', 7),
(8, '2019_08_19_000000_create_failed_jobs_table', 8),
(25, '2013_06_21_110017_create_roles_table', 9),
(28, '2021_06_24_145622_create_permission_tables', 10);

-- --------------------------------------------------------

--
-- Table structure for table `model_has_permissions`
--

CREATE TABLE `model_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `model_has_permissions`
--

INSERT INTO `model_has_permissions` (`permission_id`, `model_type`, `model_id`) VALUES
(1, 'App/Model/User', 1);

-- --------------------------------------------------------

--
-- Table structure for table `model_has_roles`
--

CREATE TABLE `model_has_roles` (
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `model_has_roles`
--

INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES
(1, 'App/Model/User', 1);

-- --------------------------------------------------------

--
-- Table structure for table `oauth_access_tokens`
--

CREATE TABLE `oauth_access_tokens` (
  `id` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `client_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `scopes` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `revoked` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `expires_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `oauth_access_tokens`
--

INSERT INTO `oauth_access_tokens` (`id`, `user_id`, `client_id`, `name`, `scopes`, `revoked`, `created_at`, `updated_at`, `expires_at`) VALUES
('0b937abb7ed0d6d15393d2863c55045cc9cfdcca4a6544bd134b3a61301abe5f2ea55af00e29c092', 5, 1, 'MyApp', '[]', 0, '2021-06-17 10:59:24', '2021-06-17 10:59:24', '2022-06-17 16:29:24'),
('0bee17a08a9bbbca02f9a32b4064c50323281eba2debcf486d72e9b344be1ec65b9c00ff4e546eac', 2, 1, 'MyApp', '[]', 0, '2021-06-17 07:48:43', '2021-06-17 07:48:43', '2022-06-17 13:18:43'),
('0e1eb7b99a202295cad63751a75578b21ff88c1ee273762390403b5bef4449d809407bb91932efb0', 3, 1, 'MyApp', '[]', 0, '2021-06-17 08:52:38', '2021-06-17 08:52:38', '2022-06-17 14:22:38'),
('0f8421145348c011d2e36109c1375880152436f53fe470455b1ffe455eb411ae8c9681853dd43385', 9, 1, 'MyApp', '[]', 0, '2021-06-24 05:50:53', '2021-06-24 05:50:53', '2022-06-24 11:20:53'),
('11b99827004451251a5f16764547ac813d0f49c7776bf0fbe8b0f17cc80af894263271f0c4d47533', 29, 1, 'MyApp', '[]', 0, '2021-06-26 07:53:35', '2021-06-26 07:53:35', '2022-06-26 13:23:35'),
('1637304a0554ddce8600c43310e4c3816078719623161792c28120682f828e07a3b39485af4de88f', 6, 1, 'MyApp', '[]', 0, '2021-06-18 09:03:33', '2021-06-18 09:03:33', '2022-06-18 14:33:33'),
('1d54440aa695a4d4f88f15a14fe8ebd2d8e402cc063a47604db6a11d6e1bccba02569d8d8245f29f', 16, 1, 'MyApp', '[]', 0, '2021-06-26 06:36:27', '2021-06-26 06:36:27', '2022-06-26 12:06:27'),
('1efd5d695ba510e62f67282095ef0bae5d6a3c11df6560b09c9166b8e6800082b700c5a5518e000a', 8, 1, 'MyApp', '[]', 0, '2021-06-21 05:00:03', '2021-06-21 05:00:03', '2022-06-21 10:30:03'),
('2181e90edb1b7108c4bec9980a81dca8f36028e3880a3c13d1c4dfa96031f802ec56484c299bf5ff', 25, 1, 'MyApp', '[]', 0, '2021-06-26 07:28:20', '2021-06-26 07:28:20', '2022-06-26 12:58:20'),
('28c9329c2a6bc0447f68fddf7b8df8673338443e8d28b6a84009825d297509f6e4b6085eecd881d2', 2, 1, 'MyApp', '[]', 0, '2021-06-17 07:49:00', '2021-06-17 07:49:00', '2022-06-17 13:19:00'),
('28ce7dbc4e403e5d1a9a10c762bcb012a26fa358b179882f84e577480e1e93553280f3c2db2a3e7a', 24, 1, 'MyApp', '[]', 0, '2021-06-26 07:24:28', '2021-06-26 07:24:28', '2022-06-26 12:54:28'),
('3104a5ad894e09d90099476ff28920a035e239e89e359f142f9680b970d3cfd8ae4a0fa0160053f5', 17, 1, 'MyApp', '[]', 0, '2021-06-26 06:40:55', '2021-06-26 06:40:55', '2022-06-26 12:10:55'),
('36d7ac12be0bac5b0ebcffda0dddd6d11423e41bc6d44c96d6c4ab6ccecf5f14346ad6b481543271', 10, 1, 'MyApp', '[]', 0, '2021-06-26 04:59:37', '2021-06-26 04:59:37', '2022-06-26 10:29:37'),
('38448c96a238f60ad85068ea155df46cf19905d58d360692d959226fe5000bc61e74dbb7f0e292ad', 3, 1, 'MyApp', '[]', 0, '2021-06-17 11:00:23', '2021-06-17 11:00:23', '2022-06-17 16:30:23'),
('38726b566396459cbf23c1e82748de3b7a5b9017ca4d99ce2257768073b851cb585315fd26621db4', 36, 1, 'MyApp', '[]', 0, '2021-10-07 03:41:43', '2021-10-07 03:41:43', '2022-10-07 09:11:43'),
('4b81ec000a47d3b4c2b18518683c0418ddb65134e679394698573ed37eb01b5ea0ca3bc4bda4a9cb', 22, 1, 'MyApp', '[]', 0, '2021-06-26 07:16:54', '2021-06-26 07:16:54', '2022-06-26 12:46:54'),
('54c23a1fa10ed72bbd95a818afe1662a12fecf3f6c84e44de77b3174e4ac5dd12eb2fe6e6390aba4', 21, 1, 'MyApp', '[]', 0, '2021-06-26 07:10:41', '2021-06-26 07:10:41', '2022-06-26 12:40:41'),
('66fb0041d39b2a08e538b3bc4dcfd2153a04406da3ac9384dbbfa90cbc71c2607d49e6b7d04978d0', 19, 1, 'MyApp', '[]', 0, '2021-06-26 06:56:11', '2021-06-26 06:56:11', '2022-06-26 12:26:11'),
('7a77364a4f29e65db20db8c44451720b96000c9b27056ab4e39587b574e2b70ac483ebc50d978c36', 32, 1, 'MyApp', '[]', 0, '2021-06-26 08:03:13', '2021-06-26 08:03:13', '2022-06-26 13:33:13'),
('7b4257ffaba0a9c59d38468dedca4e03b0167ea88ea32a420696e4b906bd89a8698e712dcacb9199', 7, 1, 'MyApp', '[]', 1, '2021-06-21 08:35:49', '2021-06-21 08:35:49', '2022-06-21 14:05:49'),
('7e8304d1a3108cd40105cca92b1597547ba683f6f8d36068baf7ca2f1965b4a4a754963be9eaed90', 7, 1, 'MyApp', '[]', 0, '2021-06-21 05:18:50', '2021-06-21 05:18:50', '2022-06-21 10:48:50'),
('827a6d1f382911cff134918a30f3a53bd37130db14ea9ded7c972f2d45ee32dc5651b576ccb1afcf', 9, 1, 'MyApp', '[]', 0, '2021-06-24 05:58:02', '2021-06-24 05:58:02', '2022-06-24 11:28:02'),
('89bdae4760b58690e48baa3802d9d4c47ee3511d43392ec85392182cc2cc620382392b8960d141ec', 37, 1, 'MyApp', '[]', 0, '2021-10-07 03:43:08', '2021-10-07 03:43:08', '2022-10-07 09:13:08'),
('8adc91b60ed70aeec2b5a6f2cc8d6f8b5ce8337c9dfd403bd9a78f5f1bb676c11341db6411e1a8eb', 1, 1, 'MyApp', '[]', 0, '2021-06-29 07:03:25', '2021-06-29 07:03:25', '2022-06-29 12:33:25'),
('8c80327fc1145e75502b9dd066bd0db568e4ee6258fc89a6e7fff76c698663ddd4f58720ead94aca', 26, 1, 'MyApp', '[]', 0, '2021-06-26 07:40:54', '2021-06-26 07:40:54', '2022-06-26 13:10:54'),
('90d8734e9a3ecae819f81f783982f9dd8d58395de62ade7e88ecf54bb70da896bbd400f5168c1d68', 35, 1, 'MyApp', '[]', 0, '2021-06-26 08:11:36', '2021-06-26 08:11:36', '2022-06-26 13:41:36'),
('925e2ef97770f6aae50fe34463817c7bc7898980523e501ecdd7f0bfc4e45100e7bc02b15b812b17', 31, 1, 'MyApp', '[]', 0, '2021-06-26 07:58:35', '2021-06-26 07:58:35', '2022-06-26 13:28:35'),
('a50300a45924cf14f86c822674709a5a8ed4d06bf24218f7c07ba31febba1b0327ec6cb95a8cdb36', 7, 1, 'MyApp', '[]', 0, '2021-06-21 09:54:28', '2021-06-21 09:54:28', '2022-06-21 15:24:28'),
('a6b0a9194f5a0b9d9e0938318002f08b676de01258661c5d3c46497e56d3ed047e638a9dc9dd7210', 28, 1, 'MyApp', '[]', 0, '2021-06-26 07:52:46', '2021-06-26 07:52:46', '2022-06-26 13:22:46'),
('a6b4c1bcb9c647911419ca03e9d0728f07086bf97b4da653d2623fde647ef80af759dca9cf0931d2', 18, 1, 'MyApp', '[]', 0, '2021-06-26 06:45:27', '2021-06-26 06:45:27', '2022-06-26 12:15:27'),
('aaa773ffb7c2d0417a521e04d738a7ed24881f681b152e55184ebe7147455161677ffbe217602fb1', 11, 1, 'MyApp', '[]', 0, '2021-06-26 05:04:50', '2021-06-26 05:04:50', '2022-06-26 10:34:50'),
('ad14309e3ec247615d8025cb024d6ea311977f62aeba5dda8a46e7a339e9b22f36cc040b8e76ca7b', 14, 1, 'MyApp', '[]', 0, '2021-06-26 06:10:52', '2021-06-26 06:10:52', '2022-06-26 11:40:52'),
('ad9c71689f4c10dce4f8010664cf727a52e661fce9a96edd1f794a6df7d82d73aac3610c7e16d686', 1, 1, 'MyApp', '[]', 0, '2021-06-25 14:33:49', '2021-06-25 14:33:49', '2022-06-25 20:03:49'),
('ae414bec728e902b421f2b06bf6ee3231378bd249c3f01649492e9560fcc650bb83190963204717b', 7, 1, 'MyApp', '[]', 0, '2021-06-21 05:00:34', '2021-06-21 05:00:34', '2022-06-21 10:30:34'),
('b23da5c369a954f297d000c4aad8c0a5fe8228cc3189f80a35d1228348cba2890dc74026f65aa00f', 1, 1, 'MyApp', '[]', 1, '2021-06-25 14:08:32', '2021-06-25 14:08:32', '2022-06-25 19:38:32'),
('b5a67de0d8570cbbc483fd267cd88ddb10656f28e3283c52d99894b0daeb461c73f630369cc16c58', 37, 1, 'MyApp', '[]', 0, '2021-10-07 03:44:38', '2021-10-07 03:44:38', '2022-10-07 09:14:38'),
('b7d3a2c7ecffd91b3eea38ef9a116df32cf6c690ea205b2e420c5bcdd47c3c309792031a446babf3', 23, 1, 'MyApp', '[]', 0, '2021-06-26 07:20:31', '2021-06-26 07:20:31', '2022-06-26 12:50:31'),
('b8431ce53b887565bbd2d987d40361bf79b77e069a5c23ad1c253b8ac29c962cd7e435f0b6533c3a', 20, 1, 'MyApp', '[]', 0, '2021-06-26 07:04:46', '2021-06-26 07:04:46', '2022-06-26 12:34:46'),
('bd784d2aa8f494b8441dc084593b10205c48b0696c86139e13185a3cd328cdad829f8f008675fa0b', 38, 1, 'MyApp', '[]', 0, '2021-10-07 03:55:45', '2021-10-07 03:55:45', '2022-10-07 09:25:45'),
('c42b67b4af553e7b64c097fc4a7eec094fd98869fc8b0b4968ec67e8d39373d3bce828d6e2a909f1', 30, 1, 'MyApp', '[]', 0, '2021-06-26 07:57:26', '2021-06-26 07:57:26', '2022-06-26 13:27:26'),
('cc0348fd89b2fd1acc035be95507f1247f9665a5188b76ec9e2b7bcc6461efb851a95ab9ed05f64e', 1, 1, 'MyApp', '[]', 0, '2021-06-17 07:32:36', '2021-06-17 07:32:36', '2022-06-17 13:02:36'),
('cc37f7f24a089cc43e46d39d659a29b9dcc54b1043b5c26c25cd45a784b14bf5b38251ce6404066a', 9, 1, 'MyApp', '[]', 0, '2021-06-21 10:26:38', '2021-06-21 10:26:38', '2022-06-21 15:56:38'),
('cdc344d8d286e2a074e815adca24f6888beaa8f1ad2d84f10d14d2220fb4ec3cb98a4c517a35701d', 27, 1, 'MyApp', '[]', 0, '2021-06-26 07:52:14', '2021-06-26 07:52:14', '2022-06-26 13:22:14'),
('cebc69ed4dfcb76ce71a6b5395cc3d55521fec3bdb13be3d84c7b57214166c5e402dd4cb22380531', 33, 1, 'MyApp', '[]', 0, '2021-06-26 08:07:04', '2021-06-26 08:07:04', '2022-06-26 13:37:04'),
('d0e7d8a4560a47b6252c7b20b2766f42d3eff4c1c2e5b830c2fb4b57c58fca60babcbe021df5348c', 3, 1, 'MyApp', '[]', 0, '2021-06-18 07:16:20', '2021-06-18 07:16:20', '2022-06-18 12:46:20'),
('d2d4a7492228ea814c02f7c046fc08784c20b79adccb6b1572cd55e6d171af335e89007a16116306', 15, 1, 'MyApp', '[]', 0, '2021-06-26 06:32:38', '2021-06-26 06:32:38', '2022-06-26 12:02:38'),
('d4ba3751f5bffda6d3d49f7bcd628c68fb86c771d66bd5891cef191ba7f4b54179a894a4ffac3341', 7, 1, 'MyApp', '[]', 0, '2021-06-18 11:32:10', '2021-06-18 11:32:10', '2022-06-18 17:02:10'),
('d643f73596698dd3fdeca37668ee44813ade0c342a83bfaf80a9674d246097ddf9aea25017ddc1c8', 6, 1, 'MyApp', '[]', 0, '2021-06-18 09:03:48', '2021-06-18 09:03:48', '2022-06-18 14:33:48'),
('e347a4829dc9e972770bb22bc345bc10f74ce60a9c27b857612b372ddede4b16cda6dd83e8ef6fda', 7, 1, 'MyApp', '[]', 0, '2021-06-18 11:32:42', '2021-06-18 11:32:42', '2022-06-18 17:02:42'),
('e7d7b6440658a6c6ff37c2ea31dcdc7c34e31831726395111d7afeb2a1117e8fdf6ac5feeeb41a3d', 34, 1, 'MyApp', '[]', 0, '2021-06-26 08:08:12', '2021-06-26 08:08:12', '2022-06-26 13:38:12'),
('eae3826d8d176ab6c74ea4392545336b5c7b4867a420ea26af8fd12bcc73e952621bae6cf38e5403', 9, 1, 'MyApp', '[]', 1, '2021-06-24 06:24:12', '2021-06-24 06:24:12', '2022-06-24 11:54:12'),
('f19dd55f6a02e3ab065b9657a1172ce4e29f7f4a869ec6dcb9b5be07f9031b8a6ce95d81ed58c03f', 9, 1, 'MyApp', '[]', 0, '2021-06-21 10:26:02', '2021-06-21 10:26:02', '2022-06-21 15:56:02'),
('f6d5964ce79c58f8b4fbaab14fd90f04766ddae14a137804cccf6f2ce67c5e1555d0cffbf558ff8a', 3, 1, 'MyApp', '[]', 0, '2021-06-18 07:16:17', '2021-06-18 07:16:17', '2022-06-18 12:46:17'),
('fabefea2e3c8f6d7568ad32e5bbfbcd7a738290c665459c46f4212c48407f4839805460f92530ab4', 2, 1, 'MyApp', '[]', 0, '2021-06-17 10:59:56', '2021-06-17 10:59:56', '2022-06-17 16:29:56'),
('ffc967066dad6b7901935c1fffbfccd8d9c8d2da35ffc84ea2e0aa5af6dbc801b8876cd7a1e0b1d8', 1, 1, 'MyApp', '[]', 0, '2021-06-17 07:30:01', '2021-06-17 07:30:01', '2022-06-17 13:00:01');

-- --------------------------------------------------------

--
-- Table structure for table `oauth_auth_codes`
--

CREATE TABLE `oauth_auth_codes` (
  `id` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `client_id` bigint(20) UNSIGNED NOT NULL,
  `scopes` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `revoked` tinyint(1) NOT NULL,
  `expires_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `oauth_clients`
--

CREATE TABLE `oauth_clients` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `secret` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `provider` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `redirect` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `personal_access_client` tinyint(1) NOT NULL,
  `password_client` tinyint(1) NOT NULL,
  `revoked` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `oauth_clients`
--

INSERT INTO `oauth_clients` (`id`, `user_id`, `name`, `secret`, `provider`, `redirect`, `personal_access_client`, `password_client`, `revoked`, `created_at`, `updated_at`) VALUES
(1, NULL, 'Laravel Personal Access Client', 'GHrSpb8UydCEZ7cDcXZMi22XyoGwXPArYuBrQ5g3', NULL, 'http://localhost', 1, 0, 0, '2021-06-17 07:04:11', '2021-06-17 07:04:11'),
(2, NULL, 'Laravel Password Grant Client', 'isGSWpNajAJpodcJCkTCLuzkoe8YyWHtWqJnWO65', 'users', 'http://localhost', 0, 1, 0, '2021-06-17 07:04:11', '2021-06-17 07:04:11');

-- --------------------------------------------------------

--
-- Table structure for table `oauth_personal_access_clients`
--

CREATE TABLE `oauth_personal_access_clients` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `client_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `oauth_personal_access_clients`
--

INSERT INTO `oauth_personal_access_clients` (`id`, `client_id`, `created_at`, `updated_at`) VALUES
(1, 1, '2021-06-17 07:04:11', '2021-06-17 07:04:11');

-- --------------------------------------------------------

--
-- Table structure for table `oauth_refresh_tokens`
--

CREATE TABLE `oauth_refresh_tokens` (
  `id` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `access_token_id` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `revoked` tinyint(1) NOT NULL,
  `expires_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `password_resets`
--

INSERT INTO `password_resets` (`email`, `token`, `created_at`) VALUES
('narendras4@yopmail.com', 'vWgfSfn0ytFmTkeoqoCD8ZmOx1sLGxcVuyfMjOPfznLLWF8LTFmUSDMi0QzrAk6a', '2021-06-25 06:30:33'),
('narendras4@yopmail.com', 'qaIQ3j93jdiqkkje1sCKDTVmJhWB7nK7F1Ij29Oju5d3eNCwAgbyRS5n4K5vC3V2', '2021-06-25 06:36:48'),
('narendras4@yopmail.com', 'ohN0KHUEbLxK0KYIcY0KYYgnuyEgx6OOW3JeWvaXqZS6TXOX7xQoE6NWQlr6hLU1', '2021-06-25 06:37:25'),
('narendras4@yopmail.com', 'Ha3ETfqXkgRPCODGAop4rEEvVXCbFel3zpBQMKefzbAC8o6x8BajF0SZoTE5d5zU', '2021-06-25 06:43:55'),
('narendras4@yopmail.com', 'IzZSenDwiPK9rbjVMsACiP0WqZmvCgG6YhHTIhOdTdPCB4RLVBeIMkyoC9Exa68l', '2021-06-25 06:45:21'),
('narendra.ni.singh@gmail.com', 'VO0Kb26IzuduGTsy3YEMuktddWOW49eGZXceuSlCaujvIMWgaxe3YXbRiceNXzJY', '2021-06-25 06:49:29'),
('narendra.ni.singh@gmail.com', 'Uq0p8HXcP8uYYohYZwepSpbOLUynsLV4S27OomMzkqezNfsjBygXlP1rITRwEkL8', '2021-06-25 06:56:59'),
('narendra.ni.singh@gmail.com', 'd3T4MqsbGBNJQ9OtnJiH4Wb9Jk2EMRQ6Pb6tqC2xaOavOxXARHkWoYDK5gpRdjVf', '2021-06-25 07:21:55'),
('narendra.ni.singh@gmail.com', 'nM2KwjHNUFUuA4BahffIPBtHZOmR5tbZxAD0kJrwJxpCANXETHBxQ1riPZ4OA6bK', '2021-06-25 09:20:10'),
('narendra.ni.singh@gmail.com', 'sGh8UvNbOZBHZj227AO2OdXRp7cQ7VEa4w8HReoGAtxg9jzvem7FQMBp8uE4bBUt', '2021-06-25 09:24:35'),
('narendra.ni.singh@gmail.com', '3Oiq1BeGBhyYZruuGhoIhEQ0AT8Z2vqQIsWVMssaHhk3GxA9kHgYCGfMJyjU8G43', '2021-06-25 09:25:05'),
('narendra.ni.singh@gmail.com', 'mE5toQNCKGxeriqPq3aZ4h0FnVKYE8wjBe8928BpU8wY6dOZmkc6f8TTrspHEnMh', '2021-06-25 09:26:08'),
('narendras4@yopmail.com', 'vWgfSfn0ytFmTkeoqoCD8ZmOx1sLGxcVuyfMjOPfznLLWF8LTFmUSDMi0QzrAk6a', '2021-06-25 06:30:33'),
('narendras4@yopmail.com', 'qaIQ3j93jdiqkkje1sCKDTVmJhWB7nK7F1Ij29Oju5d3eNCwAgbyRS5n4K5vC3V2', '2021-06-25 06:36:48'),
('narendras4@yopmail.com', 'ohN0KHUEbLxK0KYIcY0KYYgnuyEgx6OOW3JeWvaXqZS6TXOX7xQoE6NWQlr6hLU1', '2021-06-25 06:37:25'),
('narendras4@yopmail.com', 'Ha3ETfqXkgRPCODGAop4rEEvVXCbFel3zpBQMKefzbAC8o6x8BajF0SZoTE5d5zU', '2021-06-25 06:43:55'),
('narendras4@yopmail.com', 'IzZSenDwiPK9rbjVMsACiP0WqZmvCgG6YhHTIhOdTdPCB4RLVBeIMkyoC9Exa68l', '2021-06-25 06:45:21'),
('narendra.ni.singh@gmail.com', 'VO0Kb26IzuduGTsy3YEMuktddWOW49eGZXceuSlCaujvIMWgaxe3YXbRiceNXzJY', '2021-06-25 06:49:29'),
('narendra.ni.singh@gmail.com', 'Uq0p8HXcP8uYYohYZwepSpbOLUynsLV4S27OomMzkqezNfsjBygXlP1rITRwEkL8', '2021-06-25 06:56:59'),
('narendra.ni.singh@gmail.com', 'd3T4MqsbGBNJQ9OtnJiH4Wb9Jk2EMRQ6Pb6tqC2xaOavOxXARHkWoYDK5gpRdjVf', '2021-06-25 07:21:55'),
('narendra.ni.singh@gmail.com', 'nM2KwjHNUFUuA4BahffIPBtHZOmR5tbZxAD0kJrwJxpCANXETHBxQ1riPZ4OA6bK', '2021-06-25 09:20:10'),
('narendra.ni.singh@gmail.com', 'sGh8UvNbOZBHZj227AO2OdXRp7cQ7VEa4w8HReoGAtxg9jzvem7FQMBp8uE4bBUt', '2021-06-25 09:24:35'),
('narendra.ni.singh@gmail.com', '3Oiq1BeGBhyYZruuGhoIhEQ0AT8Z2vqQIsWVMssaHhk3GxA9kHgYCGfMJyjU8G43', '2021-06-25 09:25:05'),
('narendra.ni.singh@gmail.com', 'mE5toQNCKGxeriqPq3aZ4h0FnVKYE8wjBe8928BpU8wY6dOZmkc6f8TTrspHEnMh', '2021-06-25 09:26:08'),
('narendras4@yopmail.com', 'vWgfSfn0ytFmTkeoqoCD8ZmOx1sLGxcVuyfMjOPfznLLWF8LTFmUSDMi0QzrAk6a', '2021-06-25 06:30:33'),
('narendras4@yopmail.com', 'qaIQ3j93jdiqkkje1sCKDTVmJhWB7nK7F1Ij29Oju5d3eNCwAgbyRS5n4K5vC3V2', '2021-06-25 06:36:48'),
('narendras4@yopmail.com', 'ohN0KHUEbLxK0KYIcY0KYYgnuyEgx6OOW3JeWvaXqZS6TXOX7xQoE6NWQlr6hLU1', '2021-06-25 06:37:25'),
('narendras4@yopmail.com', 'Ha3ETfqXkgRPCODGAop4rEEvVXCbFel3zpBQMKefzbAC8o6x8BajF0SZoTE5d5zU', '2021-06-25 06:43:55'),
('narendras4@yopmail.com', 'IzZSenDwiPK9rbjVMsACiP0WqZmvCgG6YhHTIhOdTdPCB4RLVBeIMkyoC9Exa68l', '2021-06-25 06:45:21'),
('narendra.ni.singh@gmail.com', 'VO0Kb26IzuduGTsy3YEMuktddWOW49eGZXceuSlCaujvIMWgaxe3YXbRiceNXzJY', '2021-06-25 06:49:29'),
('narendra.ni.singh@gmail.com', 'Uq0p8HXcP8uYYohYZwepSpbOLUynsLV4S27OomMzkqezNfsjBygXlP1rITRwEkL8', '2021-06-25 06:56:59'),
('narendra.ni.singh@gmail.com', 'd3T4MqsbGBNJQ9OtnJiH4Wb9Jk2EMRQ6Pb6tqC2xaOavOxXARHkWoYDK5gpRdjVf', '2021-06-25 07:21:55'),
('narendra.ni.singh@gmail.com', 'nM2KwjHNUFUuA4BahffIPBtHZOmR5tbZxAD0kJrwJxpCANXETHBxQ1riPZ4OA6bK', '2021-06-25 09:20:10'),
('narendra.ni.singh@gmail.com', 'sGh8UvNbOZBHZj227AO2OdXRp7cQ7VEa4w8HReoGAtxg9jzvem7FQMBp8uE4bBUt', '2021-06-25 09:24:35'),
('narendra.ni.singh@gmail.com', '3Oiq1BeGBhyYZruuGhoIhEQ0AT8Z2vqQIsWVMssaHhk3GxA9kHgYCGfMJyjU8G43', '2021-06-25 09:25:05'),
('narendra.ni.singh@gmail.com', 'mE5toQNCKGxeriqPq3aZ4h0FnVKYE8wjBe8928BpU8wY6dOZmkc6f8TTrspHEnMh', '2021-06-25 09:26:08');

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'role-list', 'web', '2021-06-24 15:01:50', '2021-06-24 15:01:50'),
(2, 'role-create', 'web', '2021-06-24 15:01:50', '2021-06-24 15:01:50'),
(3, 'role-edit', 'web', '2021-06-24 15:01:50', '2021-06-24 15:01:50'),
(4, 'role-delete', 'web', '2021-06-24 15:01:50', '2021-06-24 15:01:50'),
(5, 'product-list', 'web', '2021-06-24 15:01:50', '2021-06-24 15:01:50'),
(6, 'product-create', 'web', '2021-06-24 15:01:50', '2021-06-24 15:01:50'),
(7, 'product-edit', 'web', '2021-06-24 15:01:50', '2021-06-24 15:01:50'),
(8, 'product-delete', 'web', '2021-06-24 15:01:51', '2021-06-24 15:01:51');

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'Admin', 'Admin', '2021-06-25 16:17:09', '2021-06-25 16:17:09');

-- --------------------------------------------------------

--
-- Table structure for table `role_has_permissions`
--

CREATE TABLE `role_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `role_has_permissions`
--

INSERT INTO `role_has_permissions` (`permission_id`, `role_id`) VALUES
(1, 1),
(2, 1);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `firstname` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `lasttname` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `contact` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `role_id`, `name`, `firstname`, `lasttname`, `contact`, `email`, `email_verified_at`, `password`, `remember_token`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 1, 'Amit', 'Amit', 'Amit', NULL, 'amitt5@chetu.com', NULL, '$2y$10$RYt7LfE4u/GVmbWJp3Hv8OAd24IzAB41Mbda2RtEKT4yIdMol6ole', NULL, NULL, '2021-06-17 02:00:01', '2021-06-17 02:00:01'),
(2, 2, 'Alok', 'Alok', NULL, NULL, 'alokp4@chetu.com', NULL, '$2y$10$gnlrkwdcyFg54eC59TqWUumHy6jOx0InovbUaWkuyyQoHDs0uTMpm', NULL, NULL, '2021-06-17 02:18:43', '2021-06-17 02:18:43'),
(3, 2, 'Alok pathak', 'Alok', 'pathak', NULL, 'alokp354@chetu.com', NULL, '$2y$10$4scMxrLkXL0xcnURVq/jJuSnkLu.YeHZIddzBgO1DWGORSBDSLuuO', NULL, NULL, '2021-06-17 05:29:24', '2021-06-17 05:29:24'),
(5, 2, 'Alok pathak', 'Alok', 'pathak', NULL, 'alokp34@chetu.com', NULL, '$2y$10$4scMxrLkXL0xcnURVq/jJuSnkLu.YeHZIddzBgO1DWGORSBDSLuuO', NULL, NULL, '2021-06-17 05:29:24', '2021-06-17 05:29:24'),
(6, 2, 'bhavnath', 'bhavnath', 'Yadav', NULL, 'bhavnath@chetu.com', NULL, '$2y$10$XM7I7zUjJrdxbTCOHrD2FeVQAC4ZWeQBEVtQJAkcNlmU8d.DW6lhy', NULL, NULL, '2021-06-18 03:33:33', '2021-06-18 03:33:33'),
(7, 3, 'kavita', 'Kavita', 'v', NULL, 'kavita@chetu.com', NULL, '$2y$10$36H52DOstvjYwu/H/A3eWOfaxYiD1cLRlUMiyKdTpFk5UuTOsk1Mm', NULL, NULL, '2021-06-18 06:02:10', '2021-06-18 06:02:10'),
(8, 3, 'kavita', 'Kavita', 'v', NULL, 'kavit11111a@chetu.com', NULL, '$2y$10$6DwkpcvGI1ieLJPyiVmAgee1sEsVfwLPerZyKEqd4YHVFEKby/nZu', NULL, NULL, '2021-06-20 23:30:02', '2021-06-20 23:30:02'),
(35, NULL, 'Narendra', 'Narendra', NULL, '94523909', 'narendras4@yopmail.com', NULL, '$2y$10$Kth4F94tGYDbpTN8Q4ghSukqwbH2tdZUa/Lyh0Oa/Y.EObwGjU2SS', NULL, NULL, '2021-06-26 08:11:36', '2021-06-26 08:11:36'),
(36, NULL, 'alok kumar', 'alok', NULL, NULL, 'alok2149@gmail.com', NULL, '$2y$10$3MS7Gwx/Q61V7JMPM0cEduNYPXIcqFCT0ZAGqoVRGoHgWQ2AQZ.tK', NULL, NULL, '2021-10-07 03:41:43', '2021-10-07 03:41:43'),
(37, NULL, 'alok kumar', 'alok', NULL, NULL, 'alok2139@gmail.com', NULL, '$2y$10$B4qNC9BTslED1JbNm.FVTulGUnxzIPtku70EiO2u6jot8gg3JceaC', NULL, NULL, '2021-10-07 03:43:08', '2021-10-07 03:43:08'),
(38, NULL, 'alok kumar', 'alok', NULL, NULL, 'alok1139@gmail.com', NULL, '$2y$10$ic1b8Toct6TQMWg134kjTueIyFjwRknYsNe84Vh1DoGzQgb5yTt76', NULL, NULL, '2021-10-07 03:55:45', '2021-10-07 03:55:45');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  ADD KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  ADD KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `oauth_access_tokens`
--
ALTER TABLE `oauth_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD KEY `oauth_access_tokens_user_id_index` (`user_id`);

--
-- Indexes for table `oauth_auth_codes`
--
ALTER TABLE `oauth_auth_codes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `oauth_auth_codes_user_id_index` (`user_id`);

--
-- Indexes for table `oauth_clients`
--
ALTER TABLE `oauth_clients`
  ADD PRIMARY KEY (`id`),
  ADD KEY `oauth_clients_user_id_index` (`user_id`);

--
-- Indexes for table `oauth_personal_access_clients`
--
ALTER TABLE `oauth_personal_access_clients`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `oauth_refresh_tokens`
--
ALTER TABLE `oauth_refresh_tokens`
  ADD PRIMARY KEY (`id`),
  ADD KEY `oauth_refresh_tokens_access_token_id_index` (`access_token_id`);

--
-- Indexes for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD KEY `password_resets_email_index` (`email`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `roles_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`role_id`),
  ADD KEY `role_has_permissions_role_id_foreign` (`role_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `oauth_clients`
--
ALTER TABLE `oauth_clients`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `oauth_personal_access_clients`
--
ALTER TABLE `oauth_personal_access_clients`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=39;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD CONSTRAINT `model_has_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
