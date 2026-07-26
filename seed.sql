INSERT INTO departments (dept_id, dept_name, location) VALUES
(1, 'Sales',       'Sao Paulo'),
(2, 'Engineering', 'Belo Horizonte'),
(3, 'Marketing',   'Rio de Janeiro'),
(4, 'HR',          'Sao Paulo');

INSERT INTO employees (emp_id, emp_name, dept_id, salary, hire_date, manager_id) VALUES
(1, 'Ana Souza',     1, 5200.00, '2019-03-15', NULL),
(2, 'Bruno Lima',    1, 4300.00, '2020-06-01', 1),
(3, 'Carla Dias',    2, 7800.00, '2018-01-10', NULL),
(4, 'Diego Alves',   2, 6900.00, '2021-09-23', 3),
(5, 'Elaine Costa',  2, 7100.00, '2022-02-14', 3),
(6, 'Felipe Rocha',  3, 4800.00, '2020-11-05', NULL),
(7, 'Gabriela Melo', 3, 4600.00, '2021-04-18', 6),
(8, 'Hugo Pereira',  4, 3900.00, '2019-07-30', NULL),
(9, 'Isabela Nunes', 1, 5100.00, '2023-01-09', 1),
(10,'Joao Ferreira', 4, 4100.00, '2022-08-20', 8);

INSERT INTO customers (customer_id, cust_name, country) VALUES
(1, 'Tech Solutions',    'Brazil'),
(2, 'Global Traders',    'Brazil'),
(3, 'North Imports',     'USA'),
(4, 'Pacific Goods',     'Portugal'),
(5, 'Silva Comercio',    'Brazil'),
(6, 'EuroMarket',        'Germany');

INSERT INTO orders (order_id, customer_id, emp_id, order_date, amount, status) VALUES
(1,  1, 2, '2023-01-05', 1500.00, 'completed'),
(2,  2, 1, '2023-01-20',  800.00, 'completed'),
(3,  3, 2, '2023-02-11', 2300.00, 'completed'),
(4,  1, 9, '2023-02-15',  450.00, 'cancelled'),
(5,  4, 1, '2023-03-01', 3100.00, 'completed'),
(6,  5, 2, '2023-03-10',  700.00, 'pending'),
(7,  2, 9, '2023-03-22', 1250.00, 'completed'),
(8,  6, 1, '2023-04-02', 4200.00, 'completed'),
(9,  3, 2, '2023-04-18',  950.00, 'pending'),
(10, 5, 9, '2023-05-05', 1800.00, 'completed'),
(11, 1, 1, '2023-05-19',  600.00, 'cancelled'),
(12, 4, 2, '2023-06-07', 2750.00, 'completed');
