create database Fianl_pr;

use Fianl_pr;

-- 1  Students Table

CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    BirthDate DATE,
    EnrollmentDate DATE
);

INSERT INTO Students
(StudentID, FirstName, LastName, Email, BirthDate, EnrollmentDate)
VALUES
(1, 'Rahul', 'Sharma', 'rahul@gmail.com', '2003-05-15', '2026-01-10'),
(2, 'Amit', 'Patel', 'amit@gmail.com', '2002-08-20', '2026-01-15'),
(3, 'Priya', 'Verma', 'priya@gmail.com', '2004-03-12', '2026-02-01'),
(4, 'Neha', 'Gupta', 'neha@gmail.com', '2003-11-25', '2026-02-10'),
(5, 'Karan', 'Singh', 'karan@gmail.com', '2002-07-08', '2026-03-05');


-- 2  Orders Table
CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(100),
    DepartmentID INT,
    Credits INT
);

INSERT INTO Courses
(CourseID, CourseName, DepartmentID, Credits)
VALUES
(101, 'Python Programming', 1, 4),
(102, 'SQL Database', 2, 3),
(103, 'Data Analytics', 1, 4),
(104, 'Web Development', 3, 5),
(105, 'Machine Learning', 1, 4);

-- Instructors Table

CREATE TABLE Instructors (
    InstructorID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    DepartmentID INT
);

INSERT INTO Instructors
(InstructorID, FirstName, LastName, Email, DepartmentID)
VALUES
(201, 'Raj', 'Sharma', 'raj@gmail.com', 1),
(202, 'Amit', 'Patel', 'amit@gmail.com', 2),
(203, 'Priya', 'Verma', 'priya@gmail.com', 1),
(204, 'Neha', 'Gupta', 'neha@gmail.com', 3),
(205, 'Karan', 'Singh', 'karan@gmail.com', 2);


-- 4 Enrollments Table

CREATE TABLE Enrollments (
    EnrolmentID INT PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    EnrollmentDate DATE
);
INSERT INTO Enrollments
(EnrolmentID, StudentID, CourseID, EnrollmentDate)
VALUES
(1, 1, 101, '2026-01-10'),
(2, 2, 102, '2026-01-15'),
(3, 3, 103, '2026-02-01'),
(4, 4, 104, '2026-02-10'),
(5, 5, 105, '2026-03-05');

CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(100)
);

-- Department Table

INSERT INTO Departments
(DepartmentID, DepartmentName)
VALUES
(1, 'Computer Science'),
(2, 'Information Technology'),
(3, 'Mechanical Engineering'),
(4, 'Civil Engineering'),
(5, 'Electronics');


-- Insert new record

INSERT INTO Departments
VALUES (6, 'Mathematics');

INSERT INTO Students
VALUES (6, 'Dharmendra', 'Rajput', 'dharmendra@gmail.com',
        '2003-05-15', '2026-01-10');

INSERT INTO Courses
VALUES (106, 'Introduction to SQL', 6, 4);

INSERT INTO Instructors
VALUES (206, 'Ravi', 'Shah', 'ravi@gmail.com', 6);

INSERT INTO Enrollments
VALUES (6, 6, 106, '2026-01-10');

-- SELECT – Read records
SELECT * FROM Students;
SELECT * FROM Courses;
SELECT * FROM Instructors;
SELECT * FROM Enrollments;
SELECT * FROM Departments;

--  UPDATE – Modify records
UPDATE Students
SET Email = 'newemail@gmail.com'
WHERE StudentID = 6;

UPDATE Courses
SET Credits = 5
WHERE CourseID = 106;

UPDATE Instructors
SET DepartmentID = 1
WHERE InstructorID = 206;

UPDATE Enrollments
SET CourseID = 105
WHERE EnrolmentID = 6;

UPDATE Departments
SET DepartmentName = 'Mathematics and Statistics'
WHERE DepartmentID = 6;

-- DELETE – Remove records

DELETE FROM Enrollments WHERE EnrolmentID = 6;

DELETE FROM Instructors WHERE InstructorID = 206;

DELETE FROM Courses WHERE CourseID = 106;

DELETE FROM Students WHERE StudentID = 6;

DELETE FROM Departments WHERE DepartmentID = 6;

--  Retrieve students who enrolled after 2022
SELECT *
FROM Students
WHERE EnrollmentDate > '2022-12-31';


--  Retrieve courses offered by the Mathematics department with a limit of 5 courses
SELECT
    c.CourseID,
    c.CourseName,
    d.DepartmentName,
    c.Credits
FROM Courses c
INNER JOIN Departments d
ON c.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Mathematics'
LIMIT 5;


--   Count students enrolled in each course, filtering courses with more than 5 students
SELECT
    c.CourseID,
    c.CourseName,
    COUNT(DISTINCT e.StudentID) AS Total_Students
FROM Courses c
INNER JOIN Enrollments e
ON c.CourseID = e.CourseID
GROUP BY c.CourseID, c.CourseName
HAVING COUNT(DISTINCT e.StudentID) > 5;

-- Find students enrolled in both Introduction to SQL and Data Structures
SELECT
    s.StudentID,
    s.FirstName,
    s.LastName
FROM Students s
INNER JOIN Enrollments e
ON s.StudentID = e.StudentID
INNER JOIN Courses c
ON e.CourseID = c.CourseID
WHERE c.CourseName IN ('Introduction to SQL', 'Data Structures')
GROUP BY s.StudentID, s.FirstName, s.LastName
HAVING COUNT(DISTINCT c.CourseName) = 2;

--   Find students enrolled in either Introduction to SQL or Data Structures
SELECT DISTINCT
    s.StudentID,
    s.FirstName,
    s.LastName
FROM Students s
INNER JOIN Enrollments e
ON s.StudentID = e.StudentID
INNER JOIN Courses c
ON e.CourseID = c.CourseID
WHERE c.CourseName IN ('Introduction to SQL', 'Data Structures');


--   Calculate the average number of credits for all courses
SELECT
    AVG(Credits) AS Average_Credits
FROM Courses;


--   Find the maximum salary of instructors in the Computer Science department
--   Important: Your Instructors table does not currently have a Salary column. Add it first:
ALTER TABLE Instructors
ADD Salary DECIMAL(10,2);


--  Add sample salaries:
UPDATE Instructors SET Salary = 45000 WHERE InstructorID = 201;
UPDATE Instructors SET Salary = 50000 WHERE InstructorID = 202;
UPDATE Instructors SET Salary = 55000 WHERE InstructorID = 203;
UPDATE Instructors SET Salary = 40000 WHERE InstructorID = 204;
UPDATE Instructors SET Salary = 60000 WHERE InstructorID = 205;


--  Now find the maximum salary:
SELECT
    MAX(i.Salary) AS Maximum_Salary
FROM Instructors i
INNER JOIN Departments d
ON i.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Computer Science';


--   Count the number of students in each department
SELECT
    d.DepartmentID,
    d.DepartmentName,
    COUNT(DISTINCT e.StudentID) AS Total_Students
FROM Departments d
INNER JOIN Courses c
ON d.DepartmentID = c.DepartmentID
INNER JOIN Enrollments e
ON c.CourseID = e.CourseID
GROUP BY d.DepartmentID, d.DepartmentName;

---   INNER JOIN – Retrieve students and their corresponding courses
SELECT
    s.StudentID,
    s.FirstName,
    s.LastName,
    c.CourseID,
    c.CourseName,
    c.Credits
FROM Students s
INNER JOIN Enrollments e
ON s.StudentID = e.StudentID
INNER JOIN Courses c
ON e.CourseID = c.CourseID;


---  LEFT JOIN – Retrieve all students and their corresponding courses, if any
SELECT
    s.StudentID,
    s.FirstName,
    s.LastName,
    c.CourseID,
    c.CourseName
FROM Students s
LEFT JOIN Enrollments e
ON s.StudentID = e.StudentID
LEFT JOIN Courses c
ON e.CourseID = c.CourseID;


--   Subquery – Find students enrolled in courses that have more than 10 students
SELECT
    StudentID,
    FirstName,
    LastName
FROM Students
WHERE StudentID IN (
    SELECT StudentID
    FROM Enrollments
    WHERE CourseID IN (
        SELECT CourseID
        FROM Enrollments
        GROUP BY CourseID
        HAVING COUNT(DISTINCT StudentID) > 10
    )
);


--   Extract the year from the EnrollmentDate of students
SELECT
    EnrolmentID,
    StudentID,
    CourseID,
    EnrollmentDate,
    YEAR(EnrollmentDate) AS Enrollment_Year
FROM Enrollments;


--  Concatenate the instructor's first and last name
SELECT
    InstructorID,
    CONCAT(FirstName, ' ', LastName) AS Full_Name
FROM Instructors;


---  Calculate the running total of students enrolled in courses
SELECT
    EnrolmentID,
    StudentID,
    CourseID,
    EnrollmentDate,
    COUNT(*) OVER (
        ORDER BY EnrollmentDate, EnrolmentID
    ) AS Running_Total
FROM Enrollments;


--    Label students as Senior or Junior based on their year of enrollment
--  Condition:
--  Enrollment date more than 4 years ago = Senior.
--  Otherwise = Junior.
SELECT
    EnrolmentID,
    StudentID,
    EnrollmentDate,
    CASE
        WHEN EnrollmentDate < DATE_SUB(CURDATE(), INTERVAL 4 YEAR)
        THEN 'Senior'
        ELSE 'Junior'
    END AS Student_Category
FROM Enrollments;


