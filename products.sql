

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

SELECT * FROM employees WHERE department_id = 2 OR department_id = 3;

SELECT * FROM employees WHERE department_id = 2 OR salary > 40000;

SELECT * FROM employees WHERE (department_id = 2 OR department_id = 3) AND salary > 40000;

SELECT * FROM employees WHERE department_id != 2;

SELECT * FROM employees WHERE department_id IN (1,3,5);

SELECT * FROM employees WHERE salary BETWEEN 35000 AND 60000;

SELECT * FROM employees WHERE first_name LIKE 'H%';

SELECT * FROM employees WHERE email IS NULL;

CREATE TABLE combined (
    id INT,
    name VARCHAR(50),
    department_id INT,
    salary DECIMAL(10,2),
    status TEXT,
    email TEXT
)

SELECT * FROM combined;

INSERT INTO combined VALUES (1,	'Rahim',	2,	50000,	'active',	'rahim@gmail.com'),(2,	'Karim'	,1	,35000,	'active',	NULL), (3,	'Hasan'	,3	,60000,	'active',	'hasan@gmail.com'), (4,	'Sakib'	,2	,30000,	'inactive',	NULL),(5,	'Nabil'	,3	,45000,	'active',	'nabil@gmail.com'),(6,	'Fahim'	,1	,25000,	'inactive',	NULL),
(7,	'Hridoy',	5,	55000,	'active',	'hridoy@gmail.com'),(8,	'Rafi'	,5,	40000	,'active'	,NULL);