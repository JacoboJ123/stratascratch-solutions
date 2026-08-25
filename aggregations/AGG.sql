-- Problem: Drill 2
--
-- Setup
--
CREATE TABLE employees (
    emp_id INTEGER,
    name TEXT,
    department TEXT,
    salary INTEGER,
    hire_date DATE
);

INSERT INTO employees VALUES
(1, 'Ana', 'Engineering', 95000, '2021-03-15'),
(2, 'Ben', 'Engineering', 88000, '2022-06-01'),
(3, 'Cara', 'Engineering', 102000, '2020-01-10'),
(4, 'Dev', 'Sales', 65000, '2021-11-20'),
(5, 'Eli', 'Sales', 71000, '2023-02-14'),
(6, 'Fay', 'Sales', 69000, '2019-08-05'),
(7, 'Gus', 'Marketing', 60000, '2022-09-01'),
(8, 'Hana', 'Marketing', 63000, '2021-04-18'),
(9, 'Ivy', 'Marketing', 58000, '2023-07-30');
--
--
-- Prompt summary: Write a CTE that computes average salary per department. Then select only departments where avg salary is greater than 65000.



-- Solution:
WITH average_salary AS(
  SELECT department, AVG(salary) avg_sal 
  FROMemployees
  GROUP BY department
  )
SELECT *
FROM average_salary
WHERE avg_sal > 65000;

-- Approach: Using a CTE to get the average salary for employess based on their department. Using the results from the CTE to compare to 65000.
--
--
--
-- Solution (2):
SELECT *
FROM (SELECT department, AVG(salary) avg_sal FROM
  employees
  GROUP BY department)
WHERE avg_sal > 65000;

-- Approach: For this solution I used a subquery to see how similar a CTE and subquery are.