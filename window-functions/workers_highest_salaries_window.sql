-- Problem: Workers With The Highest Salaries
-- Link: https://platform.stratascratch.com/coding/10353-workers-with-the-highest-salaries
--
-- Prompt summary: Looking for the highest paid who has a title.

-- Solution:
WITH highest_salary AS(
SELECT t.worker_title, rank() OVER(ORDER BY salary DESC) rn 
FROM worker w 
JOIN title t
ON w.worker_id = t.worker_ref_id
)
SELECT worker_title FROM highest_salary
WHERE rn = 1
;

-- Approach: Used a CTE and window function to rank all employees based off of their salary.
-- Then gathered all the titles where the rank was equal to 1.