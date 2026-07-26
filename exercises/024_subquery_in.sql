SELECT cust_name
FROM customers
WHERE customer_id IN (
    SELECT customer_id FROM orders WHERE amount > 2000
);
