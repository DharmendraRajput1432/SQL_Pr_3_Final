Final SQL Practice Project -- College Database
Project Overview
This MySQL project uses a college database to practise database
creation, table creation, CRUD operations, filtering, aggregate
functions, joins, subqueries, date functions, string functions, and
window functions.

Database name: Fianl_pr
Database system: MySQL
The database name is written as Fianl_pr in the supplied SQL script;
this README preserves that spelling.

Database Tables
The project contains five tables.
1. Students
  Column             Data type             Description
  StudentID        INT (Primary Key)   Unique student ID
FirstName        VARCHAR(50)         Student first name
LastName         VARCHAR(50)         Student last name
Email            VARCHAR(100)        Student email
BirthDate        DATE                Date of birth
EnrollmentDate   DATE                Student enrollment date
2. Courses
  Column           Data type             Description
  CourseID       INT (Primary Key)   Unique course ID
CourseName     VARCHAR(100)        Course name
DepartmentID   INT                 Associated department ID
Credits        INT                 Course credits
3. Instructors
  Column           Data type             Description
  InstructorID   INT (Primary Key)   Unique instructor ID
FirstName      VARCHAR(50)         Instructor first name
LastName       VARCHAR(50)         Instructor last name
Email          VARCHAR(100)        Instructor email
DepartmentID   INT                 Associated department ID
Salary         DECIMAL(10,2)       Added later using ALTER TABLE
4. Enrollments
  Column             Data type             Description
  EnrolmentID      INT (Primary Key)   Unique enrollment record ID
StudentID        INT                 Student ID
CourseID         INT                 Course ID
EnrollmentDate   DATE                Enrollment date
5. Departments
  Column             Data type             Description
  DepartmentID     INT (Primary Key)   Unique department ID
DepartmentName   VARCHAR(100)        Department name
Table Relationships
The supplied data uses these logical relationships:
- Courses.DepartmentID → Departments.DepartmentID
- Instructors.DepartmentID → Departments.DepartmentID
- Enrollments.StudentID → Students.StudentID
- Enrollments.CourseID → Courses.CourseID
The script defines primary keys but does not add foreign-key constraints
for these relationships.
SQL Topics Practiced
1. CRUD Operations
CRUD operations are demonstrated on all five tables:
- Create: INSERT INTO
- Read: SELECT
- Update: UPDATE
- Delete: DELETE
2. Filtering
- Retrieve students whose EnrollmentDate is after 2022-12-31.
- Retrieve courses offered by the Mathematics department, with a
  maximum of five results using LIMIT.
3. Aggregate Functions and Grouping
- Count students enrolled in each course.
- Filter courses with more than five students using HAVING.
- Calculate average course credits using AVG().
- Find the maximum instructor salary in the Computer Science
  department using MAX().
- Count enrolled students in each department.
4. Joins
- INNER JOIN -- retrieve students and their corresponding courses.
- LEFT JOIN -- retrieve all students, including those without course
  enrollments.
5. Subqueries and Course Selection
- Find students enrolled in both Introduction to SQL and Data
  Structures.
- Find students enrolled in either Introduction to SQL or Data
  Structures.
- Find students enrolled in courses with more than ten students.
6. Date Functions
  Function       Purpose
  YEAR()       Extracts the year from EnrollmentDate.
DATE_SUB()   Subtracts a time interval from a date.
CURDATE()    Returns the current date.

These functions are used to extract enrollment years and classify
students as Senior or Junior based on whether their enrollment date is
more than four years before the current date.
7. String Functions
- CONCAT() -- combines an instructor's first and last names into a
  full name.
8. Window Functions
- COUNT(*) OVER (ORDER BY ...) -- calculates a running total of
  enrollment records ordered by enrollment date and enrollment ID.
How to Run the Project
1. Open MySQL Workbench or another MySQL-compatible SQL client.
2. Copy the supplied SQL script into a query editor.
3. Execute the database and table creation statements.
4. Execute the INSERT statements to populate the tables.
5. Run the CRUD examples and query exercises.
6. Use SELECT * FROM table_name; to inspect table records.
The script starts with:
CREATE DATABASE Fianl_pr;
USE Fianl_pr;
If you run the complete script more than once, existing database or
table names may cause errors. Use a fresh database or reset the existing
objects before rerunning the setup.
Important Notes About the Supplied Sample Script
1. The CRUD demonstration inserts an extra department, student, course,
   instructor, and enrollment, then deletes those extra records.
   Therefore, later queries run against the original five students,
   five courses, five instructors, and five enrollment records.
2. The extra Mathematics department and Introduction to SQL course
   are deleted before the later query exercises. The Mathematics
   department query will therefore not find a matching department in
   the remaining data.
3. The supplied courses include SQL Database, but not
   Introduction to SQL or Data Structures. Queries searching for
   those exact course names will not find matches in the remaining
   sample data.
4. After the CRUD cleanup, there are only five enrollment records, with
   one student per course. Queries requiring more than five or more
   than ten students in a course will return no rows.
5. The Instructors table does not initially contain a salary column.
   The script adds it with ALTER TABLE and then updates salary values
   for the five original instructors.
6. The Computer Science salary query uses instructors whose
   DepartmentID is 1.
7. The Senior/Junior classification uses CURDATE(), so its output can
   change over time.
Skills Demonstrated
- MySQL database and table creation
- Primary keys and relational table design
- CRUD operations
- WHERE, LIMIT, and filtering
- Aggregate functions: COUNT(), AVG(), and MAX()
- GROUP BY and HAVING
- INNER JOIN and LEFT JOIN
- Subqueries with IN
- Date functions: YEAR(), CURDATE(), and DATE_SUB()
- String function: CONCAT()
- Window functions with OVER()
Tools
- Database: MySQL
- Recommended SQL client: MySQL Workbench
This project is intended for SQL learning and practice using sample
college-management data.
