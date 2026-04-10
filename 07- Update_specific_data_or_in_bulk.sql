SELECT * FROM employee

UPDATE employee SET department ='Flutter' WHERE employee_id = 1;

-- if you want specific data to update in bulk like (fix salry of each employe whose position is junior)

UPDATE employee SET salary ='70000' WHERE name LIKE '%Umer';