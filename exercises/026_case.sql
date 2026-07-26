SELECT emp_name, salary,
    CASE
        WHEN salary >= 7000 THEN 'Senior'
        WHEN salary >= 5000 THEN 'Mid'
        ELSE 'Junior'
    END AS level
FROM employees;
