SELECT c.cust_name, e.emp_name, o.amount, o.order_date
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN employees e ON o.emp_id = e.emp_id
ORDER BY o.order_date;
