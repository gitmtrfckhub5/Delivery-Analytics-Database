
-- Create database tables for delivery analytics

-- Enable foreign key support
PRAGMA foreign_keys = ON;

-- Delete old tables if they exist
DROP TABLE IF EXISTS deliveries;
DROP TABLE IF EXISTS clients;
DROP TABLE IF EXISTS couriers;

-- Create couriers table
CREATE TABLE couriers (
    courier_id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    city TEXT NOT NULL
);

-- Create clients table
CREATE TABLE clients (
    client_id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    city TEXT NOT NULL
);

-- Create deliveries table
CREATE TABLE deliveries (
    delivery_id INTEGER PRIMARY KEY AUTOINCREMENT,
    courier_id INTEGER NOT NULL,
    client_id INTEGER NOT NULL,
    delivery_date TEXT NOT NULL,
    status TEXT NOT NULL,
    delivery_cost REAL NOT NULL CHECK (delivery_cost >= 0),

    FOREIGN KEY (courier_id) REFERENCES couriers(courier_id),
    FOREIGN KEY (client_id) REFERENCES clients(client_id)
);


-- Insert test data into couriers table
INSERT INTO couriers (name, city) VALUES
('Ivan Petrenko', 'Kyiv'),
('Andrii Kovalenko', 'Lviv'),
('Maksym Shevchenko', 'Odesa'),
('Oleksandr Bondar', 'Kharkiv'),
('Dmytro Melnyk', 'Dnipro');

-- Insert test data into clients table
INSERT INTO clients (name, city) VALUES
('Anna Ivanova', 'Kyiv'),
('Maria Tkachenko', 'Lviv'),
('Olena Marchenko', 'Odesa'),
('Serhii Kravchenko', 'Kharkiv'),
('Natalia Boyko', 'Dnipro');

-- Insert test data into deliveries table
INSERT INTO deliveries
(courier_id, client_id, delivery_date, status, delivery_cost)
VALUES
(1, 1, '2026-11-01', 'Completed', 100.00),
(1, 2, '2026-11-02', 'Completed', 120.00),
(1, 3, '2026-11-03', 'Completed', 90.00),
(1, 4, '2026-11-04', 'In Progress', 110.00),
(1, 5, '2026-11-05', 'Cancelled', 80.00),

(2, 1, '2026-11-06', 'Completed', 150.00),
(2, 2, '2026-11-07', 'Completed', 130.00),
(2, 3, '2026-11-08', 'In Progress', 140.00),
(2, 4, '2026-11-09', 'Completed', 160.00),

(3, 1, '2026-11-10', 'Completed', 200.00),
(3, 2, '2026-11-11', 'Cancelled', 180.00),
(3, 3, '2026-11-12', 'Completed', 190.00),
(3, 4, '2026-11-13', 'Completed', 170.00),

(4, 1, '2026-11-14', 'In Progress', 110.00),
(4, 2, '2026-11-15', 'Completed', 120.00),
(4, 3, '2026-11-16', 'Completed', 130.00),

(5, 1, '2026-11-17', 'Completed', 140.00),
(5, 2, '2026-11-18', 'Cancelled', 150.00),
(5, 3, '2026-11-19', 'Completed', 160.00),
(5, 4, '2026-11-20', 'Completed', 170.00);



-- =========================================
-- ANALYTICAL QUERIES
-- =========================================

-- 1. Count deliveries by each status
SELECT
    status,
    COUNT(*) AS total_deliveries
FROM deliveries
GROUP BY status
ORDER BY total_deliveries DESC;


-- 2. Count deliveries for each courier
SELECT
    couriers.name AS courier_name,
    COUNT(deliveries.delivery_id) AS total_deliveries
FROM couriers
LEFT JOIN deliveries
    ON couriers.courier_id = deliveries.courier_id
GROUP BY couriers.courier_id, couriers.name
ORDER BY total_deliveries DESC;



-- 3. Find couriers who completed more than three deliveries
SELECT
    couriers.name AS courier_name,
    COUNT(deliveries.delivery_id) AS total_deliveries
FROM couriers
JOIN deliveries
    ON couriers.courier_id = deliveries.courier_id
WHERE deliveries.delivery_date BETWEEN '2026-11-01' AND '2026-11-30'
GROUP BY couriers.courier_id, couriers.name
HAVING COUNT(deliveries.delivery_id) > 3
ORDER BY total_deliveries DESC;



-- 4. Calculate average delivery cost by city
SELECT
    clients.city,
    AVG(deliveries.delivery_cost) AS average_delivery_cost,
    SUM(deliveries.delivery_cost) AS total_delivery_cost
FROM clients
JOIN deliveries
    ON clients.client_id = deliveries.client_id
GROUP BY clients.city
ORDER BY average_delivery_cost DESC;


-- 5. Find couriers whose delivery count is above average
SELECT
    couriers.name AS courier_name,
    COUNT(deliveries.delivery_id) AS total_deliveries
FROM couriers
JOIN deliveries
    ON couriers.courier_id = deliveries.courier_id
GROUP BY couriers.courier_id, couriers.name
HAVING COUNT(deliveries.delivery_id) >
    (
        SELECT AVG(delivery_count)
        FROM (
            SELECT COUNT(*) AS delivery_count
            FROM deliveries
            GROUP BY courier_id
        )
    )
ORDER BY total_deliveries DESC;


-- 6. Find couriers with at least three successful deliveries
SELECT
    couriers.name AS courier_name,
    COUNT(deliveries.delivery_id) AS successful_deliveries
FROM couriers
JOIN deliveries
    ON couriers.courier_id = deliveries.courier_id
WHERE deliveries.status = 'Completed'
GROUP BY couriers.courier_id, couriers.name
HAVING COUNT(deliveries.delivery_id) >= 3
ORDER BY successful_deliveries DESC;
