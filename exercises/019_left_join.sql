SELECT e.emp_name, o.order_id, o.amount
FROM employees e
LEFT JOIN orders o ON e.emp_id = o.emp_id;
