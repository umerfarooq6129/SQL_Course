-- Between, Like and in operator

1) Retrieve employees whose salary is between 40,000 and 60,000. Use BETWEEN Operators
SELECT * FROM employee3 WHERE salary BETWEEN 40000 AND 60000;



2) Find employees whose email addresses end with gmail.com.
Use LIKE Operators

SELECT * FROM employee3 WHERE email LIKE '%yahoo.com';

3) Retrieve employees who belong to either the 'Finance or Marketing departments Use IN Operator'

SELECT * FROM employee3 WHERE department IN ('Finance', 'IT');