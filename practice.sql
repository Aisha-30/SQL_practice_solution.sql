
-- 1. Create a table for student records
CREATE TABLE students (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    branch VARCHAR(20),
    marks INT,
    city VARCHAR(30)
);

-- 2. Insert sample data
INSERT INTO students (id, name, branch, marks, city) VALUES
(1, 'Aishwarya', 'CSE', 85, 'Bhubaneswar'),
(2, 'Rohan', 'ECE', 78, 'Cuttack'),
(3, 'Sara', 'CSE', 92, 'Bhubaneswar'),
(4, 'Karan', 'EEE', 67, 'Puri'),
(5, 'Neha', 'CSE', 88, 'Sambalpur');

-- 3. Retrieve all student records
SELECT * FROM students;

-- 4. Find students with marks greater than 80
SELECT name, marks
FROM students
WHERE marks > 80;

-- 5. Retrieve CSE students sorted by marks (high to low)
SELECT name, marks
FROM students
WHERE branch = 'CSE'
ORDER BY marks DESC;

-- 6. Count number of students in each branch
SELECT branch, COUNT(*) AS total_students
FROM students
GROUP BY branch;

-- 7. Find the student with highest marks
SELECT name, marks
FROM students
ORDER BY marks DESC
LIMIT 1;

-- 8. Find students from a specific city
SELECT name, city
FROM students
WHERE city = 'Bhubaneswar';

