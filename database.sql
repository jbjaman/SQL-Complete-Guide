SELECT current_database();


CREATE TABLE students (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE,
    age INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


SELECT * FROM students;

INSERT INTO students (name, email, age)
VALUES
    ('Rahim Ahmed', 'rahim@gmail.com', 22),
    ('Karim Hasan', 'karim@gmail.com', 23),
    ('Sadia Islam', 'sadia@gmail.com', 21),
    ('Nusrat Jahan', 'nusrat@gmail.com', 24),
    ('Tanvir Hossain', 'tanvir@gmail.com', 22);