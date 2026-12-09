-- Sample data for Retail Sales & Business Analytics
-- Run after schema.sql.

USE retail_analytics;

INSERT INTO customers (customer_id, customer_name, email, city, signup_date) VALUES
(1, 'Aarav Mehta', 'aarav.mehta@example.com', 'Hyderabad', '2025-01-10'),
(2, 'Diya Reddy', 'diya.reddy@example.com', 'Bengaluru', '2025-01-18'),
(3, 'Kabir Shah', 'kabir.shah@example.com', 'Mumbai', '2025-02-02'),
(4, 'Meera Nair', 'meera.nair@example.com', 'Hyderabad', '2025-02-15'),
(5, 'Ishaan Rao', 'ishaan.rao@example.com', 'Chennai', '2025-03-01'),
(6, 'Anaya Kapoor', 'anaya.kapoor@example.com', 'Pune', '2025-03-12'),
(7, 'Reyansh Iyer', 'reyansh.iyer@example.com', 'Bengaluru', '2025-04-05'),
(8, 'Sana Khan', 'sana.khan@example.com', 'Hyderabad', '2025-04-20'),
(9, 'Vivaan Das', 'vivaan.das@example.com', 'Kolkata', '2025-05-08'),
(10, 'Tara Menon', 'tara.menon@example.com', 'Mumbai', '2025-05-22');

INSERT INTO categories (category_id, category_name) VALUES
(1, 'Electronics'),
(2, 'Home & Kitchen'),
(3, 'Fashion'),
(4, 'Books'),
(5, 'Fitness');

INSERT INTO products (product_id, product_name, category_id, unit_price, stock_quantity) VALUES
(101, 'Wireless Headphones', 1, 2499.00, 45),
(102, 'Bluetooth Speaker', 1, 1899.00, 32),
(103, 'Coffee Maker', 2, 3299.00, 18),
(104, 'Insulated Water Bottle', 2, 799.00, 70),
(105, 'Everyday Backpack', 3, 1499.00, 40),
(106, 'Running Shoes', 3, 2799.00, 25),
(107, 'SQL Fundamentals', 4, 599.00, 100),
(108, 'Yoga Mat', 5, 999.00, 55),
(109, 'Smart Watch', 1, 4999.00, 20),
(110, 'Desk Organizer', 2, 649.00, 60);

INSERT INTO orders (order_id, customer_id, order_date, order_status) VALUES
(5001, 1, '2025-06-02', 'Delivered'),
(5002, 2, '2025-06-05', 'Delivered'),
(5003, 3, '2025-06-18', 'Delivered'),
(5004, 1, '2025-07-03', 'Delivered'),
(5005, 4, '2025-07-11', 'Shipped'),
(5006, 5, '2025-07-19', 'Delivered'),
(5007, 6, '2025-08-01', 'Delivered'),
(5008, 2, '2025-08-09', 'Delivered'),
(5009, 7, '2025-08-16', 'Processing'),
(5010, 8, '2025-08-22', 'Delivered'),
(5011, 3, '2025-09-04', 'Delivered'),
(5012, 9, '2025-09-12', 'Cancelled'),
(5013, 10, '2025-09-20', 'Delivered'),
(5014, 4, '2025-10-02', 'Delivered'),
(5015, 1, '2025-10-14', 'Delivered'),
(5016, 6, '2025-10-25', 'Shipped'),
(5017, 7, '2025-11-03', 'Delivered'),
(5018, 8, '2025-11-15', 'Delivered');

INSERT INTO order_items (order_item_id, order_id, product_id, quantity, unit_price) VALUES
(1, 5001, 101, 1, 2499.00), (2, 5001, 107, 1, 599.00),
(3, 5002, 103, 1, 3299.00), (4, 5002, 104, 2, 799.00),
(5, 5003, 106, 1, 2799.00), (6, 5003, 108, 1, 999.00),
(7, 5004, 109, 1, 4999.00), (8, 5004, 102, 1, 1899.00),
(9, 5005, 105, 1, 1499.00), (10, 5005, 107, 2, 599.00),
(11, 5006, 108, 2, 999.00), (12, 5006, 104, 1, 799.00),
(13, 5007, 103, 1, 3299.00), (14, 5007, 110, 2, 649.00),
(15, 5008, 101, 1, 2499.00), (16, 5008, 102, 1, 1899.00),
(17, 5009, 106, 1, 2799.00),
(18, 5010, 104, 3, 799.00), (19, 5010, 107, 1, 599.00),
(20, 5011, 109, 1, 4999.00), (21, 5011, 101, 1, 2499.00),
(22, 5012, 105, 1, 1499.00),
(23, 5013, 103, 1, 3299.00), (24, 5013, 110, 1, 649.00),
(25, 5014, 106, 1, 2799.00), (26, 5014, 108, 1, 999.00),
(27, 5015, 101, 2, 2499.00), (28, 5015, 104, 1, 799.00),
(29, 5016, 109, 1, 4999.00),
(30, 5017, 105, 1, 1499.00), (31, 5017, 107, 1, 599.00),
(32, 5018, 102, 2, 1899.00), (33, 5018, 110, 1, 649.00);

INSERT INTO payments (payment_id, order_id, payment_date, payment_method, payment_status, amount) VALUES
(9001, 5001, '2025-06-02', 'UPI', 'Paid', 3098.00),
(9002, 5002, '2025-06-05', 'Card', 'Paid', 4897.00),
(9003, 5003, '2025-06-18', 'UPI', 'Paid', 3798.00),
(9004, 5004, '2025-07-03', 'Card', 'Paid', 6898.00),
(9005, 5005, '2025-07-11', 'UPI', 'Paid', 2697.00),
(9006, 5006, '2025-07-19', 'Cash on Delivery', 'Paid', 2797.00),
(9007, 5007, '2025-08-01', 'Net Banking', 'Paid', 4597.00),
(9008, 5008, '2025-08-09', 'UPI', 'Paid', 4398.00),
(9009, 5009, NULL, 'Card', 'Pending', 2799.00),
(9010, 5010, '2025-08-22', 'UPI', 'Paid', 2996.00),
(9011, 5011, '2025-09-04', 'Card', 'Paid', 7498.00),
(9012, 5012, NULL, 'UPI', 'Failed', 1499.00),
(9013, 5013, '2025-09-20', 'Cash on Delivery', 'Paid', 3948.00),
(9014, 5014, '2025-10-02', 'UPI', 'Paid', 3798.00),
(9015, 5015, '2025-10-14', 'Card', 'Paid', 5797.00),
(9016, 5016, '2025-10-25', 'Net Banking', 'Paid', 4999.00),
(9017, 5017, '2025-11-03', 'UPI', 'Paid', 2098.00),
(9018, 5018, '2025-11-15', 'Card', 'Paid', 4447.00);
