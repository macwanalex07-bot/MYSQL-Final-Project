# MYSQL-Final-Project
# Final Project: University Course Management System

## Overview
Comprehensive SQL project covering CRUD, joins, subqueries, aggregates, string/date functions, window functions, and CASE expressions.

## Setup
1. Run `schema.sql` to create tables.
2. Run `sample_data.sql` to insert sample records.
3. Run `queries.sql` to test all required tasks.

## Tables
- Students(StudentID, FirstName, LastName, Email, BirthDate, EnrollmentDate)
- Courses(CourseID, CourseName, DepartmentID, Credits)
- Instructors(InstructorID, FirstName, LastName, Email, DepartmentID, Salary)
- Departments(DepartmentID, DepartmentName)
- Enrollments(EnrollmentID, StudentID, CourseID, EnrollmentDate)

## Features
- CRUD operations
- Filtering and sorting
- Aggregations and subqueries
- Joins (INNER, LEFT)
- Window functions (running totals)
- CASE expressions (labels, categories)
