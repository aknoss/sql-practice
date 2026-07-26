SELECT e.emp_name, SUM(o.amount) AS total_sales
FROM employees e
JOIN orders o ON e.emp_id = o.emp_id
WHERE o.status = 'completed'
GROUP BY e.emp_name
ORDER BY total_sales DESC;
