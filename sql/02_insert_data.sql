-- ============================================
-- PROJECT: SALES DATA ANALYSIS
-- STEP 2: INSERT SAMPLE DATA
-- ============================================

-- Insert customers
INSERT INTO customers (first_name, last_name, city, country) VALUES
('Amadou', 'Diallo', 'Dakar', 'Senegal'),
('Fatou', 'Diop', 'Thies', 'Senegal'),
('Moussa', 'Ndiaye', 'Paris', 'France'),
('Aissatou', 'Fall', 'Lyon', 'France'),
('Ibrahima', 'Sow', 'Dakar', 'Senegal');

-- Insert products
INSERT INTO products (product_name, category, price) VALUES
('Laptop HP', 'Informatique', 650.00),
('Samsung Galaxy', 'Telephone', 350.00),
('Clavier Logitech', 'Accessoires', 45.00),
('Souris Logitech', 'Accessoires', 25.00),
('Ecran Dell', 'Informatique', 220.00);

-- Insert orders
INSERT INTO orders (customer_id, product_id, order_date, quantity) VALUES
(1, 1, '2026-01-05', 2),
(2, 2, '2026-01-08', 1),
(3, 3, '2026-01-10', 3),
(4, 4, '2026-01-12', 2),
(5, 5, '2026-01-15', 1),
(1, 2, '2026-01-18', 1),
(2, 1, '2026-01-20', 1),
(3, 5, '2026-01-22', 2),
(4, 3, '2026-01-25', 2),
(5, 4, '2026-01-28', 4);