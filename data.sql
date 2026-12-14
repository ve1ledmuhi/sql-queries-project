-- Sample data (made-up names)
INSERT INTO students (student_id, name, city) VALUES
(1, 'Ali', 'Karachi'),
(2, 'Sara', 'Lahore'),
(3, 'Hamza', 'Karachi'),
(4, 'Ayesha', 'Islamabad'),
(5, 'Bilal', 'Lahore'),
(6, 'Zainab', 'Karachi');

INSERT INTO teachers (teacher_id, name) VALUES
(1, 'Mr. Ahmed'),
(2, 'Ms. Fatima'),
(3, 'Mr. Usman'),
(4, 'Ms. Hina');

INSERT INTO courses (course_id, title, credits, teacher_id) VALUES
(101, 'Databases', 3, 1),
(102, 'Programming', 4, 2),
(103, 'Mathematics', 3, 3),
(104, 'English', 2, 2);

INSERT INTO enrollments (student_id, course_id, marks) VALUES
(1, 101, 85),
(1, 102, 78),
(2, 101, 92),
(2, 103, 88),
(3, 102, 65),
(3, 103, 55),
(4, 101, 74),
(4, 102, 95),
(5, 103, 45);
