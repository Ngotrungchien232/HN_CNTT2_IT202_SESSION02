-- đầu tiên thì vẫn là tạo bảng 
CREATE DATABASE EX02;

-- chọn 
USE EX02;

-- khởi tạo bảng 
CREATE TABLE Student (
student_name VARCHAR(100) NOT NULL,
student_id VARCHAR(10) primary key
);

-- tạo bảng môn học 
CREATE TABLE Subject (
subject_id VARCHAR(10) primary key,
credit_hours INT CHECK(credit_hours > 0)
);