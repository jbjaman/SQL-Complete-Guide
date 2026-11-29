

-- COUNT(), SUM(), AVG(), MIN(), MAX()

-- Aggregate Function হলো এমন SQL Function, যেটি একাধিক Row-এর Data নিয়ে একটি Summary Result তৈরি করে।

SELECT COUNT(*) FROM employees;

SELECT * FROM employees;

-- COUNT(*) Table-এর সব Row গণনা করে, এমনকি কোনো Column-এ NULL থাকলেও।

SELECT COUNT(email) FROM employees;

