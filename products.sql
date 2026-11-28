

-- INT, BIGINT, VARCHAR(n), CHAR(n), TEXT, DATE, TIME, TIMESTAMP, DECIMAL(p,s), BOOLEAN


CREATE TABLE products (
    id INT,
    name VARCHAR(150),
    price DECIMAL(10,2),
    quantity INT,
    description TEXT,
    created_at TIMESTAMP
);

SELECT * FROM products;

-- CREATE TABLE, ALTER TABLE, ADD COLUMN, DROP COLUMN, TRUNCATE TABLE

CREATE TABLE employees (
    id INT,
    name VARCHAR(100),
    salary DECIMAL(10,2)
);

SELECT * FROM employees;

-- Add Column

ALTER TABLE employees ADD COLUMN email VARCHAR(150);

-- Modify Column

ALTER TABLE employees ALTER COLUMN name TYPE VARCHAR(150);

SELECT * FROM employees;

-- Rename Column

ALTER TABLE employees RENAME COLUMN name TO full_name;


-- Problem Solving

ALTER TABLE employees ADD COLUMN department VARCHAR(150);

ALTER TABLE employees DROP COLUMN email;

SELECT * FROM employees;

SELECT * FROM employees WHERE salary >= 40000;

SELECT * FROM employees WHERE department_id = 2 AND salary >40000;