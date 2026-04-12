-- Functions in SQL

CREATE TABLE products (
	product_id SERIAL PRIMARY KEY,
	product_name VARCHAR(106),
	category VARCHAR(50),
	price NUMERIC(10, 2),
	quantity INT,
	added_date DATE,
	discount_rate NUMERIC(5,2)
);

INSERT INTO products (product_name, category, price, quantity, added_date, discount_rate)
	VALUES('Laptop', 'Electronics', 75608.59, 18, '2024-01-15', 18.00),
    ('Smartphone', 'Electronics', 45000.99, 25, '2024-02-20', 5.00),
    ('Headphones', 'Accessories', 1560.75, 50, '2024-03-15', 15.00),
    ('Office Chair', 'Furniture', 5589.00, 20, '2023-12-01', 20.00),
    ('Desk', 'Furniture', 8688.00, 15, '2023-11-20', 12.00),
    ('Monitor', 'Electronics', 12000.06, 8, '2024-01-10', 8.00),
    ('Printer', 'Electronics', 9506.50, 5, '2024-02-01', 7.50),
    ('Mouse', 'Accessories', 756.68, 40, '2024-03-18', 16.68),
    ('Keyboard', 'Accessories', 1258.00, 35, '2024-03-18', 15.00),
    ('Tablet', 'Electronics', 30608.60, 12, '2024-02-28', 5.00);

-- Aggregate Functions

-- Find the total quantity of all products combined
SELECT SUM(quantity) AS Total_Quantity FROM products;

-- Find total quantity specifically for the 'Electronics' category - SUM()
SELECT category, SUM(quantity) AS Total_Quantity FROM products 
WHERE category = 'Electronics' GROUP BY category;

-- Find total quantity broken down by each category - SUM()
SELECT category, SUM(quantity) AS Total_Quantity FROM products 
GROUP BY category;

-- Count the total number of individual product entries - COUNT()
SELECT count(*) AS Total_No_Of_Products FROM products;

-- Find the average price specifically for the 'Furniture' category - AVG()
SELECT category, avg(price) AS avg_price FROM products 
WHERE category='Furniture' GROUP BY category;

-- Find the product with the highest price (using LIMIT) - MAX()
SELECT product_name, category, MAX(price) AS Maximum_price FROM products
GROUP BY product_name, category LIMIT 1;

-- Find the product(s) with the absolute maximum quantity in stock - MAX()
SELECT product_name, category, quantity FROM products
WHERE quantity = (SELECT MAX(quantity) FROM products);

-- Find the product(s) with the absolute lowest price - MIN()
SELECT product_name, category, price AS Minimum_price FROM products
WHERE price = (SELECT MIN(price) FROM products);

SELECT * FROM products;
