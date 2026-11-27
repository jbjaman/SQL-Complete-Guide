
-- CREATE DATABASE my_new_database;


-- SELECT, INSERT, UPDATE, DELETE, WHERE, ORDER BY, LIMIT

CREATE TABLE students (
    id INT,
    name VARCHAR(100),
    age INT,
    city VARCHAR(50)
);

SELECT * FROM students;

-- INSERT

INSERT INTO students VALUES (1, 'Jbj Zeehad', 25, 'Dhaka');

-- SELECT

SELECT * FROM students;

-- Selecct specific columns

SELECT name, age FROM students;

-- UPDATE

UPDATE students SET age = 18 WHERE id = 1;

SELECT * FROM students;

-- DELETE

INSERT INTO students VALUES (2, 'RH Hamim', 27, 'Khullna');

DELETE FROM students WHERE id = 1;

-- Problem Solving

-- QA_1. 

INSERT INTO students VALUES 
(1, 'Mr. Rahim', 25, 'Dhaka'), (3, 'Mr. Karim', 26, 'Sylhet'), (4, 'Mr. Abdul', 25, 'Dhaka'), (5, 'Mr. Kamal', 27, 'Khulna');


SELECT * FROM students;

-- QA_2. 

SELECT * FROM students WHERE city = 'Dhaka';

-- QA_3.   

SELECT * FROM students WHERE age > 22;

-- QA_4.     

UPDATE students SET city = 'Chittagong' WHERE id = 4;

SELECT * FROM students;

-- QA_5.

INSERT INTO students VALUES 
(6, 'Mr. Khatun', 19, 'Dhaka')

DELETE FROM students WHERE id = 2;   

