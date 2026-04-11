CREATE TABLE class_4a(
	student_id INT PRIMARY KEY,
	student_name VARCHAR(100) NOT NULL,
	course VARCHAR(100)
)

INSERT INTO class_4a(student_id, student_name, course)
	VALUES('1', 'umer', 'science'),
			('2', 'farooq', 'computer'),
			('3', 'khan', 'maths');

SELECT * FROM class_4a

CREATE TABLE class_4b(
	student_id INT PRIMARY KEY,
	student_name VARCHAR(100) NOT NULL,
	course VARCHAR(100)
)

INSERT INTO class_4b(student_id, student_name, course)
	VALUES('1', 'zain', 'science'),
			('2', 'farooq', 'computer'),
			('3', 'bilal', 'maths');


SELECT * FROM class_4b

-- Union - combine results - remove duplicate
SELECT * FROM class_4a UNION SELECT * FROM class_4b;

-- UNION ALL - combine result - keep duplicate
SELECT * FROM class_4a UNION ALL SELECT * FROM class_4b;

-- INTERSECT - return common results in both table
SELECT * FROM class_4a INTERSECT SELECT * FROM class_4b;

-- EXCEPT - return results in the first table not in the second table
SELECT * FROM class_4a EXCEPT SELECT * FROM class_4b;