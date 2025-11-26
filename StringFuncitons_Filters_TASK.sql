CREATE DATABASE OrdersDB;
USE OrdersDB;

CREATE TABLE Orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100),
    quantity INT,
    price DECIMAL(10,2),
    event_name VARCHAR(100),
    event_date DATE
);

INSERT INTO Orders (product_name, quantity, price, event_name, event_date) VALUES
('Apple', 3, 150.00, 'New Year Sale', '2025-01-01'),
('Banana', 1, 50.00, 'Discount Offer', '2025-01-15'),
('Avocado', 5, 300.00, 'Mega Event', '2025-01-20'),
('Grapes', 4, 200.00, 'Festival Sale', '2025-02-01'),
('Apricot', 2, 450.00, 'Flash Deal', '2025-02-10');

-- Select all orders where quantity > 2
SELECT * FROM Orders WHERE quantity > 2;

-- Select orders where price is between 100 and 500
SELECT * FROM Orders WHERE price BETWEEN 100 AND 500;

-- Fetch orders where product_name starts with 'A'
SELECT * FROM Orders WHERE product_name LIKE 'A%';

-- Fetch orders sorted by quantity in descending order
SELECT * FROM Orders ORDER BY quantity DESC;

-- Use CONCAT to combine event_name and event_date
SELECT CONCAT(event_name, ' - ', event_date) AS Event_Details FROM Orders;
