SELECT dept_id, SUM(salary) AS payroll
FROM employees
GROUP BY dept_id
ORDER BY payroll DESC;
