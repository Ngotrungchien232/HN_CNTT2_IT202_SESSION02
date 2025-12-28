-- đầu tiên là tạo bảng 
CREATE DATABASE EX1;

-- lệnh chọn sử dụng 
USE EX1;

-- tiếp sau đó là tạo bảng lớp học 
CREATE TABLE Class(
class_id VARCHAR(10) primary key,
class_name VARCHAR(10) NOT NULL,
academic_year INT
);

-- tạo bảng sinh viên 
CREATE TABLE Student( 
student_id VARCHAR(10) PRIMARY KEY,
student_name VARCHAR(100) NOT NULL,
days DATE,
class_id VARCHAR(10), -- cột trung gian để nối bảng với class 
-- phải có khóa ngoại lên ta dùng 
FOREIGN KEY (class_id) REFERENCES Class(class_id) 
);sys_config