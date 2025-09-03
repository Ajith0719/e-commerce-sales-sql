CREATE DATABASE project_1;
USE project_1;

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    customer_city VARCHAR(50),
    customer_state VARCHAR(50)
);

INSERT INTO Customers VALUES
(1, 'Alice Johnson', 'Singapore', 'Singapore'),
(2, 'Brian Lee', 'Kuala Lumpur', 'Malaysia'),
(3, 'Chris Tan', 'Bangkok', 'Thailand'),
(4, 'Diana Lim', 'Singapore', 'Singapore'),
(5, 'Ethan Wong', 'Jakarta', 'Indonesia'),
(6, 'Fiona Chan', 'Ho Chi Minh City', 'Vietnam'),
(7, 'George Kim', 'Seoul', 'South Korea'),
(8, 'Hannah Smith', 'Melbourne', 'Australia'),
(9, 'Ian Brown', 'London', 'UK'),
(10, 'Julia Roberts', 'New York', 'USA'),
(11, 'Kevin Patel', 'Mumbai', 'India'),
(12, 'Laura Garcia', 'Barcelona', 'Spain'),
(13, 'Mike Johnson', 'Toronto', 'Canada'),
(14, 'Nina Lee', 'Singapore', 'Singapore'),
(15, 'Oscar White', 'Sydney', 'Australia');

CREATE TABLE Sellers (
    seller_id INT PRIMARY KEY,
    seller_name VARCHAR(50),
    seller_city VARCHAR(50),
    seller_state VARCHAR(50)
);

INSERT INTO Sellers VALUES
(1, 'TechWorld', 'Singapore', 'Singapore'),
(2, 'HomeNeeds', 'Kuala Lumpur', 'Malaysia'),
(3, 'FashionHub', 'Bangkok', 'Thailand'),
(4, 'GadgetPro', 'Seoul', 'South Korea'),
(5, 'StyleStore', 'New York', 'USA'),
(6, 'KitchenKing', 'Mumbai', 'India'),
(7, 'SportGear', 'Toronto', 'Canada'),
(8, 'OfficeSupplies', 'Melbourne', 'Australia'),
(9, 'SmartHome', 'Barcelona', 'Spain'),
(10, 'FashionX', 'Jakarta', 'Indonesia'),
(11, 'ElectroShop', 'Singapore', 'Singapore'),
(12, 'ToyWorld', 'London', 'UK'),
(13, 'PetPalace', 'Singapore', 'Singapore'),
(14, 'BookBarn', 'New York', 'USA'),
(15, 'BeautyCorner', 'Sydney', 'Australia');

CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    product_category VARCHAR(50),
    product_price DECIMAL(10,2)
);

INSERT INTO Products VALUES
(1, 'Smartphone', 'Electronics', 500.00),
(2, 'Laptop', 'Electronics', 1200.00),
(3, 'Coffee Maker', 'Home Appliances', 150.00),
(4, 'T-Shirt', 'Fashion', 25.00),
(5, 'Shoes', 'Fashion', 80.00),
(6, 'Blender', 'Home Appliances', 60.00),
(7, 'Headphones', 'Electronics', 100.00),
(8, 'Backpack', 'Fashion', 50.00),
(9, 'Smartwatch', 'Electronics', 200.00),
(10, 'Desk Lamp', 'Home Appliances', 35.00),
(11, 'Sofa', 'Furniture', 800.00),
(12, 'Chair', 'Furniture', 120.00),
(13, 'Jeans', 'Fashion', 60.00),
(14, 'Microwave', 'Home Appliances', 250.00),
(15, 'Camera', 'Electronics', 700.00);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    seller_id INT,
    order_date DATE,
    delivery_date DATE,
    order_status VARCHAR(20),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (seller_id) REFERENCES Sellers(seller_id)
);

INSERT INTO Orders VALUES
(1, 1, 1, '2025-08-01', '2025-08-05', 'Delivered'),
(2, 2, 2, '2025-08-02', '2025-08-08', 'Delivered'),
(3, 3, 3, '2025-08-03', '2025-08-06', 'Cancelled'),
(4, 4, 1, '2025-08-04', '2025-08-10', 'Delivered'),
(5, 5, 2, '2025-08-05', '2025-08-09', 'Delivered'),
(6, 6, 4, '2025-08-06', '2025-08-11', 'Delivered'),
(7, 7, 5, '2025-08-07', '2025-08-13', 'Delivered'),
(8, 8, 6, '2025-08-08', '2025-08-14', 'Cancelled'),
(9, 9, 7, '2025-08-09', '2025-08-12', 'Delivered'),
(10, 10, 8, '2025-08-10', '2025-08-16', 'Delivered'),
(11, 11, 9, '2025-08-11', '2025-08-15', 'Delivered'),
(12, 12, 10, '2025-08-12', '2025-08-18', 'Delivered'),
(13, 13, 11, '2025-08-13', '2025-08-17', 'Delivered'),
(14, 14, 12, '2025-08-14', '2025-08-19', 'Cancelled'),
(15, 15, 13, '2025-08-15', '2025-08-20', 'Delivered');

CREATE TABLE Order_Items (
    order_item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

INSERT INTO Order_Items VALUES
(1, 1, 1, 1),
(2, 1, 4, 2),
(3, 2, 2, 1),
(4, 3, 5, 1),
(5, 4, 3, 1),
(6, 5, 1, 1),
(7, 6, 7, 1),
(8, 7, 8, 2),
(9, 8, 6, 1),
(10, 9, 9, 1),
(11, 10, 10, 1),
(12, 11, 11, 1),
(13, 12, 12, 2),
(14, 13, 13, 1),
(15, 14, 14, 1);

CREATE TABLE Payments (
    payment_id INT PRIMARY KEY,
    order_id INT,
    payment_type VARCHAR(20),
    payment_amount DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);

INSERT INTO Payments VALUES
(1, 1, 'Credit Card', 550.00),
(2, 2, 'PayPal', 1200.00),
(3, 3, 'Credit Card', 80.00),
(4, 4, 'Debit Card', 150.00),
(5, 5, 'Credit Card', 500.00),
(6, 6, 'PayPal', 100.00),
(7, 7, 'Credit Card', 100.00),
(8, 8, 'Debit Card', 60.00),
(9, 9, 'Credit Card', 200.00),
(10, 10, 'PayPal', 35.00),
(11, 11, 'Credit Card', 800.00),
(12, 12, 'Debit Card', 240.00),
(13, 13, 'Credit Card', 60.00),
(14, 14, 'PayPal', 250.00),
(15, 15, 'Credit Card', 700.00);

SHOW TABLES;

SELECT * FROM Customers;
SELECT * FROM Order_Items;
SELECT * FROM Orders;
SELECT * FROM Payments;
SELECT * FROM Products;
SELECT * FROM Sellers;

-- 1. List all orders placed by customers from Singapore state.
SELECT
	o.order_id,
    o.customer_id,
    c.customer_name,
    c.customer_state
FROM orders AS o
INNER JOIN customers AS c
ON c.customer_id = o.customer_id
WHERE c.customer_state = 'Singapore';


-- 2. Find orders where total payment amount is between $100 and $500:
SELECT
	order_id,
    payment_amount
FROM Payments
WHERE payment_amount > 100 AND payment_amount < 500;

-- 3. Show all orders that are either “Cancelled” or have payment type “PayPal”.
SELECT * FROM Customers;
SELECT * FROM Order_Items;
SELECT * FROM Orders;
SELECT * FROM Payments;
SELECT * FROM Products;
SELECT * FROM Sellers;

SELECT
	o.order_id,
    o.order_status,
    pa.payment_type
FROM Orders AS o
INNER JOIN Payments AS pa
ON pa.order_id = o.order_id
WHERE o.order_status = 'Cancelled' OR pa.payment_type = 'PayPal';

-- 4. Retrieve product names that contain the word “Smart”.
SELECT * FROM Customers;
SELECT * FROM Order_Items;
SELECT * FROM Orders;
SELECT * FROM Payments;
SELECT * FROM Products;
SELECT * FROM Sellers;

SELECT
	product_id,
    product_name
FROM Products
WHERE product_name LIKE '%Smart%';

-- 5. Show the total revenue generated by each product category.
SELECT * FROM Customers;
SELECT * FROM Order_Items;
SELECT * FROM Orders;
SELECT * FROM Payments;
SELECT * FROM Products;
SELECT * FROM Sellers;

SELECT
	product_category,
    SUM( (quantity*product_price)) AS total_revenue
FROM(
SELECT
	p.product_id,
    p.product_category,
    COALESCE(oi.quantity,0) AS quantity,
    p.product_price
FROM Products AS p
LEFT JOIN order_items AS oi
ON oi.product_id = p.product_id) AS t
GROUP BY product_category;

-- 6. Find the average order value per customer.
SELECT * FROM Customers;
SELECT * FROM Order_Items;
SELECT * FROM Orders;
SELECT * FROM Payments;
SELECT * FROM Products;
SELECT * FROM Sellers;

SELECT
	customer_id,
    customer_name,
    ROUND(AVG((quantity*product_price)),0) AS avg_value
FROM(
SELECT
	o.customer_id,
    c.customer_name,
    COALESCE(oi.quantity,0) AS quantity,
    COALESCE(oi.order_id,0) AS order_id,
    COALESCE(p.product_price,0) AS product_price 
FROM Customers AS c
LEFT JOIN Orders AS o ON o.customer_id = c.customer_id
LEFT JOIN Order_Items AS oi ON oi.order_id = o.order_id
LEFT JOIN Products AS p ON p.product_id = oi.product_id) AS t
GROUP BY customer_id, customer_name;

    
USE project_1;

-- 7. Rank customers by total revenue and show the top 5.
SELECT * FROM Customers;
SELECT * FROM Order_Items;
SELECT * FROM Orders;
SELECT * FROM Payments;
SELECT * FROM Products;
SELECT * FROM Sellers;

SELECT
	customer_name,
    SUM(quantity*price) AS revenue,
    RANK()OVER(ORDER BY SUM(quantity*price) DESC) AS cust_rank
FROM
(
SELECT
	c.customer_id AS id,
    c.customer_name AS customer_name,
    o.order_id AS order_id,
    oi.quantity AS quantity,
    pr.product_price AS price
FROM Customers AS c
INNER JOIN Orders AS o ON o.customer_id = c.customer_id
INNER JOIN Order_Items AS oi ON oi.order_id = o.order_id
INNER JOIN Products AS pr ON pr.product_id = oi.product_id) AS t
GROUP BY customer_name
LIMIT 5;

-- 8. Find customers whose total purchase is greater than the average purchase across all customers.
SELECT * FROM Customers;
SELECT * FROM Order_Items;
SELECT * FROM Orders;
SELECT * FROM Payments;
SELECT * FROM Products;
SELECT * FROM Sellers;


WITH CTE_REVENUE AS
(
SELECT
	customer_id,
    customer_name,
    SUM(quantity*price) AS total_revenue
FROM
(
SELECT
	c.customer_id AS customer_id,
    c.customer_name AS customer_name,
    o.order_id AS order_id,
    oi.quantity AS quantity,
    pr.product_price AS price
FROM customers AS c
INNER JOIN orders AS o ON c.customer_id = o.customer_id
INNER JOIN order_items AS oi ON oi.order_id = o.order_id
INNER JOIN Products aS pr ON pr.product_id = oi.product_id) AS t
GROUP BY customer_id, customer_name
)
(SELECT
	customer_id,
    customer_name,
    AVG(total_revenue) AS avg_revenue
FROM CTE_REVENUE
WHERE total_revenue > (SELECT AVG(total_revenue) FROM CTE_REVENUE)
GROUP BY customer_id, customer_name
);


-- 9. List orders with delivery time longer than 7 days.
SELECT * FROM Customers;
SELECT * FROM Order_Items;
SELECT * FROM Orders;
SELECT * FROM Payments;
SELECT * FROM Products;
SELECT * FROM Sellers;

SELECT
	order_id,
    order_date,
    delivery_date,
    DATEDIFF(delivery_date,order_date) AS days_for_delivery
FROM Orders
WHERE DATEDIFF(delivery_date,order_date) > 7;



-- 10. Show payment type distribution as a percentage of total payments.
SELECT * FROM Customers;
SELECT * FROM Order_Items;
SELECT * FROM Orders;
SELECT * FROM Payments;
SELECT * FROM Products;
SELECT * FROM Sellers;

SELECT
	payment_type,
    CONCAT(ROUND((payment_type_count/total_payments)*100,0),'','%') AS percent
FROM
(
SELECT
	payment_type,
	COUNT(payment_type)OVER(PARTITION BY payment_type) AS payment_type_count,
    COUNT(*) OVER() AS total_payments
FROM Payments) AS t
GROUP BY payment_type;

SELECT
    payment_type,
    CONCAT(ROUND((payment_type_count / total_payments) * 100, 0), '%') AS percent
FROM (
    SELECT
        payment_type,
        COUNT(*) OVER(PARTITION BY payment_type) AS payment_type_count,
        COUNT(*) OVER() AS total_payments
    FROM Payments
) AS t
GROUP BY payment_type, payment_type_count, total_payments;

-- 11. Identify customers who have placed more than one order.
SELECT * FROM Customers;
SELECT * FROM Order_Items;
SELECT * FROM Orders;
SELECT * FROM Payments;
SELECT * FROM Products;
SELECT * FROM Sellers;

SELECT
	c.customer_id,
    c.customer_name,
    COUNT(order_id) AS number_of_orders
FROM customers AS c
INNER JOIN Orders AS o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING number_of_orders>1;



-- 12. Create a view that shows customer name, total spent, and number of orders.
SELECT * FROM Customers;
SELECT * FROM Order_Items;
SELECT * FROM Orders;
SELECT * FROM Payments;
SELECT * FROM Products;
SELECT * FROM Sellers;

CREATE OR REPLACE VIEW v_customer_name AS
(
SELECT
	c.customer_name,
    SUM(pa.payment_amount) AS total_spent,
    COUNT(o.order_id) AS number_of_orders
FROM Customers AS c 
INNER JOIN Orders AS o ON c.customer_id = o.customer_id
INNER JOIN Payments AS pa ON pa.order_id = o.order_id 
GROUP BY c.customer_name
);


-- 13. Using a CTE, calculate the top-selling product per category.
SELECT * FROM Customers;
SELECT * FROM Order_Items;
SELECT * FROM Orders;
SELECT * FROM Payments;
SELECT * FROM Products;
SELECT * FROM Sellers;

WITH CTE_top_sales AS
(
SELECT
    pr.product_category,
    pr.product_name,
    SUM(pr.product_price*oi.quantity) AS sales
FROM order_items AS oi
LEFT JOIN Products AS pr
ON oi.product_id = pr.product_id
GROUP BY pr.product_category,pr.product_name),
CTE_Rank_sales AS
(
SELECT
	product_category,
    product_name,
    sales,
    RANK()OVER(PARTITION BY product_category ORDER BY sales DESC) AS rank_sales
FROM CTE_top_sales
)
SELECT
	product_category,
    product_name,
	sales AS top_sales
FROM CTE_Rank_sales
WHERE rank_sales = 1;



-- 14. Find the orders where the payment amount does not match the sum of order items.
SELECT * FROM Customers;
SELECT * FROM Order_Items;
SELECT * FROM Orders;
SELECT * FROM Payments;
SELECT * FROM Products;
SELECT * FROM Sellers;

SELECT
	oi.order_id,
	pa.payment_amount as payment_amount,
    SUM(oi.quantity * pr.product_price) AS order_item_cost
FROM order_items AS oi
LEFT JOIN payments AS pa ON oi.order_id = pa.order_id
LEFT JOIN products AS pr ON pr.product_id = oi.product_id
GROUP BY oi.order_id,pa.payment_amount
HAVING pa.payment_amount != SUM(oi.quantity*pr.product_price);




-- 15. Show for each seller the number of delivered and cancelled orders, and the percentage of cancelled orders.
SELECT * FROM Customers;
SELECT * FROM Order_Items;
SELECT * FROM Orders;
SELECT * FROM Payments;
SELECT * FROM Products;
SELECT * FROM Sellers;

WITH CTE_order_status AS
(
SELECT
	s.seller_id,
    s.seller_name,
    SUM(CASE WHEN order_status = 'Delivered' THEN 1 ELSE 0 END) AS delivered_orders,
    SUM(CASE WHEN order_status = 'Cancelled' THEN 1 ELSE 0 END) AS cancelled_orders,
    COUNT(o.order_id) AS total_orders
FROM Sellers AS s
LEFT JOIN Orders AS o
ON s.seller_id = o.seller_id
GROUP BY s.seller_id,s.seller_name)
(SELECT
	seller_id,
    seller_name,
    delivered_orders,
    cancelled_orders,
    total_orders,
    ROUND((cancelled_orders/total_orders),0)*100 AS cancelled_percent
FROM CTE_order_status);

    

	


