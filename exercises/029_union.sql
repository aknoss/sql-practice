SELECT emp_name AS name FROM employees WHERE dept_id = 1
UNION
SELECT cust_name AS name FROM customers WHERE country = 'Brazil';
