

DROP TABLE students;

CREATE TABLE students (
    id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150),
    age INT,
    department VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

SELECT * FROM students;

-- Tasks

INSERT INTO students VALUES (1, 'Jbj Zeehad', 'jbj@mail.com', 18, 'CSE'), (2, 'Mr. Rahim', 'rahim@mail.com', 19, 'CSE'), (3, 'Mr. Kamal', 'kamal@mail.com', 20, 'EEE'), (4, 'Hasan Ali', 'hasan@mail.com', 21, 'CIVIL'), (5, 'Mr. Jamal', 'Jamal@mail.com', 22, 'TEX');

SELECT * FROM students;

SELECT name , email FROM students;

SELECT * FROM students WHERE id = 3;

UPDATE students SET department = 'MPE' WHERE id = 2;

UPDATE students SET age = 23 WHERE id = 4;

DELETE FROM students WHERE id = 5;

SELECT * FROM students ORDER BY age ASC;