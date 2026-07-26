SELECT dept_id, COUNT(*) AS num_employees, AVG(salary) AS avg_salary
FROM employees
WHERE hire_date >= '2019-01-01'
GROUP BY dept_id
HAVING COUNT(*) > 1
ORDER BY avg_salary DESC;
