CREATE DATABASE ClgDB;

USE ClgDB;

-- Students Table Created
CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    BirthDate DATE,
    EnrollmentDate DATE
);

-- Students Data Inserted
INSERT INTO Students VALUES
(1,'John','Doe','john.doe@email.com','2000-01-15','2022-08-01'),
(2,'Jane','Smith','jane.smith@email.com','1999-05-25','2021-08-01'),
(3,'David','Brown','david@email.com','2001-06-10','2023-07-01'),
(4,'Emma','Wilson','emma@email.com','2000-12-20','2022-09-01'),
(5,'Michael','Lee','michael@email.com','1998-03-18','2020-08-01');

-- Display all records from Students table
SELECT * FROM Students;

-- Courses Table Created
CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(100),
    DepartmentID INT,
    Credits INT
);
 -- Courses Data Inserted
INSERT INTO Courses VALUES
(101,'Introduction to SQL',1,3),
(102,'Data Structures',2,4),
(103,'Physics Fundamentals',3,4),
(104,'Organic Chemistry',4,3),
(105,'Cell Biology',5,4);

-- Display all records from Courses table
SELECT * FROM Courses;

-- Instructors Table Created
CREATE TABLE Instructors (
    InstructorID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    DepartmentID INT,
    Salary DECIMAL(10,2)
);

-- Instructors Data Inserted
INSERT INTO Instructors VALUES
(1,'Alice','Johnson','alice.johnson@univ.com',1,50000),
(2,'Bob','Lee','bob.lee@univ.com',2,60000),
(3,'Carol','White','carol.white@univ.com',3,55000),
(4,'David','Green','david.green@univ.com',4,52000),
(5,'Emma','Scott','emma.scott@univ.com',5,65000);

-- Display all records from Instructors table
SELECT * FROM Instructors;

-- Enrollments Table Created
CREATE TABLE Enrollments (
    EnrollmentID INT PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    EnrollmentDate DATE
);

-- Enrollments Data Inserted
INSERT INTO Enrollments VALUES
(1,1,101,'2022-08-01'),
(2,2,102,'2021-08-01'),
(3,3,103,'2023-07-01'),
(4,4,104,'2022-09-01'),
(5,5,105,'2020-08-01');

-- Display all records from Enrollments table
SELECT * FROM Enrollments;

-- Departments Table Created
CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(100)
);

-- Departments Data Inserted
INSERT INTO Departments VALUES
(1,'Computer Science'),
(2,'Mathematics'),
(3,'Physics'),
(4,'Chemistry'),
(5,'Biology');

-- Display all records from Departments table
SELECT * FROM Departments;

		-- Q1. (a)Perform CRUD Operations on Students Table

-- CREATE
INSERT INTO Students VALUES
(6,'Chris','Martin','chris@email.com','2002-10-10','2024-01-01');

-- READ
SELECT * FROM Students;

-- UPDATE
UPDATE Students
SET Email='chris123@email.com'
WHERE StudentID=6;

-- DELETE
DELETE FROM Students
WHERE StudentID=6;
	
			-- Q1.(b)Perform CRUD Operations on Departments Table

-- CREATE
INSERT INTO Departments VALUES
(6,'English');

-- READ
SELECT * FROM Departments;

-- UPDATE
UPDATE Departments
SET DepartmentName='English Literature'
WHERE DepartmentID=6;

-- DELETE
DELETE FROM Departments
WHERE DepartmentID=6;

		-- Q1.(C) Perform CRUD Operations on Courses Table

-- CREATE
INSERT INTO Courses VALUES
(106,'Web Development',1,3);

-- READ
SELECT * FROM Courses;

-- UPDATE
UPDATE Courses
SET Credits=4
WHERE CourseID=106;

-- DELETE
DELETE FROM Courses
WHERE CourseID=106;

		-- Q1.(D)Perform CRUD Operations on Instructors Table

-- CREATE
INSERT INTO Instructors VALUES
(6,'James','Miller','james@univ.com',1,55000);

-- READ
SELECT * FROM Instructors;

-- UPDATE
UPDATE Instructors
SET Salary=60000
WHERE InstructorID=6;

-- DELETE
DELETE FROM Instructors
WHERE InstructorID=6;

		-- Q1. (E) Perform CRUD Operations on Enrollments Table

-- CREATE
INSERT INTO Enrollments VALUES
(6,1,102,'2024-01-15');

-- READ
SELECT * FROM Enrollments;

-- UPDATE
UPDATE Enrollments
SET CourseID=103
WHERE EnrollmentID=6;

-- DELETE
DELETE FROM Enrollments
WHERE EnrollmentID=6;

-- 2. Retrieve students who enrolled after 2022
SELECT *
FROM Students
WHERE EnrollmentDate > '2022-12-31';

-- 3.Retrieve courses offered by the Mathematics department with a limit of 5 courses
SELECT c.*
FROM Courses as c
JOIN Departments as d
ON c.DepartmentID=d.DepartmentID
WHERE d.DepartmentName='Mathematics'
LIMIT 5;

-- 4. Get the number of students enrolled in each course, filtering for courses with more than 5 students
SELECT CourseID,
COUNT(StudentID) AS TotalStudents
FROM Enrollments
GROUP BY CourseID
HAVING COUNT(StudentID) > 5;

-- 5. Find students who are enrolled in both Introduction to SQL and Data Structures
SELECT s.StudentID,
s.FirstName,
s.LastName
FROM Students as s
JOIN Enrollments as e ON s.StudentID=e.StudentID
JOIN Courses as c ON e.CourseID=c.CourseID
WHERE c.CourseName IN ('Introduction to SQL','Data Structures')
GROUP BY s.StudentID,s.FirstName,s.LastName
HAVING COUNT(DISTINCT c.CourseName)=2;

-- 6. Find students who are enrolled in either Introduction to SQL or Data Structures
SELECT DISTINCT s.*
FROM Students as s
JOIN Enrollments as e ON s.StudentID=e.StudentID
JOIN Courses c ON e.CourseID=c.CourseID
WHERE c.CourseName IN ('Introduction to SQL','Data Structures');

-- 7. Calculate the average number of credits for all courses
SELECT AVG(Credits) AS AverageCredits
FROM Courses;

-- 8. Find the maximum salary of instructors in the Computer Science department
SELECT MAX(i.Salary) AS MaximumSalary
FROM Instructors i
JOIN Departments d
ON i.DepartmentID=d.DepartmentID
WHERE d.DepartmentName='Computer Science';

-- 9. Count the number of students enrolled in each department
SELECT d.DepartmentName,
COUNT(e.StudentID) AS TotalStudents
FROM Departments d
JOIN Courses c ON d.DepartmentID=c.DepartmentID
JOIN Enrollments e ON c.CourseID=e.CourseID
GROUP BY d.DepartmentName;

-- 10. INNER JOIN: Retrieve students and their corresponding courses
SELECT s.FirstName,
s.LastName,
c.CourseName
FROM Students s
INNER JOIN Enrollments e
ON s.StudentID=e.StudentID
INNER JOIN Courses c
ON e.CourseID=c.CourseID;

-- 11. LEFT JOIN: Retrieve all students and their corresponding courses, if any
SELECT s.FirstName,
s.LastName,
c.CourseName
FROM Students s
LEFT JOIN Enrollments e
ON s.StudentID=e.StudentID
LEFT JOIN Courses c
ON e.CourseID=c.CourseID;

-- 12. Subquery: Find students enrolled in courses that have more than 10 students
SELECT *
FROM Students
WHERE StudentID IN
(
SELECT StudentID
FROM Enrollments
WHERE CourseID IN
(
SELECT CourseID
FROM Enrollments
GROUP BY CourseID
HAVING COUNT(StudentID) > 10
)
);

-- 13. Extract the year from the EnrollmentDate of students
SELECT StudentID,
FirstName,
YEAR(EnrollmentDate) AS EnrollmentYear
FROM Students;

-- 14. Concatenate the instructor's first and last name 
SELECT CONCAT(FirstName,' ',LastName) AS InstructorName
FROM Instructors; 

-- 15. Calculate the running total of students enrolled in courses
SELECT CourseID,
COUNT(StudentID) AS StudentsCount,
SUM(COUNT(StudentID))
OVER (ORDER BY CourseID) AS RunningTotal
FROM Enrollments
GROUP BY CourseID;

-- 16. Label students as 'Senior' or 'Junior' based on enrollment year
SELECT StudentID,
FirstName,
EnrollmentDate,
CASE
WHEN TIMESTAMPDIFF(YEAR, EnrollmentDate, CURDATE()) > 4
THEN 'Senior'
ELSE 'Junior'
END AS StudentLevel
FROM Students;