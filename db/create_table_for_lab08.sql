use master;
go

--create database--
if not exists (select * from sys.databases where name = 'SchoolDB')
begin
	create database SchoolDB;
end;
go

use SchoolDB;

--create Departments table--
if object_id('dbo.Departments', 'U') is null
BEGIN
	CREATE TABLE Departments (
	 DepartmentID INT PRIMARY KEY IDENTITY(1,1),
	 Name NVARCHAR(50) NOT NULL,
	 Budget DECIMAL(18, 2) NOT NULL,
	 StartDate DATE NOT NULL
	);
END;

--create Instructors table--
if object_id('dbo.Instructors', 'U') is null
BEGIN
	CREATE TABLE Instructors (
	 InstructorID INT PRIMARY KEY IDENTITY(1,1),
	 FirstName NVARCHAR(50) NOT NULL,
	 LastName NVARCHAR(50) NOT NULL,
	 HireDate DATE NOT NULL
	);
END;

--create Courses table--
if object_id('dbo.Courses', 'U') is null
BEGIN
	CREATE TABLE Courses (
	 CourseID INT PRIMARY KEY IDENTITY(1,1),
	 Title NVARCHAR(100) NOT NULL,
	 Credits INT NOT NULL,
	 DepartmentID INT FOREIGN KEY REFERENCES Departments(DepartmentID)
	);
END;

--create Students table--
if object_id('dbo.Students', 'U') is null
BEGIN
	CREATE TABLE Students (
	 StudentID INT PRIMARY KEY IDENTITY(1,1),
	 FirstName NVARCHAR(50) NOT NULL,
	 LastName NVARCHAR(50) NOT NULL,
	 EnrollmentDate DATE NOT NULL
	);
END;

--create Enrollments table--
if object_id('dbo.Enrollments', 'U') is null
BEGIN
	CREATE TABLE Enrollments (
	 EnrollmentID INT PRIMARY KEY IDENTITY(1,1),
	 CourseID INT FOREIGN KEY REFERENCES Courses(CourseID),
	 StudentID INT FOREIGN KEY REFERENCES Students(StudentID),
	 Grade DECIMAL(3, 2)
	);
END;
