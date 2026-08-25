-- Problem: [Replace with the actual problem title]
-- Link: https://platform.stratascratch.com/coding/[problem-id]
--
-- Prompt summary: [1-2 sentence summary of what the problem asks,
-- in your own words]

-- Your query goes here:
SELECT
    e.employee_id,
    e.employee_name,
    d.department_name
FROM employees e
JOIN departments d
    ON e.department_id = d.department_id;

-- Approach: [1-2 lines on how you thought through it, e.g.
-- "Joined employees to departments on department_id to pull in
-- the department name for each employee."]
