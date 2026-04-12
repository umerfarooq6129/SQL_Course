-- windows functions

SELECT 
    first_name, 
    last_name, 
    salary,
    -- Step 1: Calculate the total (Salary + Bonus) row-wise
    (salary + 5000) AS total_compensation, 
    
    -- Step 2: Rank them to see who is the top earner
    RANK() OVER(ORDER BY (salary + 5000) DESC) AS earner_rank
FROM employee3;
