-- Problem: Average Salaries
-- Link: https://platform.stratascratch.com/coding/9917-average-salaries?code_type=3
--
-- Prompt summary: Output the  department, first name, and salary as well as the average salary of that department.

-- Solution:
WITH  dept_sal_avg AS(
    SELECT department, first_name, salary, 
    avg(salary) OVER(PARTITION BY department) avg_sal FROM employee
)
SELECT *
FROM dept_sal_avg;

-- Approach: Using a CTE to gather our required information. 
-- Along with a window function to get the average salary from each department while keeping all rows intact.