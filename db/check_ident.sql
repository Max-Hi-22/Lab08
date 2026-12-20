-- Ví dụ: nếu trong bảng Courses ID lớn nhất hiện tại là 2, 
-- chạy lệnh này để bản ghi thêm tiếp theo có ID là 3:
DBCC CHECKIDENT ('dbo.Courses', RESEED, 2);

-- Tương tự với bảng Departments (thay số 2 bằng MAX(DepartmentID) thực tế):
DBCC CHECKIDENT ('dbo.Departments', RESEED, 2);

DBCC CHECKIDENT ('dbo.Departments', NORESEED);

DELETE FROM dbo.Enrollments;
DELETE FROM dbo.Courses;
DELETE FROM dbo.Departments;

DBCC CHECKIDENT ('dbo.Departments', RESEED, 0);
DBCC CHECKIDENT ('dbo.Courses', RESEED, 0);
DBCC CHECKIDENT ('dbo.Enrollments', RESEED, 0);