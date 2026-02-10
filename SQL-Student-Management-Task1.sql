
-- CREATE DATABASE student_management;

-- 1. Create Students Table

CREATE TABLE students (
    student_id SERIAL PRIMARY KEY,
    name VARCHAR(50),
    gender CHAR(1),
    age INT,
    grade VARCHAR(2),
    math_score INT,
    science_score INT,
    english_score INT
);


-- 2. Insert Student Records

INSERT INTO students (name, gender, age, grade, math_score, science_score, english_score) VALUES
('Arun', 'M', 18, 'A', 85, 90, 88),
('Divya', 'F', 17, 'A', 92, 89, 91),
('Karthik', 'M', 18, 'B', 78, 80, 75),
('Priya', 'F', 17, 'A', 88, 92, 90),
('Suresh', 'M', 19, 'C', 65, 70, 68),
('Meena', 'F', 18, 'B', 82, 85, 80),
('Ravi', 'M', 17, 'B', 75, 78, 72),
('Anitha', 'F', 18, 'A', 90, 94, 93),
('Vijay', 'M', 19, 'C', 60, 65, 62),
('Nisha', 'F', 17, 'B', 84, 82, 86);


-- 3. SQL ANALYTICAL QUERIES

-- Query 1: Display all student records
SELECT * FROM students;

-- Query 2: Average score in each subject
SELECT
    AVG(math_score) AS avg_math,
    AVG(science_score) AS avg_science,
    AVG(english_score) AS avg_english
FROM students;

-- Query 3: Top performer (highest total score)
SELECT
    student_id,
    name,
    (math_score + science_score + english_score) AS total_score
FROM students
ORDER BY total_score DESC
LIMIT 1;

-- Query 4: Count of students per grade
SELECT
    grade,
    COUNT(*) AS student_count
FROM students
GROUP BY grade;

-- Query 5: Average score by gender
SELECT
    gender,
    AVG(math_score) AS avg_math,
    AVG(science_score) AS avg_science,
    AVG(english_score) AS avg_english
FROM students
GROUP BY gender;

-- Query 6: Students with Math score greater than 80
SELECT
    student_id,
    name,
    math_score
FROM students
WHERE math_score > 80;

-- Query 7: Update a student's grade
UPDATE students
SET grade = 'A'
WHERE student_id = 3;

-- Verify update
SELECT student_id, name, grade
FROM students
WHERE student_id = 3;