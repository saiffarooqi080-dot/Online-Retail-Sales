-- Seed Data for Online Retail Sales Database
-- Author: Antigravity
-- Date: 2025-11-26

-- 1. Populate Categories
INSERT INTO Categories (category_name, description) VALUES
('Electronics', 'Gadgets, devices, and accessories'),
('Clothing', 'Apparel for men, women, and children'),
('Home & Kitchen', 'Furniture, appliances, and decor'),
('Books', 'Fiction, non-fiction, and educational'),
('Sports & Outdoors', 'Equipment and gear for sports and outdoor activities'),
('Beauty & Health', 'Cosmetics, skincare, and health supplements'),
('Toys & Games', 'Toys for kids and board games'),
('Automotive', 'Car accessories and parts');

-- 2. Populate Products
INSERT INTO Products (category_id, name, description, price, stock_quantity) VALUES
(1, 'Smartphone X', 'Latest model with high-res camera', 999.99, 50),
(1, 'Laptop Pro', 'High performance laptop for professionals', 1499.50, 30),
(1, 'Wireless Earbuds', 'Noise cancelling earbuds', 199.00, 100),
(2, 'Men''s T-Shirt', 'Cotton crew neck t-shirt', 19.99, 200),
(2, 'Women''s Jeans', 'Slim fit denim jeans', 49.99, 150),
(2, 'Running Shoes', 'Lightweight running shoes', 89.99, 80),
(3, 'Coffee Maker', 'Programmable coffee maker', 79.99, 40),
(3, 'Blender', 'High speed blender for smoothies', 59.99, 60),
(3, 'Sofa Set', 'Modern 3-seater sofa', 499.00, 10),
(4, 'The Great Gatsby', 'Classic novel by F. Scott Fitzgerald', 14.99, 100),
(4, 'Python Crash Course', 'Hands-on guide to programming', 39.99, 50),
(5, 'Yoga Mat', 'Non-slip yoga mat', 24.99, 120),
(5, 'Dumbbell Set', 'Adjustable dumbbell set', 149.99, 25),
(6, 'Face Moisturizer', 'Hydrating daily moisturizer', 29.99, 75),
(6, 'Vitamin C Serum', 'Brightening serum', 34.99, 60),
(7, 'Lego Set', 'Building blocks for kids', 59.99, 40),
(7, 'Board Game', 'Strategy board game for family', 44.99, 30),
(8, 'Car Vacuum', 'Portable car vacuum cleaner', 39.99, 50),
(8, 'Windshield Wipers', 'All-season wiper blades', 19.99, 100);

-- 3. Populate Customers
INSERT INTO Customers (first_name, last_name, email, phone) VALUES
('John', 'Doe', 'john.doe@example.com', '555-0101'),
('Jane', 'Smith', 'jane.smith@example.com', '555-0102'),
('Michael', 'Johnson', 'michael.j@example.com', '555-0103'),
('Emily', 'Davis', 'emily.d@example.com', '555-0104'),
('David', 'Wilson', 'david.w@example.com', '555-0105'),
('Sarah', 'Brown', 'sarah.b@example.com', '555-0106'),
('Robert', 'Taylor', 'robert.t@example.com', '555-0107'),
('Jessica', 'Anderson', 'jessica.a@example.com', '555-0108'),
('William', 'Thomas', 'william.t@example.com', '555-0109'),
('Linda', 'Martinez', 'linda.m@example.com', '555-0110');

-- 4. Populate Addresses
INSERT INTO Addresses (customer_id, street, city, state, zip_code, country, address_type) VALUES
(1, '123 Main St', 'New York', 'NY', '10001', 'USA', 'Both'),
(2, '456 Oak Ave', 'Los Angeles', 'CA', '90001', 'USA', 'Shipping'),
(2, '789 Pine Ln', 'Los Angeles', 'CA', '90002', 'USA', 'Billing'),
(3, '101 Maple Dr', 'Chicago', 'IL', '60601', 'USA', 'Both'),
(4, '202 Birch Rd', 'Houston', 'TX', '77001', 'USA', 'Both'),
(5, '303 Cedar Blvd', 'Phoenix', 'AZ', '85001', 'USA', 'Both'),
(6, '404 Elm St', 'Philadelphia', 'PA', '19101', 'USA', 'Shipping'),
(7, '505 Walnut Way', 'San Antonio', 'TX', '78201', 'USA', 'Both'),
(8, '606 Ash Ct', 'San Diego', 'CA', '92101', 'USA', 'Both'),
(9, '707 Cherry Pl', 'Dallas', 'TX', '75201', 'USA', 'Both'),
(10, '808 Spruce Cir', 'San Jose', 'CA', '95101', 'USA', 'Both');

-- 5. Populate Orders
INSERT INTO Orders (customer_id, order_date, status, total_amount) VALUES
(1, '2023-10-01 10:00:00', 'Delivered', 1198.99),
(2, '2023-10-02 11:30:00', 'Delivered', 69.98),
(3, '2023-10-03 09:15:00', 'Shipped', 1499.50),
(4, '2023-10-05 14:20:00', 'Processing', 89.99),
(5, '2023-10-06 16:45:00', 'Pending', 139.98),
(1, '2023-10-10 12:00:00', 'Delivered', 49.99),
(6, '2023-10-12 08:30:00', 'Cancelled', 29.99),
(7, '2023-10-15 10:10:00', 'Delivered', 59.99),
(8, '2023-10-18 13:25:00', 'Shipped', 44.99),
(9, '2023-10-20 15:50:00', 'Delivered', 39.99),
(10, '2023-10-22 17:00:00', 'Processing', 19.99),
(2, '2023-10-25 09:00:00', 'Pending', 199.00);

-- 6. Populate Order_Items
INSERT INTO Order_Items (order_id, product_id, quantity, unit_price) VALUES
(1, 1, 1, 999.99), -- Smartphone X
(1, 3, 1, 199.00), -- Wireless Earbuds
(2, 4, 1, 19.99), -- Men's T-Shirt
(2, 5, 1, 49.99), -- Women's Jeans
(3, 2, 1, 1499.50), -- Laptop Pro
(4, 6, 1, 89.99), -- Running Shoes
(5, 7, 1, 79.99), -- Coffee Maker
(5, 8, 1, 59.99), -- Blender
(6, 5, 1, 49.99), -- Women's Jeans
(7, 14, 1, 29.99), -- Face Moisturizer
(8, 16, 1, 59.99), -- Lego Set
(9, 17, 1, 44.99), -- Board Game
(10, 18, 1, 39.99), -- Car Vacuum
(11, 19, 1, 19.99), -- Windshield Wipers
(12, 3, 1, 199.00); -- Wireless Earbuds

-- 7. Populate Payments
INSERT INTO Payments (order_id, payment_date, amount, payment_method, status) VALUES
(1, '2023-10-01 10:05:00', 1198.99, 'Credit Card', 'Completed'),
(2, '2023-10-02 11:35:00', 69.98, 'PayPal', 'Completed'),
(3, '2023-10-03 09:20:00', 1499.50, 'Credit Card', 'Completed'),
(4, '2023-10-05 14:25:00', 89.99, 'Debit Card', 'Completed'),
(5, '2023-10-06 16:50:00', 139.98, 'Credit Card', 'Pending'),
(6, '2023-10-10 12:05:00', 49.99, 'PayPal', 'Completed'),
(7, '2023-10-12 08:35:00', 29.99, 'Credit Card', 'Refunded'),
(8, '2023-10-15 10:15:00', 59.99, 'Bank Transfer', 'Completed'),
(9, '2023-10-18 13:30:00', 44.99, 'Credit Card', 'Completed'),
(10, '2023-10-20 15:55:00', 39.99, 'Debit Card', 'Completed'),
(11, '2023-10-22 17:05:00', 19.99, 'PayPal', 'Completed'),
(12, '2023-10-25 09:05:00', 199.00, 'Credit Card', 'Pending');

-- 8. Populate Shipping
INSERT INTO Shipping (order_id, shipping_date, delivery_date, carrier, tracking_number, status) VALUES
(1, '2023-10-02 09:00:00', '2023-10-04 15:00:00', 'FedEx', 'TRK123456789', 'Delivered'),
(2, '2023-10-03 10:00:00', '2023-10-06 14:00:00', 'UPS', 'TRK987654321', 'Delivered'),
(3, '2023-10-04 11:00:00', NULL, 'DHL', 'TRK456123789', 'In Transit'),
(6, '2023-10-11 09:30:00', '2023-10-13 16:00:00', 'USPS', 'TRK789123456', 'Delivered'),
(8, '2023-10-16 10:30:00', '2023-10-19 12:00:00', 'FedEx', 'TRK321654987', 'Delivered'),
(9, '2023-10-19 14:00:00', NULL, 'UPS', 'TRK159753468', 'Shipped'),
(10, '2023-10-21 11:00:00', '2023-10-24 13:00:00', 'USPS', 'TRK753159852', 'Delivered');
