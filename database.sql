-- Plant Guidance Website Database
-- Run this file in phpMyAdmin or MySQL to create the database and tables

CREATE DATABASE IF NOT EXISTS plant_guide;
USE plant_guide;

-- Table for storing plant information
CREATE TABLE IF NOT EXISTS plants (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    scientific_name VARCHAR(100),
    category VARCHAR(50) NOT NULL,
    description TEXT,
    benefits TEXT,
    price DECIMAL(10, 2) NOT NULL,
    image_url VARCHAR(255),
    care_level VARCHAR(20),
    water_needs VARCHAR(50),
    light_needs VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insert sample plant data
INSERT INTO plants (name, scientific_name, category, description, benefits, price, image_url, care_level, water_needs, light_needs) VALUES
('Snake Plant', 'Sansevieria trifasciata', 'Indoor', 'A hardy, low-maintenance plant with tall, upright leaves. Perfect for beginners.', 'Purifies air, removes toxins like formaldehyde and benzene, releases oxygen at night, low maintenance', 25.99, 'images/snake-plant.jpg', 'Easy', 'Low (every 2-3 weeks)', 'Low to bright indirect light'),
('Spider Plant', 'Chlorophytum comosum', 'Indoor', 'An easy-to-grow plant with arching leaves and spider-like offshoots.', 'Removes formaldehyde and xylene, pet-safe, easy to propagate, improves air quality', 15.99, 'images/spider-plant.jpg', 'Easy', 'Moderate (weekly)', 'Bright indirect light'),
('Aloe Vera', 'Aloe barbadensis miller', 'Medicinal', 'A succulent plant known for its medicinal gel inside the leaves.', 'Soothes burns and cuts, improves air quality, edible health benefits, easy to care for', 18.99, 'images/aloe-vera.jpg', 'Easy', 'Low (every 2-3 weeks)', 'Bright indirect to direct light'),
('Lavender', 'Lavandula', 'Outdoor', 'A fragrant flowering plant known for its calming properties.', 'Reduces stress and anxiety, improves sleep, repels insects, beautiful purple flowers', 22.99, 'images/lavender.jpg', 'Moderate', 'Low (every 1-2 weeks)', 'Full sun (6+ hours)'),
('Basil', 'Ocimum basilicum', 'Herb', 'A popular culinary herb with aromatic leaves.', 'Culinary uses, contains antioxidants, improves digestion, easy to grow', 8.99, 'images/basil.jpg', 'Easy', 'Regular (2-3 times weekly)', 'Full sun'),
('Peace Lily', 'Spathiphyllum', 'Indoor', 'An elegant plant with white flowers and glossy green leaves.', 'Removes toxins, increases humidity, pet-friendly, beautiful blooms', 32.99, 'images/peace-lily.jpg', 'Easy', 'Regular (weekly)', 'Low to bright indirect light'),
('Jade Plant', 'Crassula ovata', 'Succulent', 'A popular succulent with thick, glossy leaves. Symbol of good luck.', 'Air purification, low maintenance, long-lasting, symbolizes prosperity', 19.99, 'images/jade-plant.jpg', 'Easy', 'Low (every 2-3 weeks)', 'Bright indirect light'),
('Pothos', 'Epipremnum aureum', 'Indoor', 'A trailing vine plant perfect for hanging baskets.', 'Removes formaldehyde, easy to grow, adaptable to various light conditions, fast-growing', 14.99, 'images/pothos.jpg', 'Very Easy', 'Moderate (weekly)', 'Low to bright indirect light'),
('Rosemary', 'Rosmarinus officinalis', 'Herb', 'An aromatic herb commonly used in cooking.', 'Culinary uses, improves memory, contains antioxidants, evergreen', 12.99, 'images/rosemary.jpg', 'Easy', 'Low (every 1-2 weeks)', 'Full sun'),
('ZZ Plant', 'Zamioculcas zamiifolia', 'Indoor', 'An extremely low-maintenance plant with glossy, dark green leaves.', 'Removes toxins, thrives in low light, very low maintenance, drought tolerant', 28.99, 'images/zz-plant.jpg', 'Very Easy', 'Low (every 3-4 weeks)', 'Low to bright indirect light');

