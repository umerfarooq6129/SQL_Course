-- STRING FUNCTIONS

-- View all records from the employee table
SELECT * FROM employee3;

-- Convert the department names to all uppercase letters
SELECT UPPER(department) FROM employee3;

-- Convert the department names to all lowercase letters
SELECT LOWER(department) FROM employee3;

-- Count the number of characters in each department name
SELECT LENGTH(department) FROM employee3;

-- Combine first and last names into a single column with a space between them
SELECT CONCAT(first_name,' ', last_name) AS full_name FROM employee3;

-- Extract the first 4 characters of the first name
SELECT SUBSTRING(first_name, 1, 4) FROM employee3;

-- Remove any leading or trailing spaces from the first name
SELECT TRIM(first_name) FROM employee3;

-- Search for 'HR' and replace it with 'Human Resource' in the department column
SELECT REPLACE(department, 'HR', 'Human Resource') FROM employee3;

-- Get the first 4 letters from category
SELECT LEFT(department, 4) FROM employee3;

-- Get the last 4 letters from category
SELECT RIGHT(department, 4) FROM employee3;