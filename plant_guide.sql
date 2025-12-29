-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 22, 2025 at 07:49 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `plant_guide`
--

-- --------------------------------------------------------

--
-- Table structure for table `plants`
--

CREATE TABLE `plants` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `scientific_name` varchar(100) DEFAULT NULL,
  `category` varchar(50) NOT NULL,
  `description` text DEFAULT NULL,
  `benefits` text DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `image_url` varchar(255) DEFAULT NULL,
  `care_level` varchar(20) DEFAULT NULL,
  `water_needs` varchar(50) DEFAULT NULL,
  `light_needs` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `plants`
--

INSERT INTO `plants` (`id`, `name`, `scientific_name`, `category`, `description`, `benefits`, `price`, `image_url`, `care_level`, `water_needs`, `light_needs`, `created_at`) VALUES
(1, 'Snake Plant', 'Sansevieria trifasciata', 'Indoor', 'A hardy, low-maintenance plant with tall, upright leaves. Perfect for beginners.', 'Purifies air, removes toxins like formaldehyde and benzene, releases oxygen at night, low maintenance', 25.99, 'images/Snake plant.PNG', 'Easy', 'Low (every 2-3 weeks)', 'Low to bright indirect light', '2025-12-20 14:59:30'),
(2, 'Spider Plant', 'Chlorophytum comosum', 'Indoor', 'An easy-to-grow plant with arching leaves and spider-like offshoots.', 'Removes formaldehyde and xylene, pet-safe, easy to propagate, improves air quality', 15.99, 'images/Spider plant.PNG', 'Easy', 'Moderate (weekly)', 'Bright indirect light', '2025-12-20 14:59:30'),
(3, 'Aloe Vera', 'Aloe barbadensis miller', 'Medicinal', 'A succulent plant known for its medicinal gel inside the leaves.', 'Soothes burns and cuts, improves air quality, edible health benefits, easy to care for', 18.99, 'images/Aloe vera.PNG', 'Easy', 'Low (every 2-3 weeks)', 'Bright indirect to direct light', '2025-12-20 14:59:30'),
(4, 'Lavender', 'Lavandula', 'Outdoor', 'A fragrant flowering plant known for its calming properties.', 'Reduces stress and anxiety, improves sleep, repels insects, beautiful purple flowers', 22.99, 'images/Lavender.PNG', 'Moderate', 'Low (every 1-2 weeks)', 'Full sun (6+ hours)', '2025-12-20 14:59:30'),
(5, 'Basil', 'Ocimum basilicum', 'Herb', 'A popular culinary herb with aromatic leaves.', 'Culinary uses, contains antioxidants, improves digestion, easy to grow', 8.99, 'images/Basil.PNG', 'Easy', 'Regular (2-3 times weekly)', 'Full sun', '2025-12-20 14:59:30'),
(6, 'Peace Lily', 'Spathiphyllum', 'Indoor', 'An elegant plant with white flowers and glossy green leaves.', 'Removes toxins, increases humidity, pet-friendly, beautiful blooms', 32.99, 'images/Peace lily.PNG', 'Easy', 'Regular (weekly)', 'Low to bright indirect light', '2025-12-20 14:59:30'),
(7, 'Jade Plant', 'Crassula ovata', 'Succulent', 'A popular succulent with thick, glossy leaves. Symbol of good luck.', 'Air purification, low maintenance, long-lasting, symbolizes prosperity', 19.99, 'images/Jade Plant.PNG', 'Easy', 'Low (every 2-3 weeks)', 'Bright indirect light', '2025-12-20 14:59:30'),
(8, 'Pothos', 'Epipremnum aureum', 'Indoor', 'A trailing vine plant perfect for hanging baskets.', 'Removes formaldehyde, easy to grow, adaptable to various light conditions, fast-growing', 14.99, 'images/Pothos.PNG', 'Very Easy', 'Moderate (weekly)', 'Low to bright indirect light', '2025-12-20 14:59:30'),
(9, 'Rosemary', 'Rosmarinus officinalis', 'Herb', 'An aromatic herb commonly used in cooking.', 'Culinary uses, improves memory, contains antioxidants, evergreen', 12.99, 'images/Rosemary.PNG', 'Easy', 'Low (every 1-2 weeks)', 'Full sun', '2025-12-20 14:59:30'),
(10, 'ZZ Plant', 'Zamioculcas zamiifolia', 'Indoor', 'An extremely low-maintenance plant with glossy, dark green leaves.', 'Removes toxins, thrives in low light, very low maintenance, drought tolerant', 28.99, 'images/zz plant.PNG', 'Very Easy', 'Low (every 3-4 weeks)', 'Low to bright indirect light', '2025-12-20 14:59:30');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `plants`
--
ALTER TABLE `plants`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `plants`
--
ALTER TABLE `plants`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
