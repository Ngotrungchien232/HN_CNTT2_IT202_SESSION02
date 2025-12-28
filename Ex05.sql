-- tạo bảng 
CREATE DATABASE EX04;

USE EX04;

CREATE TABLE Score (
    student_id VARCHAR(10),
    subject_id VARCHAR(10),
    process_grade DECIMAL(4,2), 
    final_grade DECIMAL(4,2),   
    
    PRIMARY KEY (student_id, subject_id),

    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (subject_id) REFERENCES Subject(subject_id),
    
    CONSTRAINT chk_process_grade CHECK (process_grade >= 0 AND process_grade <= 10),
    CONSTRAINT chk_final_grade CHECK (final_grade >= 0 AND final_grade <= 10)
);