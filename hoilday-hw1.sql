CREATE DATABASE IF NOT EXISTS EduPro;
USE EduPro;


CREATE TABLE teachers (
    id INT PRIMARY KEY,
    full_name VARCHAR(100),
    salary DECIMAL(12,2) CHECK (salary >= 0)
);

CREATE TABLE courses (
    id INT PRIMARY KEY,
    course_name VARCHAR(100),
    teacher_id INT NULL,
    credits INT CHECK (credits > 0),
    tuition_fee DECIMAL(12,2) CHECK (tuition_fee >= 0),
    FOREIGN KEY (teacher_id) REFERENCES teachers(id)
);

CREATE TABLE students (
    id INT PRIMARY KEY,
    full_name VARCHAR(100),
    date_of_birth DATE,
    gender ENUM('Male','Female','Other')
);

CREATE TABLE enrollments (
    id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    date DATE,
    score DECIMAL(4,2) NULL,
    FOREIGN KEY (student_id) REFERENCES students(id),
    FOREIGN KEY (course_id) REFERENCES courses(id)
);



-- 3 giảng viên (có IT trong tên để dùng update)
INSERT INTO teachers VALUES
(1,'Nguyen Van IT',10000000),
(2,'Tran Thi Math',9000000),
(3,'Le Van IT',11000000);

-- 6 khóa học (1 khóa chưa có giảng viên)
INSERT INTO courses VALUES
(1,'Java Programming',1,3,3000000),
(2,'Database Systems',1,3,3200000),
(3,'Web Development',3,4,3500000),
(4,'Data Structures',2,3,2800000),
(5,'Operating Systems',2,3,3000000),
(6,'Machine Learning',NULL,4,5000000); -- chưa có giảng viên

-- 10 sinh viên
INSERT INTO students VALUES
(1,'Student A','2000-01-01','Male'),
(2,'Student B','2001-02-02','Female'),
(3,'Student C','2000-03-03','Male'),
(4,'Student D','2002-04-04','Female'),
(5,'Student E','2001-05-05','Male'),
(6,'Student F','2000-06-06','Female'),
(7,'Student G','2001-07-07','Male'),
(8,'Student H','2002-08-08','Female'),
(9,'Student I','2000-09-09','Male'),
(10,'Student J','2001-10-10','Female');

-- 15 lượt đăng ký (2 NULL score)
INSERT INTO enrollments VALUES
(1,1,1,'2024-01-01',8.5),
(2,2,1,'2024-01-02',7.0),
(3,3,2,'2024-01-03',9.0),
(4,4,2,'2024-01-04',NULL), -- chưa thi
(5,5,3,'2024-01-05',6.5),
(6,6,3,'2024-01-06',7.5),
(7,7,4,'2024-01-07',8.0),
(8,8,4,'2024-01-08',NULL), -- chưa thi
(9,9,5,'2024-01-09',7.2),
(10,10,5,'2024-01-10',6.8),
(11,1,3,'2024-01-11',9.1),
(12,2,4,'2024-01-12',8.3),
(13,3,5,'2024-01-13',7.9),
(14,4,1,'2024-01-14',6.0),
(15,5,2,'2024-01-15',8.7);



UPDATE teachers
SET salary = salary * 1.1
WHERE full_name LIKE '%IT%';



SELECT * FROM teachers;
SELECT * FROM courses;
SELECT * FROM students;
SELECT * FROM enrollments;