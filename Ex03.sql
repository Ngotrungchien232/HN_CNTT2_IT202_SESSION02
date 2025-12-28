-- tạo bảng 
CREATE DATABASE EX03;

USE EX03;

CREATE TABLE Enrollment (
student_id VARCHAR(10),
subject_id VARCHAR(10),
enrollment_date DATE NOT NULL,

-- thiết lập khóa chính 
PRIMARY KEY (student_id, subject_id),

-- thiết lập khóa ngoại 
FOREIGN KEY (student_id) REFERENCES Student(student_id),
FOREIGN KEY (subject_id) REFERENCES Subject(stubject_id)
);