SELECT * FROM employee3;

-- Operators

SELECT first_name, salary, (salary*0.10) AS bonus FROM employee3;

-- Calculate new Salaries
SELECT first_name, salary, 
(salary*12) AS anaual_salary, (salary*0.5) AS increment_salary, salary+(salary*0.5) AS new_salary
FROM employee3;

-- Comparision operators
-- age greater then 41
SELECT first_name, department, age FROM employee3 WHERE age > 41;

-- age not equal to 40
SELECT * FROM employee3 WHERE age <> 40;

-- logical operators
SELECT * FROM employee3 WHERE salary > 70000 AND age > 50;

SELECT * FROM employee3 WHERE salary > 70000 OR age > 50;
