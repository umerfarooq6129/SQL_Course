-- 1. CASE Function We will categorize products into price ranges: 
-- - Categorizing Based on Conditions
-- Expensive if the price is greater than or equal to 50,000.
-- Moderate if the price is between 10,068 and 49,999.
-- Affordable if the price is less than 10,000.

SELECT * FROM products;

SELECT product_name, price, 
	CASE
		WHEN price>=50000 THEN 'Expensive'
		WHEN price>=10000 AND price<=400000 THEN 'Moderate'
		ELSE 'Affordable'
	END AS product_category
FROM products;


--------------------- Practice -----------------

-- We will classify products based on quantity available:
-- In Stock if quantity is 10 or more.
-- Limited Stock if quantity is between 5 and 9.
-- Out of Stock
-- Soon if quantity is less than 5.

SELECT product_name, category, 
	CASE 
		WHEN quantity>=10 THEN 'IN STOCK'
		WHEN quantity>=5 AND quantity<=9 THEN 'LIMITED STOCK'
		ELSE 'OUT OF STOCK'
	END AS quantity_status
FROM products;
