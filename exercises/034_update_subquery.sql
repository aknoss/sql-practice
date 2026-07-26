UPDATE orders
SET status = 'archived'
WHERE customer_id IN (
    SELECT customer_id FROM customers WHERE country <> 'Brazil'
);
