-- 1. Tạo CSDL mới
CREATE DATABASE TrainingManagement;
USE TrainingManagement;

-- 2. Tạo bảng SinhVien
CREATE TABLE SinhVien (
    maSV VARCHAR(10) PRIMARY KEY,
    hoTen VARCHAR(100) NOT NULL,
    ngaySinh DATE,
    email VARCHAR(50)
);

-- 3. Tạo bảng MonHoc
CREATE TABLE MonHoc (
    maMon VARCHAR(10) PRIMARY KEY,
    tenMon VARCHAR(100) NOT NULL,
    credits INT -- Chúng ta sẽ thêm CHECK ở phần ALTER sau
);

-- 4. Tạo bảng DangKy (Bảng trung gian)
CREATE TABLE DangKy (
    maSV VARCHAR(10),
    maMon VARCHAR(10),
    registration_date DATE DEFAULT (CURRENT_DATE),
    semester VARCHAR(10),
    PRIMARY KEY (maSV, maMon),
    FOREIGN KEY (maSV) REFERENCES SinhVien(maSV),
    FOREIGN KEY (maMon) REFERENCES MonHoc(maMon)
);