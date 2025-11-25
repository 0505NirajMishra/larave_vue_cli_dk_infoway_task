-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 25, 2025 at 11:37 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `laravel_dk_infoway_task`
--

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2025_11_25_083243_create_oauth_auth_codes_table', 1),
(5, '2025_11_25_083244_create_oauth_access_tokens_table', 1),
(6, '2025_11_25_083245_create_oauth_refresh_tokens_table', 1),
(7, '2025_11_25_083246_create_oauth_clients_table', 1),
(8, '2025_11_25_083247_create_oauth_device_codes_table', 1),
(9, '2025_11_25_084050_create_stores_table', 2),
(10, '2025_11_25_084125_create_stock_entries_table', 2);

-- --------------------------------------------------------

--
-- Table structure for table `oauth_access_tokens`
--

CREATE TABLE `oauth_access_tokens` (
  `id` char(80) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `client_id` char(36) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `scopes` text DEFAULT NULL,
  `revoked` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `expires_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `oauth_access_tokens`
--

INSERT INTO `oauth_access_tokens` (`id`, `user_id`, `client_id`, `name`, `scopes`, `revoked`, `created_at`, `updated_at`, `expires_at`) VALUES
('184a511af4a4e1bf2572a11b8cf94db12a6fdc88045cd8bc75ce51139886d0652d796a6f9541a8eb', 1, '019aba25-a9b6-70cc-8eca-808a3e3623e9', 'spa-token', '[]', 1, '2025-11-25 03:50:38', '2025-11-25 04:04:09', '2026-11-25 09:20:38'),
('1d909e3e23c0124cfc26d19f429eb48d8a7bc7bfc10a153cdebf0a55c7444e6714c0d7b831364cbb', 1, '019aba25-a9b6-70cc-8eca-808a3e3623e9', 'spa-token', '[]', 1, '2025-11-25 04:30:47', '2025-11-25 04:41:50', '2026-11-25 10:00:47'),
('348a1f535e0a0374470bf3f4649d286f49f037f436b01fa25ceb58ed69111c1f9e3ddbb83e6506ae', 1, '019aba25-a9b6-70cc-8eca-808a3e3623e9', 'spa-token', '[]', 0, '2025-11-25 04:42:38', '2025-11-25 04:42:38', '2026-11-25 10:12:38'),
('5352c3255c99a481211422536f4cf75306b6da28786e823eac128511f9d5fff56f0f76698f6772b1', 1, '019aba25-a9b6-70cc-8eca-808a3e3623e9', 'spa-token', '[]', 1, '2025-11-25 04:19:53', '2025-11-25 04:29:14', '2026-11-25 09:49:53'),
('551898c674c60a8ede92336b7571fb783a1cce4e0a5baaa7bbfbe0809139cdb14fe62edfaf27ab18', 1, '019aba25-a9b6-70cc-8eca-808a3e3623e9', 'spa-token', '[]', 0, '2025-11-25 04:41:30', '2025-11-25 04:41:30', '2026-11-25 10:11:30'),
('5e0a38395ef8ac20c8cc127da33b67b908e3f42d0f1d550932454d3121114fb4d7d96c2ad1df1fd3', 1, '019aba25-a9b6-70cc-8eca-808a3e3623e9', 'spa-token', '[]', 1, '2025-11-25 04:14:42', '2025-11-25 04:15:14', '2026-11-25 09:44:42'),
('76649d7237685e7f982d6b9fc37ef40da2295f28cf555f2ca3e3e3288d4b50a45240744be9d7c451', 1, '019aba25-a9b6-70cc-8eca-808a3e3623e9', 'spa-token', '[]', 1, '2025-11-25 04:05:47', '2025-11-25 04:09:44', '2026-11-25 09:35:47'),
('7a55baf418e42bea5935f8c03406ed185d4e3d4d2b1baaf61264c417ff5563ab0d8f4e9a48703c5f', 1, '019aba25-a9b6-70cc-8eca-808a3e3623e9', 'spa-token', '[]', 1, '2025-11-25 03:09:10', '2025-11-25 03:50:23', '2026-11-25 08:39:10'),
('7c1e288c43beb91d4038fa1a8a09e7c985cde5bfbfae5997a97261fb7b69625faf765801e38bf438', 1, '019aba25-a9b6-70cc-8eca-808a3e3623e9', 'spa-token', '[]', 1, '2025-11-25 04:15:36', '2025-11-25 04:19:33', '2026-11-25 09:45:36'),
('ad10dfcabd84b7c365c40e42e7c69bf461586be9473f563727ba6e457e92e5e04bf4c1f8166efffb', 1, '019aba25-a9b6-70cc-8eca-808a3e3623e9', 'spa-token', '[]', 1, '2025-11-25 04:04:41', '2025-11-25 04:04:46', '2026-11-25 09:34:41'),
('b6fc1ec9b2a1d90559bbdc7b837335a2d4d9c16cd1caaaf26ea2d972c499527208de5b54ec87dc9a', 1, '019aba25-a9b6-70cc-8eca-808a3e3623e9', 'spa-token', '[]', 1, '2025-11-25 04:10:11', '2025-11-25 04:14:19', '2026-11-25 09:40:11'),
('ca0c5901990ca29a263fa0ecdf2ef3748c783c2fcbebf3934c422f4445a6d56742e6daae45b486ac', 1, '019aba25-a9b6-70cc-8eca-808a3e3623e9', 'spa-token', '[]', 1, '2025-11-25 03:04:44', '2025-11-25 03:08:39', '2026-11-25 08:34:44'),
('d7dfdc2413cf2df7a64068fdb03ec79a6bc3b77e10a9bf76a67e53cc8c52c7830b7e3dba92cdbb97', 1, '019aba25-a9b6-70cc-8eca-808a3e3623e9', 'spa-token', '[]', 0, '2025-11-25 04:38:23', '2025-11-25 04:38:23', '2026-11-25 10:08:23');

-- --------------------------------------------------------

--
-- Table structure for table `oauth_auth_codes`
--

CREATE TABLE `oauth_auth_codes` (
  `id` char(80) NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `client_id` char(36) NOT NULL,
  `scopes` text DEFAULT NULL,
  `revoked` tinyint(1) NOT NULL,
  `expires_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `oauth_clients`
--

CREATE TABLE `oauth_clients` (
  `id` char(36) NOT NULL,
  `owner_type` varchar(255) DEFAULT NULL,
  `owner_id` bigint(20) UNSIGNED DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `secret` varchar(255) DEFAULT NULL,
  `provider` varchar(255) DEFAULT NULL,
  `redirect_uris` text NOT NULL,
  `grant_types` text NOT NULL,
  `revoked` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `oauth_clients`
--

INSERT INTO `oauth_clients` (`id`, `owner_type`, `owner_id`, `name`, `secret`, `provider`, `redirect_uris`, `grant_types`, `revoked`, `created_at`, `updated_at`) VALUES
('019aba25-a9b6-70cc-8eca-808a3e3623e9', NULL, NULL, 'Laravel', '$2y$12$aE8VahBxAOfD/RKHMLPclOtP6bSwHOkEOMpVpQ5bsZGeIt2Y2mk8S', 'users', '[]', '[\"personal_access\"]', 0, '2025-11-25 03:03:41', '2025-11-25 03:03:41');

-- --------------------------------------------------------

--
-- Table structure for table `oauth_device_codes`
--

CREATE TABLE `oauth_device_codes` (
  `id` char(80) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `client_id` char(36) NOT NULL,
  `user_code` char(8) NOT NULL,
  `scopes` text NOT NULL,
  `revoked` tinyint(1) NOT NULL,
  `user_approved_at` datetime DEFAULT NULL,
  `last_polled_at` datetime DEFAULT NULL,
  `expires_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `oauth_refresh_tokens`
--

CREATE TABLE `oauth_refresh_tokens` (
  `id` char(80) NOT NULL,
  `access_token_id` char(80) NOT NULL,
  `revoked` tinyint(1) NOT NULL,
  `expires_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('AWoQfj65Wg2YY76Yo6ffLs5uhBwbjfGqfpfSxvbZ', NULL, '127.0.0.1', 'PostmanRuntime/7.49.1', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidTRjTmE5dU1FZ0QyeFFlS0xZY3h2aGlJc205ZjBZMjlvbXNvOGxSYSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1764065221),
('Yud5Ener7nUJaEJtJpyN0ykTVk5XBzVmKDw7E8zg', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTWgxd0k3SkN4VmF3N05ObW1oeGlLemtnMFhTODVpbldoRUQyeXV2dyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1764065047);

-- --------------------------------------------------------

--
-- Table structure for table `stock_entries`
--

CREATE TABLE `stock_entries` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `stock_no` bigint(20) UNSIGNED NOT NULL,
  `item_code` varchar(255) NOT NULL,
  `item_name` varchar(255) NOT NULL,
  `quantity` int(11) NOT NULL DEFAULT 0,
  `location` varchar(255) DEFAULT NULL,
  `store_id` bigint(20) UNSIGNED NOT NULL,
  `in_stock_date` date DEFAULT NULL,
  `status` enum('Pending','In-Stock','Cancelled') NOT NULL DEFAULT 'Pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `stock_entries`
--

INSERT INTO `stock_entries` (`id`, `stock_no`, `item_code`, `item_name`, `quantity`, `location`, `store_id`, `in_stock_date`, `status`, `created_at`, `updated_at`) VALUES
(2, 2, 'dfbdfbfd', 'bdfbdfbdf', 3, 'dfbdfbdfbfd', 2, '2025-11-25', 'In-Stock', '2025-11-25 03:49:56', '2025-11-25 04:24:40'),
(3, 3, 'dfgbdfbdfb', 'bdfbdfbdfb', 1, 'surat', 1, '2025-11-25', 'In-Stock', '2025-11-25 04:01:02', '2025-11-25 04:24:40'),
(6, 6, 'dgbdgfnfgn', 'ngfnfgnf', 3, 'nfgnfgn', 2, '2025-11-25', 'In-Stock', '2025-11-25 04:21:10', '2025-11-25 04:24:40'),
(7, 7, 'nfgngfnfgnfgnfg', 'ngfnfgnf', 2, 'nfgnfgnfgn', 2, '2025-11-25', 'In-Stock', '2025-11-25 04:21:10', '2025-11-25 04:24:40'),
(8, 8, 'nfgngfnf', 'nfgngfnf', 2, 'ngfnfgnfgnf', 2, '2025-11-25', 'In-Stock', '2025-11-25 04:21:10', '2025-11-25 04:24:40'),
(9, 9, 'ngfnfgnfgn', 'nfgnfgnfgn', 1, 'ngfnfgnfgn', 2, '2025-11-25', 'In-Stock', '2025-11-25 04:21:10', '2025-11-25 04:24:40'),
(10, 10, 'nfgnfgnfgnf', 'fgnfgnfgngfnfgn', 2, 'etrhtrehtre', 1, '2025-11-25', 'In-Stock', '2025-11-25 04:21:10', '2025-11-25 04:24:40'),
(11, 11, 'htrehrehrthrt', 'hrthrthrth', 2, 'htrhrthtrhrt', 1, '2025-11-25', 'In-Stock', '2025-11-25 04:21:10', '2025-11-25 04:24:40'),
(12, 12, 'dgbfgnfgngfngfn', 'ngfngfnfgn', 2, 'nfgngfnfgn', 2, '2025-11-25', 'In-Stock', '2025-11-25 04:23:15', '2025-11-25 04:24:40'),
(13, 13, 'nfgnfgnfg', 'nfgngfnfgn', 2, 'nfgngfnfgnf', 1, '2025-11-25', 'In-Stock', '2025-11-25 04:23:15', '2025-11-25 04:24:40'),
(14, 14, 'nfgngfnfgnfgnfgn', 'fgnfgngfngfn', 2, 'ngfngfnfgngf', 2, '2025-11-25', 'In-Stock', '2025-11-25 04:23:15', '2025-11-25 04:24:40'),
(15, 15, 'fdsbdfgbdfb', 'bdfbdfb', 2, 'bfdbdfbdfb', 2, '2025-11-25', 'In-Stock', '2025-11-25 04:29:07', '2025-11-25 04:32:00'),
(16, 16, 'bfdbdfbdf', 'bdfbdfbfd', 2, 'bfdbdfbfdb', 2, '2025-11-25', 'In-Stock', '2025-11-25 04:29:07', '2025-11-25 04:32:00'),
(17, 17, 'bfdbdfbdf', 'bdfbdfbdf', 2, 'bfdbdfbdfbfd', 2, '2025-11-25', 'In-Stock', '2025-11-25 04:29:07', '2025-11-25 04:32:00');

-- --------------------------------------------------------

--
-- Table structure for table `stores`
--

CREATE TABLE `stores` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `branch_code` varchar(255) DEFAULT NULL,
  `location` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `stores`
--

INSERT INTO `stores` (`id`, `name`, `branch_code`, `location`, `created_at`, `updated_at`) VALUES
(1, 'Main Branch', 'MB', 'City A', '2025-11-25 03:43:08', '2025-11-25 03:43:08'),
(2, 'Warehouse 1', 'WH1', 'City B', '2025-11-25 03:43:08', '2025-11-25 03:43:08');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Admin User', 'admin@admin.com', NULL, '$2y$12$iIHnGRQvAWSlAoYkOiV/dOD6rRB2NRcFLPdrpJ4fnvuhe./WZdhtO', NULL, '2025-11-25 03:04:20', '2025-11-25 03:04:20');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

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
  ADD KEY `oauth_clients_owner_type_owner_id_index` (`owner_type`,`owner_id`);

--
-- Indexes for table `oauth_device_codes`
--
ALTER TABLE `oauth_device_codes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `oauth_device_codes_user_code_unique` (`user_code`),
  ADD KEY `oauth_device_codes_user_id_index` (`user_id`),
  ADD KEY `oauth_device_codes_client_id_index` (`client_id`);

--
-- Indexes for table `oauth_refresh_tokens`
--
ALTER TABLE `oauth_refresh_tokens`
  ADD PRIMARY KEY (`id`),
  ADD KEY `oauth_refresh_tokens_access_token_id_index` (`access_token_id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `stock_entries`
--
ALTER TABLE `stock_entries`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `stock_entries_stock_no_unique` (`stock_no`),
  ADD KEY `stock_entries_store_id_foreign` (`store_id`);

--
-- Indexes for table `stores`
--
ALTER TABLE `stores`
  ADD PRIMARY KEY (`id`);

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
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `stock_entries`
--
ALTER TABLE `stock_entries`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `stores`
--
ALTER TABLE `stores`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `stock_entries`
--
ALTER TABLE `stock_entries`
  ADD CONSTRAINT `stock_entries_store_id_foreign` FOREIGN KEY (`store_id`) REFERENCES `stores` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
