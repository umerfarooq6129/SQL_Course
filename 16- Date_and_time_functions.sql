-- DATE AND TIME FUNCTIONS

-- Get the current date and time
SELECT CURRENT_TIMESTAMP;

-- Current Date and Time
SELECT NOW() AS Current_Date;

-- Get only the current date
SELECT CURRENT_DATE;

-- Extract specific parts from a date (Year, Month, Day)
SELECT EXTRACT(YEAR FROM added_date) AS Year_Added FROM products;
SELECT EXTRACT(MONTH FROM added_date) AS Month_Added FROM products;

-- Calculate the difference between two dates (Age/Duration)
-- Shows how long ago the product was added compared to today
SELECT product_name, AGE(CURRENT_DATE, added_date) AS Time_Since_Added FROM products;

-- Format a date into a specific display style (e.g., Day-Month-Year)
SELECT TO_CHAR(added_date, 'DD-Mon-YYYY') AS Formatted_Date FROM products;

-- Add or subtract time intervals (Add 30 days to a date)
SELECT added_date, added_date + INTERVAL '30 days' AS Expiry_Date FROM products;

-- Find the day of the week (0 for Sunday, 6 for Saturday)
SELECT product_name, EXTRACT(DOW FROM added_date) AS Day_Of_Week FROM products;
