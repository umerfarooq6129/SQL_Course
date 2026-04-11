--Find employees where the email column in NULL (if applicable).

SELECT * FROM employee3 WHERE email IS NULL;

-- List employees sorted by salary in DESCENDING order.

SELECT * FROM employee3 ORDER BY salary;
SELECT * FROM employee3 ORDER BY salary DESC;
SELECT * FROM employee3 ORDER BY salary ASC;

-- Retrieve the top 5 highest paid. emoloyees..

SELECT * FROM employee3 ORDER BY salary DESC LIMIT 5;

-- Retrieve List of unique department - we use DISTINCT for unique

SELECT DISTINCT department FROM employee3; 