-- Create Database 
CREATE DATABASE Company_2;

-- Create a table (note: 'employee' is misspelled as 'emloyee')
CREATE TABLE emloyee(
	employee_id SERIAL PRIMARY KEY, -- Auto-incrementing unique ID
	name VARCHAR(100) NOT NULL, -- Employee name (required)
	email VARCHAR(100) UNIQUE, -- Email must be unique
	position VARCHAR(50), -- Job role
	salary NUMERIC(10,2) CHECK (salary>0), -- Salary with validation (> 0)
	is_active boolean, -- Active status (true/false)
	joining_date DATE, -- Date employee joined
	timezone timestamp -- Stores date + time (timestamp)
);

-- Rename table to correct spelling
ALTER TABLE emloyee RENAME TO employee;

-- Set default value TRUE for is_active column
ALTER TABLE employee ALTER COLUMN is_active SET DEFAULT TRUE;

-- Set default current date for joining_date
ALTER TABLE employee ALTER COLUMN joining_date SET DEFAULT CURRENT_DATE;

-- Set default current timestamp for timezone column
ALTER TABLE employee ALTER COLUMN timezone SET DEFAULT CURRENT_TIMESTAMP;

-- View all data in table
SELECT * FROM employee;

-- Insert multiple employee records (manually providing values)
INSERT INTO employee(name, email, position, salary, is_active, joining_date)
VALUES
('John Smith', 'john.smith@gmail.com', 'Manager', 75000, TRUE, '2026-01-10'),
('Alice Johnson', 'alice.j@gmail.com', 'Developer', 65000, TRUE, '2026-03-15'),
('Bob Williams', 'bob.w@gmail.com', 'Designer', 55000, FALSE, '2026-11-20'),
('Emma Brown', 'emma.b@gmail.com', 'HR', 50000, TRUE, '2026-07-01'),
('Liam Davis', 'liam.d@gmail.com', 'Developer', 68000, TRUE, '2026-02-18'),
('Olivia Miller', 'olivia.m@gmail.com', 'Tester', 48000, TRUE, '2026-05-25'),
('Noah Wilson', 'noah.w@gmail.com', 'Support', 45000, FALSE, '2026-09-12'),
('Ava Moore', 'ava.m@gmail.com', 'Developer', 70000, TRUE, '2026-06-30'),
('William Taylor', 'will.t@gmail.com', 'Manager', 80000, TRUE, '2026-12-05'),
('Sophia Anderson', 'sophia.a@gmail.com', 'Analyst', 60000, TRUE, '2026-04-22');

-- Update timezone column using joining_date for rows where it is NULL
UPDATE employee
SET timezone = joining_date
WHERE timezone IS NULL;

-- Update timezone again: add random time (0–10 hours) to joining_date
UPDATE employee
SET timezone = joining_date 
    + (random() * INTERVAL '10 hours');

-- Delete employee with ID = 5
DELETE FROM employee WHERE employee_id = 5;

-- Display all records after deletion
SELECT * FROM employee;

-- Update salary to 70000 for all employees whose position contains 'Developer'
UPDATE employee SET salary = '70000' WHERE position LIKE '%Developer';

-- Update position to 'Software Engineer' for employees whose email starts with 'a'
UPDATE employee SET position = 'Software Engineer' WHERE email LIKE 'a%';

-- Remove a column timezone
ALTER TABLE employee DROP COLUMN timezone;

-- Retrive all employees name and their position
SELECT (name,position) FROM employee;

-- Update salary of all employee in the 'software engineering' position by increasing it by 10%
UPDATE employee SET salary = salary+(salary*0.1) WHERE position = 'Software Engineer';

-- Delete all employees who are not active (False)
DELETE FROM employee where is_active = 'false';

-- Rename position into department
ALTER TABLE employee RENAME COLUMN position TO department;

-- Retrive the name of employees who joined after june 2026
SELECT name FROM employee where joining_date > '2026-06-01';

-- insert a new employee
INSERT INTO employee(name, email, department, salary, is_active, joining_date)
	VALUES('Umer','umer@gmail.com', 'Data', '100000', 'true', '2026-07-22');

-- Select data through assending order using employee_id
SELECT * FROM employee ORDER BY employee_id ASC;

-- Delete the entire table (structure + data)
DROP TABLE employee;

-- Delete the whole database
DROP DATABASE company_2;