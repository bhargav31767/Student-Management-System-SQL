USE StudentManagement;

-- ============================================================
-- STUDENT MANAGEMENT SYSTEM - SQL QUERIES
-- ============================================================


-- ============================================================
-- 1. Display All Students
-- ============================================================

SELECT * FROM Students;


-- ============================================================
-- 2. Display All Courses
-- ============================================================

SELECT * FROM Courses;


-- ============================================================
-- 3. Display All Enrollments
-- ============================================================

SELECT * FROM Enrollments;


-- ============================================================
-- 4. Display Students from Computer Science Department
-- ============================================================

SELECT *
FROM Students
WHERE department = 'Computer Science';


-- ============================================================
-- 5. Display Students Older Than 20 Years
-- ============================================================

SELECT *
FROM Students
WHERE age > 20;


-- ============================================================
-- 6. Display Students Sorted by First Name
-- ============================================================

SELECT *
FROM Students
ORDER BY first_name;


-- ============================================================
-- 7. Display Students with Marks Greater Than 80
-- ============================================================

SELECT
    s.student_id,
    s.first_name,
    s.last_name,
    c.course_name,
    e.marks,
    e.grade
FROM Students s
JOIN Enrollments e
ON s.student_id = e.student_id
JOIN Courses c
ON e.course_id = c.course_id
WHERE e.marks > 80;


-- ============================================================
-- 8. Average Marks
-- ============================================================

SELECT
AVG(marks) AS Average_Marks
FROM Enrollments;


-- ============================================================
-- 9. Highest Marks
-- ============================================================

SELECT
MAX(marks) AS Highest_Marks
FROM Enrollments;


-- ============================================================
-- 10. Lowest Marks
-- ============================================================

SELECT
MIN(marks) AS Lowest_Marks
FROM Enrollments;


-- ============================================================
-- 11. Total Number of Students
-- ============================================================

SELECT
COUNT(*) AS Total_Students
FROM Students;


-- ============================================================
-- 12. Course-wise Student Count
-- ============================================================

SELECT
    c.course_name,
    COUNT(e.student_id) AS Total_Students
FROM Courses c
LEFT JOIN Enrollments e
ON c.course_id = e.course_id
GROUP BY c.course_name;


-- ============================================================
-- 13. Department-wise Student Count
-- ============================================================

SELECT
department,
COUNT(*) AS Total_Students
FROM Students
GROUP BY department;


-- ============================================================
-- 14. Students with Grade A
-- ============================================================

SELECT
    s.first_name,
    c.course_name,
    e.grade
FROM Students s
JOIN Enrollments e
ON s.student_id = e.student_id
JOIN Courses c
ON c.course_id = e.course_id
WHERE e.grade = 'A';


-- ============================================================
-- 15. Update Student Marks
-- ============================================================

UPDATE Enrollments
SET marks = 98
WHERE student_id = 1;


-- ============================================================
-- 16. Delete a Student
-- ============================================================

DELETE FROM Students
WHERE student_id = 5;


-- ============================================================
-- 17. View Student Report
-- ============================================================

CREATE VIEW StudentReport AS

SELECT
    s.student_id,
    s.first_name,
    s.last_name,
    s.department,
    c.course_name,
    e.marks,
    e.grade
FROM Students s
JOIN Enrollments e
ON s.student_id = e.student_id
JOIN Courses c
ON c.course_id = e.course_id;


-- ============================================================
-- 18. Display Student Report View
-- ============================================================

SELECT *
FROM StudentReport;


-- ============================================================
-- 19. Stored Procedure - Get Top Students
-- ============================================================

DELIMITER $$

CREATE PROCEDURE GetTopStudents()

BEGIN

SELECT
    s.student_id,
    s.first_name,
    s.last_name,
    c.course_name,
    e.marks
FROM Students s
JOIN Enrollments e
ON s.student_id = e.student_id
JOIN Courses c
ON c.course_id = e.course_id
WHERE e.marks >= 85;

END $$

DELIMITER ;


-- ============================================================
-- 20. Execute Stored Procedure
-- ============================================================

CALL GetTopStudents();


-- ============================================================
-- 21. Students and Their Courses
-- ============================================================

SELECT
    s.first_name,
    c.course_name
FROM Students s
JOIN Enrollments e
ON s.student_id = e.student_id
JOIN Courses c
ON c.course_id = e.course_id;


-- ============================================================
-- 22. Students Not Enrolled in Any Course
-- ============================================================

SELECT
    s.student_id,
    s.first_name
FROM Students s
LEFT JOIN Enrollments e
ON s.student_id = e.student_id
WHERE e.student_id IS NULL;


-- ============================================================
-- 23. Total Students in Each Grade
-- ============================================================

SELECT
grade,
COUNT(*) AS Total
FROM Enrollments
GROUP BY grade;


-- ============================================================
-- 24. Students with Maximum Marks
-- ============================================================

SELECT
    s.first_name,
    e.marks
FROM Students s
JOIN Enrollments e
ON s.student_id = e.student_id
WHERE e.marks =
(
    SELECT MAX(marks)
    FROM Enrollments
);


-- ============================================================
-- 25. Students with Minimum Marks
-- ============================================================

SELECT
    s.first_name,
    e.marks
FROM Students s
JOIN Enrollments e
ON s.student_id = e.student_id
WHERE e.marks =
(
    SELECT MIN(marks)
    FROM Enrollments
);


-- ============================================================
-- END OF QUERIES
-- ============================================================