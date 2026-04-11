CREATE TABLE employee3(
	employee_id INT PRIMARY KEY,
	first_name VARCHAR(20) NOT NULL,
	last_name VARCHAR (20) NOT NULL,
	email VARCHAR(50),
	department VARCHAR(28),
	salary NUMERIC(10,2),
	joining_date DATE,
	age INT
);

SELECT * FROM employee3;

COPY
employee3 (employee_id, first_name, last_name, email, department, salary, joining_date, age)
FROM 'D:\work\Data Analyst\MySQL\SQL ALL PRACTICE FILES-2\All Excel Practice Files\employee_data.csv'
DELIMITER ','
CSV HEADER;