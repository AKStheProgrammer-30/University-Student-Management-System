CREATE DATABASE university_database;
USE university_database;

CREATE TABLE departments (
    dept_id INT PRIMARY KEY AUTO_INCREMENT,
    dept_name VARCHAR(100) NOT NULL,
    head_of_dept VARCHAR(100)
);

INSERT INTO departments (dept_name, head_of_dept) VALUES
('Computer Science', 'Dr. Imran Khalid'),
('Business Administration', 'Dr. Sara Malik'),
('Electrical Engineering', 'Dr. Faisal Ahmed'),
('Media Sciences', 'Dr. Hina Baig');

CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    gender ENUM('Male', 'Female') NOT NULL,
    dob DATE,
    dept_id INT,
    admission_year YEAR,
    status ENUM('Active', 'Dropped', 'Graduated') DEFAULT 'Active',
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

INSERT INTO students (full_name, email, gender, dob, dept_id, admission_year, status) VALUES
('Ali Raza',        'ali.raza@student.edu',    'Male',   '2001-03-15', 1, 2021, 'Active'),
('Sara Ahmed',      'sara.ahmed@student.edu',  'Female', '2002-07-22', 1, 2022, 'Active'),
('Hamza Sheikh',    'hamza.s@student.edu',     'Male',   '2001-11-05', 2, 2021, 'Active'),
('Fatima Malik',    'fatima.m@student.edu',    'Female', '2003-01-18', 2, 2023, 'Active'),
('Usman Tariq',     'usman.t@student.edu',     'Male',   '2000-06-30', 3, 2020, 'Graduated'),
('Nida Khan',       'nida.k@student.edu',      'Female', '2002-09-12', 3, 2022, 'Active'),
('Zain Ul Abideen', 'zain.u@student.edu',      'Male',   '2001-04-25', 1, 2021, 'Dropped'),
('Mahnoor Baig',    'mahnoor.b@student.edu',   'Female', '2003-12-08', 4, 2023, 'Active'),
('Omer Farooq',     'omer.f@student.edu',      'Male',   '2002-02-14', 1, 2022, 'Active'),
('Hira Siddiqui',   'hira.s@student.edu',      'Female', '2001-08-19', 2, 2021, 'Active');

CREATE TABLE faculty (
    faculty_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INT,
    designation VARCHAR(50),
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);


INSERT INTO faculty (full_name, email, dept_id, designation) VALUES
('Prof. Tariq Mehmood', 'tariq@university.edu', 1, 'Professor'),
('Prof. Ayesha Noor', 'ayesha@university.edu', 1, 'Assistant Professor'),
('Prof. Bilal Hassan', 'bilal@university.edu', 2, 'Professor'),
('Prof. Zara Khan', 'zara@university.edu', 3, 'Lecturer'),
('Prof. Usman Ali', 'usman@university.edu', 4, 'Assistant Professor');


CREATE TABLE courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    credit_hours INT NOT NULL,
    dept_id INT,
    faculty_id INT,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id),
    FOREIGN KEY (faculty_id) REFERENCES faculty(faculty_id)
);

INSERT INTO courses (course_name, credit_hours, dept_id, faculty_id) VALUES
('Data Structures',         3, 1, 1),
('Database Systems',        3, 1, 2),
('Principles of Marketing', 3, 2, 3),
('Circuit Analysis',        3, 3, 4),
('Media & Communication',   3, 4, 5),
('OOP in Java',             3, 1, 1),
('Financial Accounting',    3, 2, 3);

CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    semester VARCHAR(20) NOT NULL,   -- e.g. 'Fall-2024'
    enrollment_date DATE,
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);


INSERT INTO enrollments (student_id, course_id, semester, enrollment_date) VALUES
(1, 1, 'Fall-2024', '2024-09-01'),
(1, 2, 'Fall-2024', '2024-09-01'),
(2, 2, 'Fall-2024', '2024-09-01'),
(2, 6, 'Fall-2024', '2024-09-01'),
(3, 3, 'Fall-2024', '2024-09-01'),
(4, 3, 'Fall-2024', '2024-09-01'),
(4, 7, 'Fall-2024', '2024-09-01'),
(6, 4, 'Fall-2024', '2024-09-01'),
(8, 5, 'Fall-2024', '2024-09-01'),
(9, 1, 'Fall-2024', '2024-09-01'),
(9, 6, 'Fall-2024', '2024-09-01'),
(10, 3, 'Fall-2024', '2024-09-01'),
(10, 7, 'Fall-2024', '2024-09-01');


CREATE TABLE results (
    result_id INT PRIMARY KEY AUTO_INCREMENT,
    enrollment_id INT,
    marks_obtained DECIMAL(5,2),
    total_marks DECIMAL(5,2) DEFAULT 100,
    grade VARCHAR(2),
    FOREIGN KEY (enrollment_id) REFERENCES enrollments(enrollment_id)
);

INSERT INTO results (enrollment_id, marks_obtained, total_marks, grade) VALUES
(1,  85, 100, 'A'),
(2,  72, 100, 'B'),
(3,  90, 100, 'A'),
(4,  65, 100, 'B'),
(5,  55, 100, 'C'),
(6,  78, 100, 'B'),
(7,  88, 100, 'A'),
(8,  45, 100, 'D'),
(9,  92, 100, 'A'),
(10, 70, 100, 'B'),
(11, 60, 100, 'C'),
(12, 83, 100, 'A'),
(13, 50, 100, 'C');

CREATE TABLE fee_payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    semester VARCHAR(20) NOT NULL,
    total_fee DECIMAL(10,2) NOT NULL,
    paid_amount DECIMAL(10,2) DEFAULT 0,
    payment_date DATE,
    status ENUM('Paid', 'Partial', 'Unpaid') DEFAULT 'Unpaid',
    FOREIGN KEY (student_id) REFERENCES students(student_id)
);

INSERT INTO fee_payments (student_id, semester, total_fee, paid_amount, payment_date, status) VALUES
(1,  'Fall-2024', 45000, 45000, '2024-09-05', 'Paid'),
(2,  'Fall-2024', 45000, 30000, '2024-09-10', 'Partial'),
(3,  'Fall-2024', 45000, 45000, '2024-09-03', 'Paid'),
(4,  'Fall-2024', 45000, 0,     NULL,          'Unpaid'),
(6,  'Fall-2024', 45000, 45000, '2024-09-07', 'Paid'),
(7,  'Fall-2024', 45000, 20000, '2024-09-12', 'Partial'),
(8,  'Fall-2024', 45000, 45000, '2024-09-04', 'Paid'),
(9,  'Fall-2024', 45000, 0,     NULL,          'Unpaid'),
(10, 'Fall-2024', 45000, 45000, '2024-09-06', 'Paid');

SELECT 
    s.student_id,
    s.full_name,
    d.dept_name,
    fp.semester,
    fp.total_fee,
    fp.paid_amount,
    (fp.total_fee - fp.paid_amount) AS outstanding_balance,
    fp.status
FROM fee_payments fp
JOIN students s ON fp.student_id = s.student_id
JOIN departments d ON s.dept_id = d.dept_id
WHERE fp.status IN ('Unpaid', 'Partial')
ORDER BY outstanding_balance DESC;



SELECT 
    s.full_name,
    d.dept_name,
    ROUND(AVG(r.marks_obtained), 2) AS avg_marks,
    s.status
FROM students s
JOIN departments d ON s.dept_id = d.dept_id
JOIN enrollments e ON s.student_id = e.student_id
JOIN results r ON e.enrollment_id = r.enrollment_id
WHERE s.status = 'Active'
GROUP BY s.student_id, s.full_name, d.dept_name, s.status
HAVING AVG(r.marks_obtained) < 60
ORDER BY avg_marks ASC;




SELECT 
    c.course_name,
    d.dept_name,
    f.full_name             AS taught_by,
    COUNT(e.enrollment_id)  AS total_enrollments
FROM courses c
JOIN departments d ON c.dept_id = d.dept_id
JOIN faculty f ON c.faculty_id = f.faculty_id
JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name, d.dept_name, f.full_name
ORDER BY total_enrollments DESC;



DROP VIEW IF EXISTS vw_student_gpa;

CREATE VIEW vw_student_gpa AS
SELECT 
    s.student_id,
    s.full_name,
    d.dept_name,
    COUNT(r.result_id)              AS courses_taken,
    ROUND(AVG(r.marks_obtained), 2) AS avg_marks,
    CASE
        WHEN AVG(r.marks_obtained) >= 85 THEN 'A'
        WHEN AVG(r.marks_obtained) >= 70 THEN 'B'
        WHEN AVG(r.marks_obtained) >= 55 THEN 'C'
        ELSE 'D'
    END AS overall_grade
FROM students s
JOIN departments d ON s.dept_id = d.dept_id
JOIN enrollments e ON s.student_id = e.student_id
JOIN results r ON e.enrollment_id = r.enrollment_id
GROUP BY s.student_id, s.full_name, d.dept_name;



SELECT * FROM vw_student_gpa ORDER BY avg_marks DESC;


CREATE VIEW vw_fee_status AS
SELECT
    s.full_name,
    d.dept_name,
    fp.semester,
    fp.total_fee,
    fp.paid_amount,
    (fp.total_fee - fp.paid_amount) AS outstanding,
    fp.status
FROM fee_payments fp
JOIN students s ON fp.student_id = s.student_id
JOIN departments d ON s.dept_id = d.dept_id;



SELECT * FROM vw_fee_status WHERE status != 'Paid';




DELIMITER $$

CREATE PROCEDURE GetStudentReport(IN p_student_id INT)
BEGIN
    -- Student basic info
    SELECT 
        s.student_id,
        s.full_name,
        s.email,
        s.gender,
        s.admission_year,
        s.status,
        d.dept_name
    FROM students s
    JOIN departments d ON s.dept_id = d.dept_id
    WHERE s.student_id = p_student_id;

    -- Enrolled courses and results
    SELECT 
        c.course_name,
        e.semester,
        r.marks_obtained,
        r.grade
    FROM enrollments e
    JOIN courses c ON e.course_id = c.course_id
    JOIN results r ON e.enrollment_id = r.enrollment_id
    WHERE e.student_id = p_student_id;

    -- Fee status
    SELECT 
        fp.semester,
        fp.total_fee,
        fp.paid_amount,
        (fp.total_fee - fp.paid_amount) AS outstanding,
        fp.status
    FROM fee_payments fp
    WHERE fp.student_id = p_student_id;
END $$

DELIMITER ;


CALL GetStudentReport(1);
CALL GetStudentReport(4);

