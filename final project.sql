CREATE DATABASE university_cms;
USE university_cms;

-- Students
CREATE TABLE Students (
  StudentID INT PRIMARY KEY,
  FirstName VARCHAR(100) NOT NULL,
  LastName VARCHAR(100) NOT NULL,
  Email VARCHAR(150) UNIQUE NOT NULL,
  BirthDate DATE NOT NULL,
  EnrollmentDate DATE NOT NULL
);

-- Courses
CREATE TABLE Courses (
  CourseID INT PRIMARY KEY,
  CourseName VARCHAR(150) NOT NULL,
  DepartmentID INT NOT NULL,
  Credits INT NOT NULL
);

-- Instructors
CREATE TABLE Instructors (
  InstructorID INT PRIMARY KEY,
  FirstName VARCHAR(100) NOT NULL,
  LastName VARCHAR(100) NOT NULL,
  Email VARCHAR(150) UNIQUE NOT NULL,
  DepartmentID INT NOT NULL,
  Salary DECIMAL(12,2) DEFAULT 0
);

-- Departments
CREATE TABLE Departments (
  DepartmentID INT PRIMARY KEY,
  DepartmentName VARCHAR(150) NOT NULL
);

-- Enrollments
CREATE TABLE Enrollments (
  EnrollmentID INT PRIMARY KEY,
  StudentID INT NOT NULL,
  CourseID INT NOT NULL,
  EnrollmentDate DATE NOT NULL,
  FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
  FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);

-- Students
INSERT INTO Students VALUES
(1, 'John', 'Doe', 'john.doe@email.com', '2000-01-15', '2022-08-01'),
(2, 'Jane', 'Smith', 'jane.smith@email.com', '1999-05-25', '2021-08-01');

-- Courses
INSERT INTO Courses VALUES
(101, 'Introduction to SQL', 1, 3),
(102, 'Data Structures', 2, 4);

-- Instructors
INSERT INTO Instructors VALUES
(1, 'Alice', 'Johnson', 'alice.johnson@univ.com', 1, 70000),
(2, 'Bob', 'Lee', 'bob.lee@univ.com', 2, 65000);

-- Departments
INSERT INTO Departments VALUES
(1, 'Computer Science'),
(2, 'Mathematics');

-- Enrollments
INSERT INTO Enrollments VALUES
(1, 1, 101, '2022-08-01'),
(2, 2, 102, '2021-08-01');

-- 2. Students enrolled after 2022
SELECT * FROM Students WHERE EnrollmentDate > '2022-01-01';

-- 3. Courses from Mathematics dept (limit 5)
SELECT * FROM Courses WHERE DepartmentID=2 LIMIT 5;

-- 4. Number of students per course, filter >5
SELECT CourseID, COUNT(StudentID) AS StudentCount
FROM Enrollments
GROUP BY CourseID
HAVING COUNT(StudentID) > 5;

-- 5. Students in BOTH SQL and Data Structures
SELECT s.StudentID, s.FirstName, s.LastName
FROM Students s
WHERE s.StudentID IN (
  SELECT StudentID FROM Enrollments WHERE CourseID=101
)
AND s.StudentID IN (
  SELECT StudentID FROM Enrollments WHERE CourseID=102
);

-- 6. Students in EITHER SQL or Data Structures
SELECT DISTINCT s.StudentID, s.FirstName, s.LastName
FROM Students s
JOIN Enrollments e ON s.StudentID=e.StudentID
WHERE e.CourseID IN (101,102);

-- 7. Average credits
SELECT AVG(Credits) AS AvgCredits FROM Courses;

-- 8. Max salary in CS dept
SELECT MAX(Salary) AS MaxSalary
FROM Instructors WHERE DepartmentID=1;

-- 9. Count students per department
SELECT d.DepartmentName, COUNT(e.StudentID) AS StudentCount
FROM Departments d
JOIN Courses c ON d.DepartmentID=c.DepartmentID
JOIN Enrollments e ON c.CourseID=e.CourseID
GROUP BY d.DepartmentName;

-- 10. INNER JOIN students + courses
SELECT s.FirstName, s.LastName, c.CourseName
FROM Students s
JOIN Enrollments e ON s.StudentID=e.StudentID
JOIN Courses c ON e.CourseID=c.CourseID;

-- 11. LEFT JOIN students + courses
SELECT s.FirstName, s.LastName, c.CourseName
FROM Students s
LEFT JOIN Enrollments e ON s.StudentID=e.StudentID
LEFT JOIN Courses c ON e.CourseID=c.CourseID;

-- 12. Subquery: students in courses with >10 students
SELECT * FROM Students
WHERE StudentID IN (
  SELECT StudentID FROM Enrollments
  WHERE CourseID IN (
    SELECT CourseID FROM Enrollments
    GROUP BY CourseID HAVING COUNT(StudentID) > 10
  )
);

-- 13. Extract year from EnrollmentDate
SELECT StudentID, YEAR(EnrollmentDate) AS EnrollYear FROM Students;

-- 14. Concatenate instructor name
SELECT CONCAT(FirstName, ' ', LastName) AS FullName FROM Instructors;

-- 15. Running total of enrollments
SELECT EnrollmentID, StudentID, CourseID,
       COUNT(*) OVER (ORDER BY EnrollmentDate) AS RunningTotal
FROM Enrollments;

-- 16. Senior/Junior classification
SELECT StudentID, FirstName, LastName,
       CASE
         WHEN TIMESTAMPDIFF(YEAR, EnrollmentDate, CURDATE()) > 4 THEN 'Senior'
         ELSE 'Junior'
       END AS Status
FROM Students;