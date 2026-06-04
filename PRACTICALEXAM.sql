-- Create Database
CREATE DATABASE CollegeDB;
USE CollegeDB;

-- 1. Departments Table
CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100)
);

-- Insert into Departments
INSERT INTO Departments VALUES
(1,'Computer Science'),
(2,'Information Technology'),
(3,'Mechanical Engineering'),
(4,'Civil Engineering'),
(5,'Electrical Engineering');

-- 2. Students Table
CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    name VARCHAR(100),
    dob DATE,
    gender VARCHAR(10),
    email VARCHAR(100),
    phone_number VARCHAR(15),
    address VARCHAR(255),
    admission_date DATE,
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

-- Insert into Students
INSERT INTO Students VALUES
(101,'Aarav Shah','2004-05-15','Male','aarav@gmail.com','9876543210','Rajkot','2023-06-01',1),
(102,'Diya Patel','2003-08-20','Female','diya@gmail.com','9876543211','Ahmedabad','2022-06-15',2),
(103,'Krish Mehta','2004-01-10','Male','krish@gmail.com','9876543212','Surat','2023-07-01',1),
(104,'Riya Joshi','2003-11-25','Female','riya@gmail.com','9876543213','Vadodara','2022-07-20',3),
(105,'Yash Trivedi','2004-03-30','Male','yash@gmail.com','9876543214','Rajkot','2023-06-10',4);

-- 3. Faculty Table
CREATE TABLE Faculty (
    faculty_id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    phone_number VARCHAR(15),
    department_id INT,
    experience_years INT,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

-- Insert into Faculty
INSERT INTO Faculty VALUES
(201,'Dr. Mehta','mehta@gmail.com','9876500001',1,8),
(202,'Prof. Patel','patel@gmail.com','9876500002',2,6),
(203,'Dr. Shah','shah@gmail.com','9876500003',3,10),
(204,'Prof. Joshi','joshi@gmail.com','9876500004',4,4),
(205,'Dr. Trivedi','trivedi@gmail.com','9876500005',5,7);

-- 4. Courses Table
CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100),
    faculty_id INT,
    FOREIGN KEY (faculty_id) REFERENCES Faculty(faculty_id)
);

-- Insert into Courses
INSERT INTO Courses VALUES
(301,'Database Management System',201),
(302,'Web Technology',202),
(303,'Thermodynamics',203),
(304,'Surveying',204),
(305,'Electrical Machines',205);

-- 5. Enrollments Table
CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id),
    UNIQUE(student_id, course_id)
);

-- Insert into Enrollments
INSERT INTO Enrollments VALUES
(401,101,301,'2024-01-10'),
(402,102,302,'2024-01-11'),
(403,103,301,'2024-01-12'),
(404,104,303,'2024-01-13'),
(405,105,304,'2024-01-14');

-- 6. Attendance Table
CREATE TABLE Attendance (
    attendance_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    attendance_date DATE,
    status VARCHAR(20),
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

-- Insert into Attendance
INSERT INTO Attendance VALUES
(501,101,301,'2024-02-01','Present'),
(502,102,302,'2024-02-01','Absent'),
(503,103,301,'2024-02-01','Present'),
(504,104,303,'2024-02-01','Late'),
(505,105,304,'2024-02-01','Present');

-- 7. Grades Table
CREATE TABLE Grades (
    grade_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    marks_obtained DECIMAL(5,2),
    grade VARCHAR(5),
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

-- Insert into Grades
INSERT INTO Grades VALUES
(601,101,301,95,'A'),
(602,102,302,78,'B'),
(603,103,301,88,'A'),
(604,104,303,65,'C'),
(605,105,304,45,'D');

-- (1) Implement CRUD operation :
-- 1. Insert new student
INSERT INTO Students
VALUES (101,'Aarav Shah','2004-05-15','Male',
'aarav@gmail.com','9876543210',
'Rajkot','2023-06-01',1);

-- 2. Insert new faculty member
INSERT INTO Faculty
VALUES (201,'Dr. Mehta','mehta@gmail.com',
'9876500000',1,8);

-- 3. Insert new course
INSERT INTO Courses
VALUES (301,'Database Management System',201);

-- 4. Insert new enrollment
INSERT INTO Enrollments
VALUES (401,101,301,'2024-01-15');

-- 5. Update student contact details
UPDATE Students
SET phone_number='9999999999',
    email='newmail@gmail.com'
WHERE student_id=101;

-- 6. Delete students who dropped out
DELETE FROM Students
WHERE student_id=101;

-- (2) Use SQL Clause ( WHERE , HAVING , LIMIT )
-- 1. Get students enrolled in Computer Science Department
SELECT *
FROM Students
WHERE department_id =
(
SELECT department_id
FROM Departments
WHERE department_name='Computer Science'
);

-- 2. Retrieve top 10 highest-scoring students
SELECT *
FROM Grades
ORDER BY marks_obtained DESC
LIMIT 10;

-- 3. Find students with attendance below 75%
SELECT student_id,
       (COUNT(CASE WHEN status='Present' THEN 1 END)*100.0/COUNT(*)) AS attendance_percentage
FROM Attendance
GROUP BY student_id
HAVING attendance_percentage < 75;

-- (3) Aply SQL Operations ( AND , OR , NOT )
-- 1. Retrieve students who have attendance below 50% AND are failing
SELECT DISTINCT g.student_id
FROM Grades g
JOIN Attendance a
ON g.student_id=a.student_id
WHERE g.marks_obtained < 40
GROUP BY g.student_id
HAVING (COUNT(CASE WHEN a.status='Present' THEN 1 END)*100.0/COUNT(*)) < 50;

-- 2. Find students who scored above 90 OR have perfect attendance
SELECT DISTINCT s.student_id,s.name
FROM Students s
JOIN Grades g
ON s.student_id=g.student_id
JOIN Attendance a
ON s.student_id=a.student_id
WHERE g.marks_obtained > 90
OR s.student_id IN
(
SELECT student_id
FROM Attendance
GROUP BY student_id
HAVING COUNT(*)=
COUNT(CASE WHEN status='Present' THEN 1 END)
);

-- 3. List faculty members NOT assigned to any course
SELECT *
FROM Faculty
WHERE faculty_id NOT IN
(
SELECT faculty_id
FROM Courses
);

-- (4) Sorting & Grouping Data ( GROUP BY , ORDER BY)
-- 1. List students alphabetically by name
SELECT *
FROM Students
ORDER BY name ASC;

-- 2. Count students enrolled in each department
SELECT department_id,
       COUNT(*) AS total_students
FROM Students
GROUP BY department_id;

-- 3. Show average marks per course
SELECT course_id,
       AVG(marks_obtained) AS average_marks
FROM Grades
GROUP BY course_id;

-- (5) Use Aggregate Functions ( SUM, AVG , MAX, MIN, COUNT)
-- 1. Find average attendance percentage of students
SELECT AVG(attendance_percentage)
FROM
(
SELECT student_id,
(COUNT(CASE WHEN status='Present' THEN 1 END)*100.0/COUNT(*))
AS attendance_percentage
FROM Attendance
GROUP BY student_id
) A;

-- 2. Highest and lowest marks in each course
SELECT course_id,
MAX(marks_obtained) AS highest_marks,
MIN(marks_obtained) AS lowest_marks
FROM Grades
GROUP BY course_id;

-- 3. Total number of students per department
SELECT department_id,
COUNT(student_id) AS total_students
FROM Students
GROUP BY department_id;

-- (6) Establish Primary & Foreign Key Relationships 
-- 1. Retrieve student details with department using INNER JOIN
SELECT s.*, d.department_name
FROM Students s
INNER JOIN Departments d
ON s.department_id=d.department_id;

-- 2. Students who have not enrolled in any course using LEFT JOIN
SELECT s.*
FROM Students s
LEFT JOIN Enrollments e
ON s.student_id=e.student_id
WHERE e.student_id IS NULL;

-- 3. Courses with no faculty assigned using RIGHT JOIN
SELECT c.*
FROM Faculty f
RIGHT JOIN Courses c
ON f.faculty_id=c.faculty_id
WHERE f.faculty_id IS NULL;

-- 4. Students without grades using FULL OUTER JOIN
SELECT s.*
FROM Students s
LEFT JOIN Grades g
ON s.student_id=g.student_id
WHERE g.student_id IS NULL;

-- (8) Use Subqueries
-- 1. Find students with marks above average score
SELECT *
FROM Grades
WHERE marks_obtained >
(
SELECT AVG(marks_obtained)
FROM Grades
);

-- 2. Retrieve courses taught by faculty with at least 5 years experience
SELECT c.*
FROM Courses c
JOIN Faculty f
ON c.faculty_id=f.faculty_id
WHERE f.experience_years >= 5;

-- 3. Identify students who missed more than 10 classes
SELECT student_id
FROM Attendance
WHERE status='Absent'
GROUP BY student_id
HAVING COUNT(*) > 10;

-- (9) Implement Date and Time Functions
-- 1. Extract month from attendance_date
SELECT MONTH(attendance_date) AS month_number
FROM Attendance;

-- 2. Calculate number of years since student's admission
SELECT student_id,
TIMESTAMPDIFF(YEAR, admission_date, CURDATE()) AS years_since_admission
FROM Students;

-- 3. Format attendance_date as DD-MM-YYYY
SELECT DATE_FORMAT(attendance_date,'%d-%m-%Y')
FROM Attendance;

-- (10) Use String Manipulation Functions
-- 1. Convert all faculty names to uppercase
SELECT UPPER(name)
FROM Faculty;

-- 2. Trim unnecessary spaces from student names
SELECT TRIM(name)
FROM Students;

-- 3. Replace NULL email fields with 'Email Not Provided'
SELECT IFNULL(email,'Email Not Provided')
FROM Students;

-- (11) Implement Windows Functions
-- 1. Rank students based on overall marks
SELECT student_id,
SUM(marks_obtained) AS total_marks,
RANK() OVER(ORDER BY SUM(marks_obtained) DESC) AS rank_no
FROM Grades
GROUP BY student_id;

-- 2. Show cumulative attendance percentage per course
SELECT course_id,
student_id,
AVG(CASE WHEN status='Present' THEN 100 ELSE 0 END)
OVER(PARTITION BY course_id) AS attendance_percentage
FROM Attendance;

-- 3. Running total of students enrolled per month
SELECT MONTH(enrollment_date) AS month_no,
COUNT(*) AS students_count,
SUM(COUNT(*)) OVER(ORDER BY MONTH(enrollment_date))
AS running_total
FROM Enrollments
GROUP BY MONTH(enrollment_date); 

-- (12) Apply SQL Case Fumctions
-- A. Assign student performance levels using CASE
SELECT student_id,
marks_obtained,
CASE
    WHEN marks_obtained > 90 THEN 'Excellent'
    WHEN marks_obtained BETWEEN 75 AND 90 THEN 'Good'
    ELSE 'Needs Improvement'
END AS performance_level
FROM Grades;

-- B. Categorize attendance records using CASE
SELECT student_id,
(COUNT(CASE WHEN status='Present' THEN 1 END)*100.0/COUNT(*))
AS attendance_percentage,
CASE
    WHEN (COUNT(CASE WHEN status='Present' THEN 1 END)*100.0/COUNT(*)) > 80
         THEN 'Regular'
    WHEN (COUNT(CASE WHEN status='Present' THEN 1 END)*100.0/COUNT(*))
         BETWEEN 50 AND 80
         THEN 'Irregular'
    ELSE 'Defaulter'
END AS attendance_category
FROM Attendance
GROUP BY student_id;