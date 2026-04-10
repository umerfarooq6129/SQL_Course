SELECT * FROM employee

UPDATE employee SET department ='Flutter' WHERE employee_id = 1;

-- if you want specific data to update in bulk like (fix salry of each employe whose position is junior)
-- for this we use % sign in start to check from end 

UPDATE employee SET salary = '90000' WHERE position LIKE '%Junior';
