CREATE DATABASE customer_segmentation_project;

USE customer_segmentation_project;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50),
    join_date DATE
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    order_date DATE,
    quantity INT,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO customers VALUES
(1, 'Amit Sharma', 'Jaipur', '2023-01-10'),
(2, 'Rohit Verma', 'Delhi', '2023-02-15'),
(3, 'Neha Singh', 'Mumbai', '2023-03-05'),
(4, 'Priya Mehta', 'Pune', '2023-04-20'),
(5, 'Karan Gupta', 'Jaipur', '2023-05-11'),
(6, 'Anjali Jain', 'Delhi', '2023-06-18'),
(7, 'Vikas Yadav', 'Mumbai', '2023-07-22'),
(8, 'Simran Kaur', 'Pune', '2023-08-30');
SELECT * FROM customers;

INSERT INTO products VALUES
(101, 'Mobile Phone', 'Electronics', 15000),
(102, 'Laptop', 'Electronics', 55000),
(103, 'Headphones', 'Accessories', 2000),
(104, 'Shoes', 'Fashion', 3000),
(105, 'Watch', 'Fashion', 5000);
SELECT * FROM products;

INSERT INTO orders VALUES
(1001, 1, 102, '2024-01-10', 1, 55000),
(1002, 1, 101, '2024-02-12', 1, 15000),
(1003, 2, 103, '2024-02-15', 2, 4000),
(1004, 2, 104, '2024-03-20', 1, 3000),
(1005, 3, 102, '2024-04-05', 1, 55000),
(1006, 3, 105, '2024-05-10', 2, 10000),
(1007, 4, 103, '2024-06-11', 1, 2000),
(1008, 5, 104, '2024-07-18', 1, 3000),
(1009, 6, 101, '2024-08-25', 1, 15000),
(1010, 6, 105, '2024-09-05', 1, 5000),
(1011, 7, 103, '2024-10-10', 1, 2000),
(1012, 8, 102, '2024-11-15', 1, 55000),
(1013, 8, 101, '2024-12-01', 1, 15000);
SELECT * FROM orders;

SELECT 
    c.customer_id,
    c.customer_name,
    c.city,
    COUNT(o.order_id) AS total_orders,
    SUM(o.total_amount) AS total_spent,
    AVG(o.total_amount) AS average_order_value,
    MAX(o.order_date) AS last_order_date,

    CASE
        WHEN SUM(o.total_amount) >= 60000 THEN 'High Value Customer'
        WHEN SUM(o.total_amount) >= 15000 THEN 'Regular Customer'
        ELSE 'Low Value Customer'
    END AS customer_segment

FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id

GROUP BY 
    c.customer_id,
    c.customer_name,
    c.city

ORDER BY total_spent DESC;
