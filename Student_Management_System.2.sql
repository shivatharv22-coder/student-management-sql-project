CREATE DATABASE student_management;
USE student_management;
CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50),
    age INT,
    course_id INT
);

CREATE TABLE courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(50),
    fees INT
);

CREATE TABLE payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    amount INT,
    payment_date DATE,
    FOREIGN KEY (student_id) REFERENCES students(student_id)
);

INSERT INTO courses (course_name, fees) VALUES
('Python', 10000),
('Data Science', 15000),
('Web Development', 12000);

INSERT INTO students (name, age, course_id) VALUES
('Amit', 20, 1),
('Rahul', 21, 2),
('Sneha', 19, 1),
('Pooja', 22, 3);

INSERT INTO payments (student_id, amount, payment_date) VALUES
(1, 5000, '2025-01-10'),
(2, 15000, '2025-01-12'),
(3, 10000, '2025-01-15');

SELECT * FROM students;
SELECT s.name, c.course_name
FROM students s
JOIN courses c ON s.course_id = c.course_id;

SELECT SUM(amount) AS total_fees_collected
FROM payments;

SELECT name
FROM students
WHERE student_id NOT IN (SELECT student_id FROM payments);

