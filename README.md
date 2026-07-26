# SQL Practice

A small sample database (company: departments, employees, customers, orders)
for practicing core SQL commands: `SELECT`, `WHERE`, `IN`, `LIKE`, `BETWEEN`,
`ORDER BY`, `GROUP BY`, `HAVING`, aggregate functions, `JOIN`, subqueries,
`EXISTS`, `CASE`, `UNION`, window functions, `UPDATE`, `DELETE`, `ALTER TABLE`.

Tested against PostgreSQL. Should work with only minor tweaks on MySQL or
SQLite (noted inline where relevant, e.g. `LIMIT` vs `TOP`).

## Files

| File                       | Purpose                                                                                        |
| -------------------------- | ---------------------------------------------------------------------------------------------- |
| `001_migration_schema.sql` | Creates the tables (`departments`, `employees`, `customers`, `orders`) and their foreign keys. |
| `002_migration_seed.sql`   | Inserts sample data into the tables above.                                                     |
| `exercises/xxx.sql`        | Practice queries. Safe to run as many times as you like.                                       |

## Setup

### 1. Create a database

```bash
sudo -u postgres psql -c "CREATE DATABASE sql_practice;"
```

### 2. Run the migration files

```bash
sudo -u postgres psql -d sql_practice -f 001_migration_schema.sql
sudo -u postgres psql -d sql_practice -f 002_migration_seed.sql
```

### 3. Run the exercises

```bash
sudo -u postgres psql -d sql_practice -f exercises/xxxx.sql
```

This will print the output of the query.

You can also run the exercise from the psql prompt.

```bash
sudo -u postgres psql -d sql_practice
```

```sql
\i 003_exercises_queries.sql
```

## Schema overview

```
departments (dept_id, dept_name, location)
employees   (emp_id, emp_name, dept_id -> departments, salary, hire_date, manager_id -> employees)
customers   (customer_id, cust_name, country)
orders      (order_id, customer_id -> customers, emp_id -> employees, order_date, amount, status)
```

- `employees.manager_id` is a self-reference, useful for practicing self-joins.
- `orders.status` takes values like `completed`, `pending`, `cancelled` — useful
  for `WHERE`, `IN`, and `CASE` practice.
