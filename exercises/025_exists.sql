SELECT e.emp_name
FROM employees e
WHERE EXISTS (
    SELECT 1 FROM orders o WHERE o.emp_id = e.emp_id AND o.status = 'completed'
);
