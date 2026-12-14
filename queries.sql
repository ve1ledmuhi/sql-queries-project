-- ===== A. JOINS =====

-- Q1: Each student with their courses and marks (INNER JOIN)
SELECT s.name AS student, c.title AS course, e.marks
FROM enrollments e
INNER JOIN students s ON s.student_id = e.student_id
INNER JOIN courses c ON c.course_id = e.course_id
ORDER BY s.name, c.title;

-- Q2: Each course with its teacher (INNER JOIN)
SELECT c.title AS course, t.name AS teacher
FROM courses c
INNER JOIN teachers t ON t.teacher_id = c.teacher_id
ORDER BY c.course_id;

-- Q3: Students who have no course (LEFT JOIN)
SELECT s.name AS student
FROM students s
LEFT JOIN enrollments e ON e.student_id = s.student_id
WHERE e.student_id IS NULL;

-- Q4: All teachers, including those with no course (LEFT JOIN)
SELECT t.name AS teacher, c.title AS course
FROM teachers t
LEFT JOIN courses c ON c.teacher_id = t.teacher_id
ORDER BY t.teacher_id, c.course_id;

-- Q5: Pairs of students from the same city (SELF JOIN)
SELECT a.name AS first_student, b.name AS second_student, a.city
FROM students a
INNER JOIN students b ON a.city = b.city AND a.student_id < b.student_id
ORDER BY a.city, a.name, b.name;

-- ===== B. SUBQUERIES =====

-- Q6: Results above the overall average mark
SELECT s.name AS student, c.title AS course, e.marks
FROM enrollments e
JOIN students s ON s.student_id = e.student_id
JOIN courses c ON c.course_id = e.course_id
WHERE e.marks > (SELECT AVG(marks) FROM enrollments)
ORDER BY e.marks DESC;

-- Q7: Students enrolled in Databases (IN)
SELECT name AS student
FROM students
WHERE student_id IN (
    SELECT student_id FROM enrollments
    WHERE course_id = (SELECT course_id FROM courses WHERE title = 'Databases')
)
ORDER BY name;

-- Q8: Courses with no students (NOT EXISTS)
SELECT c.title AS course
FROM courses c
WHERE NOT EXISTS (SELECT 1 FROM enrollments e WHERE e.course_id = c.course_id);

-- Q9: Top student in each course (correlated subquery)
SELECT c.title AS course, s.name AS student, e.marks
FROM enrollments e
JOIN students s ON s.student_id = e.student_id
JOIN courses c ON c.course_id = e.course_id
WHERE e.marks = (SELECT MAX(e2.marks) FROM enrollments e2 WHERE e2.course_id = e.course_id)
ORDER BY c.course_id;

-- Q10: Second highest mark
SELECT MAX(marks) AS second_highest
FROM enrollments
WHERE marks < (SELECT MAX(marks) FROM enrollments);

-- ===== C. AGGREGATIONS =====

-- Q11: Overall summary (COUNT, AVG, MIN, MAX)
SELECT COUNT(*) AS results, ROUND(AVG(marks), 2) AS average,
       MIN(marks) AS lowest, MAX(marks) AS highest
FROM enrollments;

-- Q12: Number of students and average mark per course (GROUP BY)
SELECT c.title AS course, COUNT(e.student_id) AS students,
       ROUND(AVG(e.marks), 2) AS average
FROM courses c
LEFT JOIN enrollments e ON e.course_id = c.course_id
GROUP BY c.course_id, c.title
ORDER BY c.course_id;

-- Q13: Courses with an average above 75 (HAVING)
SELECT c.title AS course, ROUND(AVG(e.marks), 2) AS average
FROM courses c
JOIN enrollments e ON e.course_id = c.course_id
GROUP BY c.course_id, c.title
HAVING AVG(e.marks) > 75
ORDER BY average DESC;

-- Q14: Total credit hours per student (SUM)
SELECT s.name AS student, COALESCE(SUM(c.credits), 0) AS total_credits
FROM students s
LEFT JOIN enrollments e ON e.student_id = s.student_id
LEFT JOIN courses c ON c.course_id = e.course_id
GROUP BY s.student_id, s.name
ORDER BY total_credits DESC, s.name;

-- Q15: Number of students in each city
SELECT city, COUNT(*) AS students
FROM students
GROUP BY city
ORDER BY students DESC, city;
