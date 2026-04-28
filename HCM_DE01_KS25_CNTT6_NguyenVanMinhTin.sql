CREATE DATABASE SalesManagement;
USE SalesManagement;

CREATE TABLE Product (
    product_id VARCHAR(10) PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    manufacturer VARCHAR(100),
    price DECIMAL(12,2),
    stock INT CHECK (stock >= 0)
);

CREATE TABLE Customer (
    customer_id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL,
    email VARCHAR(150),
    phone VARCHAR(20),
    address TEXT
);

CREATE TABLE Orders (
    order_id VARCHAR(10) PRIMARY KEY,
    order_date DATE,
    total_amount DECIMAL(12,2),
    customer_id VARCHAR(10),
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id)
);

CREATE TABLE Order_Detail (
    order_id VARCHAR(10),
    product_id VARCHAR(10),
    quantity INT CHECK (quantity > 0),
    price_at_time DECIMAL(12,2),
    PRIMARY KEY (order_id, product_id),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Product(product_id)
);

ALTER TABLE Orders
ADD note TEXT;

ALTER TABLE Product
CHANGE manufacturer nha_san_xuat VARCHAR(100);

INSERT INTO Product
VALUES ('P01', 'MacBook Air M2', 'Apple', 25000000, 10),
	('P02', 'iPhone 15', 'Apple', 20000000, 15),
	('P03', 'Dell XPS 13', 'Dell', 22000000, 8),
	('P04', 'HP Pavilion', 'HP', 15000000, 12),
	('P05', 'Asus ROG', 'Asus', 30000000, 5);

INSERT INTO Customer 
VALUES ('C01', 'Nguyen Van A', 'a@gmail.com', '0901234567', 'TPHCM'),
	('C02', 'Tran Thi B', 'b@gmail.com', NULL, 'Hanoi'),
	('C03', 'Le Van C', 'c@gmail.com', '0912345678', 'TPHCM'),
	('C04', 'Pham Thi D', 'd@gmail.com', NULL, 'Hue'),
	('C05', 'Hoang Van E', 'e@gmail.com', '0923456789', 'TPHCM');

INSERT INTO Orders 
VALUES ('DH001', '2026-04-01', 45000000, 'C01'),
	('DH002', '2026-04-02', 20000000, 'C03'),
	('DH003', '2026-04-03', 15000000, 'C05'),
	('DH004', '2026-04-04', 22000000, 'C01'),
	('DH005', '2026-04-05', 30000000, 'C03');

INSERT INTO Order_Detail 
VALUES ('DH001', 'P01', 1, 25000000),
	('DH001', 'P02', 1, 20000000),
	('DH002', 'P02', 1, 20000000),
	('DH003', 'P04', 1, 15000000),
	('DH004', 'P03', 1, 22000000);

SET SQL_SAFE_UPDATES = 0;
UPDATE Product
SET price = price * 1.1
WHERE nha_san_xuat = 'Apple';

DELETE FROM Customer
WHERE phone IS NULL;

SELECT * FROM Product
WHERE price BETWEEN 10000000 AND 20000000;

SELECT * FROM Orders
WHERE order_id = 'DH001';

SELECT Orders.order_id, Orders.order_date
FROM Orders
JOIN Customer 
ON Orders.customer_id = Customer.customer_id
WHERE Customer.address = 'TPHCM';

DROP TABLE Order_Detail;
DROP TABLE Orders;