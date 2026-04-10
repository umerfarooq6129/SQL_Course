-- We are creatng this new table with using integer data type for empoyee_id

CREATE TABLE employee2(
	employee_id INT PRIMARY KEY,
	name VARCHAR(100) NOT NULL,
	position VARCHAR(50),
	department VARCHAR(50),
	hire_date DATE,
	salary NUMERIC(10,2)
)

SELECT * FROM employee2

INSERT INTO employee2(employee_id, name, position, department, hire_date, salary)
	VALUES('101', 'Umer', 'Junior', 'Data Analyst', '2026-03-22', '100000.00'),
			('102', 'Farooq', 'Mid-Level', 'Software Engineer', '2026-03-23', '50000.00'),
			('103', 'Zubair', 'Senior', 'SQA', '2026-03-23', '80000.00');


-- For deleting ROW
DELETE FROM employee2 WHERE employee_id = '103'

-- For deleting Column
ALTER TABLE employee_2 DROP COLUMN salary;
