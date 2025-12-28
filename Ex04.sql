CREATE DATABASE EX04;

USE EX04;

CREATE TABLE Teacher (
    teacher_id VARCHAR(10) PRIMARY KEY, -- Khóa chính
    full_name VARCHAR(100) NOT NULL,    -- Không được để trống
    email VARCHAR(100) UNIQUE           -- Email không được trùng nhau
);

-- them cột mới của teacher vào bảng subject 
ALTER TABLE Subject
ADD COLUMN teacher_id VARCHAR(10);

-- THIẾT LẬP KHÓA NGOẠI NỐI SANG 
ALTER TABLE Subject 
ADD constraint fk_teacher_subject
FOREIGN KEY (teacher_id) REFERENCES Teacher(teacher_id);