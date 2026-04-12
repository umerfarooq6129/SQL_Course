CREATE TABLE employee4 (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100),
    salary DECIMAL(10, 2),
    dept_id INT
);

INSERT INTO employee4 (emp_id, first_name, last_name, email, salary, dept_id) VALUES
(1, 'Danielle', 'Johnson', 'd.johnson@gmail.com', 65313.80, 105),
(2, 'Joshua', 'Walker', 'jwalker@yahoo.com', 58827.32, 101),
(3, 'Jill', 'Rhodes', 'jill95@yahoo.com', 57427.31, 105),
(4, 'Patricia', 'Miller', 'pmiller@icloud.com', 45352.74, 102),
(5, 'Robert', 'Johnson', 'r.johnson@icloud.com', 78772.56, 105);

SELECT * FROM employee4;


CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50),
    location VARCHAR(50)
);

INSERT INTO departments (dept_id, dept_name, location) VALUES
(101, 'IT', 'New York'),
(102, 'HR', 'Chicago'),
(103, 'Finance', 'San Francisco'),
(104, 'Marketing', 'Austin'),
(105, 'Operations', 'Denver');

SELECT * FROM departments;

SELECT e.dept_id, e.first_name, e.salary, d.dept_name 
FROM employee4 e 
INNER JOIN departments d 
ON e.dept_id = d.dept_id;


SELECT 
    e.first_name, 
    e.salary, 
    d.dept_name 
FROM employee4 e 
LEFT JOIN departments d 
ON e.dept_id = d.dept_id;

SELECT 
    e.first_name, 
    e.salary, 
    d.dept_name 
FROM employee4 e 
RIGHT JOIN departments d 
ON e.dept_id = d.dept_id;
