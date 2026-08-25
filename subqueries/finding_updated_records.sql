-- Problem: Average Salaries
-- Link: https://platform.stratascratch.com/coding/9917-average-salaries?code_type=3
--
-- Prompt summary: Retrieve the employees information with the latest salary with no date to go off of.

-- Solution:
SELECT
    id,
    first_name,
    last_name,
    department_id,
    salary
FROM (
    SELECT
        *,
        ROW_NUMBER()
            OVER (PARTITION BY id ORDER BY salary DESC) AS rn
    FROM ms_employee_salary
) AS t
WHERE rn = 1;

-- Approach: Using a subquery to gather our required information. 
-- Along with a window function to give each row a number based on the id we order them by the 
-- salary descending giving us the highest salary with no current date