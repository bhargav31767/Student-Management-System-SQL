USE StudentManagement;

INSERT INTO Students
(first_name,last_name,gender,age,department,email)
VALUES
('Bhargav','Reddy','Male',21,'Computer Science','bhargav@gmail.com'),
('Sai','Kumar','Male',22,'Information Technology','sai@gmail.com'),
('Rahul','Sharma','Male',20,'Computer Science','rahul@gmail.com'),
('Priya','Rao','Female',21,'Electronics','priya@gmail.com'),
('Anjali','Singh','Female',22,'Mechanical','anjali@gmail.com');

INSERT INTO Courses(course_name,credits)
VALUES
('Database Management System',4),
('Java Programming',3),
('Web Development',4),
('Cloud Computing',3);

INSERT INTO Enrollments
(student_id,course_id,marks,grade)
VALUES
(1,1,95,'A'),
(1,2,91,'A'),
(2,3,84,'B'),
(3,1,79,'B'),
(4,4,88,'A'),
(5,2,73,'C');