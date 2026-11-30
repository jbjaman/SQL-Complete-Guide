

-- COUNT(), SUM(), AVG(), MIN(), MAX()

-- Aggregate Function হলো এমন SQL Function, যেটি একাধিক Row-এর Data নিয়ে একটি Summary Result তৈরি করে।

SELECT COUNT(*) FROM employees;

SELECT * FROM employees;

-- COUNT(*) Table-এর সব Row গণনা করে, এমনকি কোনো Column-এ NULL থাকলেও।


SELECT COUNT(email) FROM employees;

-- COUNT(email)শুধু যেসব Row-তে Email-এর Value আছে সেগুলো গণনা করে। NULL গণনা করে না।

SELECT COUNT(DISTINCT department_id) FROM employees;

--COUNT(DISTINCT column) এটি Duplicate বাদ দিয়ে Unique Value গণনা করে।

-- SUM() কী করে? একটি Numeric Column-এর সব Value যোগ করে Total বের করে। 

SELECT
    department_id,
    COUNT(*) AS total_employees
FROM employees
GROUP BY department_id
ORDER BY total_employees DESC;

SELECT
    department_id,
    SUM(salary) AS total_salary
FROM employees
GROUP BY department_id
ORDER BY total_salary DESC
LIMIT 1;

SELECT
    department_id,
    AVG(salary) AS average_salary
FROM employees
WHERE salary > 30000
GROUP BY department_id
HAVING AVG(salary) > 40000
ORDER BY average_salary DESC
LIMIT 2;


SELECT *
FROM employees
ORDER BY employee_id ASC
LIMIT 10 OFFSET 10;

SELECT * FROM employees;