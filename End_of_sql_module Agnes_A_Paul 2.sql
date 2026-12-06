DROP DATABASE IF EXISTS edutrack;
CREATE DATABASE edutrack;
USE edutrack;


CREATE TABLE departments (
    department_id   INT AUTO_INCREMENT PRIMARY KEY,
    department_name VARCHAR(100)  NOT NULL UNIQUE,
    building        VARCHAR(100)  NOT NULL,
    budget          DECIMAL(12,2) NOT NULL CHECK (budget >= 0)
);

CREATE TABLE instructors (
    instructor_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name    VARCHAR(50)   NOT NULL,
    last_name     VARCHAR(50)   NOT NULL,
    department_id INT           NOT NULL,
    hire_date     DATE          NOT NULL,
    salary        DECIMAL(10,2) NOT NULL CHECK (salary > 0),
    email         VARCHAR(100)  NOT NULL UNIQUE,
    CONSTRAINT fk_instructor_department
        FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

CREATE TABLE students (
    student_id      INT AUTO_INCREMENT PRIMARY KEY,
    first_name      VARCHAR(50)  NOT NULL,
    last_name       VARCHAR(50)  NOT NULL,
    gender          VARCHAR(10),
    date_of_birth   DATE         NOT NULL,
    department_id   INT          NOT NULL,
    enrollment_year YEAR         NOT NULL,
    gpa             DECIMAL(3,2) CHECK (gpa BETWEEN 0.00 AND 4.00),
    email           VARCHAR(100) NOT NULL UNIQUE,
    CONSTRAINT fk_student_department
        FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

CREATE TABLE courses (
    course_id     INT AUTO_INCREMENT PRIMARY KEY,
    course_name   VARCHAR(100) NOT NULL,
    department_id INT          NOT NULL,
    instructor_id INT          NOT NULL,
    credits       INT          NOT NULL CHECK (credits BETWEEN 1 AND 6),
    CONSTRAINT fk_course_department
        FOREIGN KEY (department_id) REFERENCES departments(department_id),
    CONSTRAINT fk_course_instructor
        FOREIGN KEY (instructor_id) REFERENCES instructors(instructor_id)
);

CREATE TABLE enrollments (
    enrollment_id   INT AUTO_INCREMENT PRIMARY KEY,
    student_id      INT          NOT NULL,
    course_id       INT          NOT NULL,
    semester        VARCHAR(20)  NOT NULL,
    grade_point     DECIMAL(3,2) CHECK (grade_point BETWEEN 0.00 AND 4.00),
    enrollment_date DATE         NOT NULL,
    CONSTRAINT fk_enrollment_student
        FOREIGN KEY (student_id) REFERENCES students(student_id),
    CONSTRAINT fk_enrollment_course
        FOREIGN KEY (course_id) REFERENCES courses(course_id),
    CONSTRAINT uq_student_course_semester
        UNIQUE (student_id, course_id, semester)
);





INSERT INTO departments (department_id, department_name, building, budget) VALUES
(1, 'Computer Science', 'Turing Hall', 900000),
(2, 'Mathematics', 'Euler Building', 530000),
(3, 'Business Administration', 'Drucker Hall', 1040000),
(4, 'Biology', 'Darwin Science Center', 680000),
(5, 'English', 'Austen Hall', 550000),
(6, 'Physics', 'Newton Laboratory', 820000),
(7, 'Chemistry', 'Curie Hall', 630000),
(8, 'Economics', 'Keynes Building', 980000),
(9, 'Psychology', 'Freud Center', 610000),
(10, 'Sociology', 'Weber Hall', 1110000),
(11, 'History', 'Herodotus Hall', 930000),
(12, 'Political Science', 'Locke Building', 750000),
(13, 'Civil Engineering', 'Brunel Hall', 830000),
(14, 'Mechanical Engineering', 'Watt Building', 970000),
(15, 'Electrical Engineering', 'Tesla Hall', 1080000),
(16, 'Information Systems', 'Lovelace Center', 570000),
(17, 'Accounting', 'Pacioli Hall', 690000),
(18, 'Marketing', 'Ogilvy Building', 990000),
(19, 'Nursing', 'Nightingale Hall', 1200000),
(20, 'Public Health', 'Snow Building', 720000),
(21, 'Education', 'Dewey Hall', 960000),
(22, 'Philosophy', 'Plato Hall', 390000),
(23, 'Fine Arts', 'Da Vinci Studio', 560000),
(24, 'Music', 'Bach Hall', 1180000),
(25, 'Environmental Science', 'Carson Center', 890000),
(26, 'Geography', 'Humboldt Hall', 1200000),
(27, 'Communications', 'McLuhan Building', 1130000),
(28, 'Law and Justice', 'Marshall Hall', 480000),
(29, 'Agriculture', 'Borlaug Center', 980000),
(30, 'Data Science', 'Tukey Center', 570000);


INSERT INTO instructors (instructor_id, first_name, last_name, department_id, hire_date, salary, email) VALUES
(1, 'Mason', 'Nelson', 1, '2021-08-04', 73000, 'mason.nelson@edutrack.edu'),
(2, 'Diego', 'Baker', 1, '2019-04-11', 92000, 'diego.baker@edutrack.edu'),
(3, 'Wei', 'Gray', 1, '2014-07-08', 78000, 'wei.gray@edutrack.edu'),
(4, 'Naomi', 'Brown', 1, '2016-09-11', 101000, 'naomi.brown@edutrack.edu'),
(5, 'Yusuf', 'Martin', 1, '2018-11-20', 79000, 'yusuf.martin@edutrack.edu'),
(6, 'Ingrid', 'Campbell', 2, '2012-04-12', 96000, 'ingrid.campbell@edutrack.edu'),
(7, 'Sofia', 'Turner', 2, '2018-06-23', 110000, 'sofia.turner@edutrack.edu'),
(8, 'Kevin', 'Clark', 3, '2018-04-19', 108000, 'kevin.clark@edutrack.edu'),
(9, 'Amara', 'Okafor', 3, '2008-03-15', 110000, 'amara.okafor@edutrack.edu'),
(10, 'Mei', 'Eze', 3, '2010-04-26', 83000, 'mei.eze@edutrack.edu'),
(11, 'Ingrid', 'Petrova', 3, '2023-09-14', 107000, 'ingrid.petrova@edutrack.edu'),
(12, 'Robert', 'Jackson', 3, '2017-05-09', 73000, 'robert.jackson@edutrack.edu'),
(13, 'Tariq', 'Adebayo', 4, '2023-04-07', 89000, 'tariq.adebayo@edutrack.edu'),
(14, 'Tara', 'Hughes', 4, '2018-06-25', 109000, 'tara.hughes@edutrack.edu'),
(15, 'Wanjiru', 'Ward', 4, '2020-12-24', 105000, 'wanjiru.ward@edutrack.edu'),
(16, 'Chloe', 'Eze', 4, '2009-09-05', 78000, 'chloe.eze@edutrack.edu'),
(17, 'Tara', 'Okafor', 4, '2015-08-19', 75000, 'tara.okafor@edutrack.edu'),
(18, 'Mia', 'Clark', 5, '2011-10-18', 103000, 'mia.clark@edutrack.edu'),
(19, 'Adaeze', 'Harris', 5, '2013-09-23', 85000, 'adaeze.harris@edutrack.edu'),
(20, 'Chloe', 'Grant', 6, '2008-03-02', 71000, 'chloe.grant@edutrack.edu'),
(21, 'Wanjiru', 'Adeyemi', 6, '2014-08-06', 95000, 'wanjiru.adeyemi@edutrack.edu'),
(22, 'Chinedu', 'Reed', 7, '2022-12-26', 78000, 'chinedu.reed@edutrack.edu'),
(23, 'Caleb', 'Rogers', 7, '2021-10-23', 73000, 'caleb.rogers@edutrack.edu'),
(24, 'Ruth', 'King', 8, '2020-04-25', 76000, 'ruth.king@edutrack.edu'),
(25, 'Victor', 'Smith', 8, '2011-06-22', 65000, 'victor.smith@edutrack.edu'),
(26, 'Tara', 'Collins', 9, '2009-04-20', 94000, 'tara.collins@edutrack.edu'),
(27, 'Marcus', 'Taylor', 9, '2021-06-01', 97000, 'marcus.taylor@edutrack.edu'),
(28, 'Marcus', 'Bakare', 9, '2013-04-20', 71000, 'marcus.bakare@edutrack.edu'),
(29, 'Lucas', 'Lewis', 9, '2013-01-28', 86000, 'lucas.lewis@edutrack.edu'),
(30, 'Kwame', 'Bailey', 9, '2013-06-27', 94000, 'kwame.bailey@edutrack.edu'),
(31, 'Felix', 'Green', 10, '2013-01-25', 72000, 'felix.green@edutrack.edu'),
(32, 'Hannah', 'Edwards', 11, '2013-09-23', 71000, 'hannah.edwards@edutrack.edu'),
(33, 'Maria', 'Davis', 12, '2016-04-04', 85000, 'maria.davis@edutrack.edu'),
(34, 'Helen', 'Gray', 12, '2011-07-04', 103000, 'helen.gray@edutrack.edu'),
(35, 'Kofi', 'Peterson', 13, '2013-04-01', 97000, 'kofi.peterson@edutrack.edu'),
(36, 'Laura', 'Roberts', 14, '2021-08-19', 76000, 'laura.roberts@edutrack.edu'),
(37, 'Esther', 'Young', 15, '2016-10-12', 93000, 'esther.young@edutrack.edu'),
(38, 'Nora', 'Phillips', 15, '2017-06-17', 98000, 'nora.phillips@edutrack.edu'),
(39, 'Elena', 'Hill', 16, '2015-07-26', 94000, 'elena.hill@edutrack.edu'),
(40, 'Omar', 'Tran', 16, '2022-11-18', 68000, 'omar.tran@edutrack.edu'),
(41, 'Diego', 'Adeyemi', 16, '2016-07-17', 73000, 'diego.adeyemi@edutrack.edu'),
(42, 'Omar', 'Howard', 16, '2012-02-17', 79000, 'omar.howard@edutrack.edu'),
(43, 'Isaac', 'Grant', 16, '2017-04-21', 98000, 'isaac.grant@edutrack.edu'),
(44, 'Omar', 'Mensah', 17, '2023-06-01', 103000, 'omar.mensah@edutrack.edu'),
(45, 'Daniel', 'Edwards', 17, '2018-04-25', 69000, 'daniel.edwards@edutrack.edu'),
(46, 'Ethan', 'Petrova', 18, '2014-07-06', 77000, 'ethan.petrova@edutrack.edu'),
(47, 'Chinedu', 'Thomas', 18, '2022-02-04', 102000, 'chinedu.thomas@edutrack.edu'),
(48, 'Tunde', 'Turner', 19, '2011-04-25', 102000, 'tunde.turner@edutrack.edu'),
(49, 'Ruth', 'Young', 20, '2012-12-26', 89000, 'ruth.young@edutrack.edu'),
(50, 'Zara', 'Adams', 21, '2021-06-21', 109000, 'zara.adams@edutrack.edu'),
(51, 'Marcus', 'Brooks', 22, '2008-10-09', 89000, 'marcus.brooks@edutrack.edu'),
(52, 'Joy', 'Kim', 23, '2013-09-26', 81000, 'joy.kim@edutrack.edu'),
(53, 'Esther', 'Clark', 24, '2021-12-18', 77000, 'esther.clark@edutrack.edu'),
(54, 'Zara', 'Eze', 25, '2016-01-21', 104000, 'zara.eze@edutrack.edu'),
(55, 'Maria', 'Cox', 26, '2021-01-16', 74000, 'maria.cox@edutrack.edu'),
(56, 'Mateo', 'Cook', 27, '2019-05-16', 108000, 'mateo.cook@edutrack.edu'),
(57, 'Marcus', 'Wilson', 28, '2017-03-13', 106000, 'marcus.wilson@edutrack.edu'),
(58, 'Mateo', 'Rivera', 29, '2023-06-06', 69000, 'mateo.rivera@edutrack.edu'),
(59, 'Robert', 'Mensah', 30, '2022-08-11', 104000, 'robert.mensah@edutrack.edu'),
(60, 'Grace', 'Martin', 30, '2021-01-10', 107000, 'grace.martin@edutrack.edu');

INSERT INTO students (student_id, first_name, last_name, gender, date_of_birth, department_id, enrollment_year, gpa, email) VALUES
(1, 'Liam', 'Scott', 'Male', '2003-05-26', 19, 2022, 3.06, 'liam.scott@student.edutrack.edu'),
(2, 'Amara', 'Bell', 'Female', '2005-07-07', 16, 2023, 3.24, 'amara.bell@student.edutrack.edu'),
(3, 'Zara', 'Campbell', 'Female', '2001-04-04', 1, 2022, 2.86, 'zara.campbell@student.edutrack.edu'),
(4, 'Liam', 'Richardson', 'Male', '2003-04-05', 8, 2024, 3.72, 'liam.richardson@student.edutrack.edu'),
(5, 'Tara', 'Parker', 'Female', '2002-08-24', 9, 2023, 3.22, 'tara.parker@student.edutrack.edu'),
(6, 'Tariq', 'Jackson', 'Male', '2001-11-28', 29, 2021, 3.33, 'tariq.jackson@student.edutrack.edu'),
(7, 'Lucas', 'Green', 'Male', '2002-12-25', 25, 2023, 3.40, 'lucas.green@student.edutrack.edu'),
(8, 'Ibrahim', 'Roberts', 'Male', '2004-01-08', 10, 2022, 2.41, 'ibrahim.roberts@student.edutrack.edu'),
(9, 'Kevin', 'Walker', 'Male', '2001-01-04', 3, 2021, 2.58, 'kevin.walker@student.edutrack.edu'),
(10, 'Bianca', 'Grant', 'Female', '2004-05-27', 20, 2022, 4.00, 'bianca.grant@student.edutrack.edu'),
(11, 'Henry', 'Cox', 'Male', '2004-06-09', 8, 2022, 3.37, 'henry.cox@student.edutrack.edu'),
(12, 'Emeka', 'Ramirez', 'Male', '2005-06-09', 20, 2024, 2.40, 'emeka.ramirez@student.edutrack.edu'),
(13, 'Ingrid', 'Ramirez', 'Female', '2002-04-11', 7, 2021, 3.91, 'ingrid.ramirez@student.edutrack.edu'),
(14, 'Henry', 'White', 'Male', '2002-11-15', 4, 2021, 3.52, 'henry.white@student.edutrack.edu'),
(15, 'Laura', 'Eze', 'Female', '2005-11-14', 9, 2023, 3.24, 'laura.eze@student.edutrack.edu'),
(16, 'James', 'Ramirez', 'Male', '2003-08-01', 7, 2022, 2.45, 'james.ramirez@student.edutrack.edu'),
(17, 'Fatima', 'Parker', 'Female', '2001-07-27', 16, 2022, 3.01, 'fatima.parker@student.edutrack.edu'),
(18, 'Elijah', 'Khan', 'Male', '2003-10-05', 18, 2023, 2.80, 'elijah.khan@student.edutrack.edu'),
(19, 'Benjamin', 'Campbell', 'Male', '2005-10-07', 2, 2023, 3.37, 'benjamin.campbell@student.edutrack.edu'),
(20, 'Daniel', 'Evans', 'Male', '2002-12-15', 9, 2023, 3.38, 'daniel.evans@student.edutrack.edu'),
(21, 'Wei', 'Ramos', 'Male', '2004-03-08', 5, 2023, 2.36, 'wei.ramos@student.edutrack.edu'),
(22, 'Noah', 'Cooper', 'Male', '2003-01-10', 9, 2023, 2.48, 'noah.cooper@student.edutrack.edu'),
(23, 'Joy', 'Grant', 'Female', '2002-11-26', 4, 2023, 3.31, 'joy.grant@student.edutrack.edu'),
(24, 'Ingrid', 'Richardson', 'Female', '2004-10-07', 25, 2022, 2.80, 'ingrid.richardson@student.edutrack.edu'),
(25, 'Michael', 'Clarke', 'Male', '2005-03-16', 9, 2023, 2.93, 'michael.clarke@student.edutrack.edu'),
(26, 'Jonas', 'Adams', 'Male', '2003-02-18', 21, 2022, 2.82, 'jonas.adams@student.edutrack.edu'),
(27, 'Wanjiru', 'Bailey', 'Female', '2005-03-03', 16, 2024, 3.19, 'wanjiru.bailey@student.edutrack.edu'),
(28, 'Hiro', 'Green', 'Male', '2001-03-15', 16, 2022, 3.46, 'hiro.green@student.edutrack.edu'),
(29, 'Lily', 'Rogers', 'Female', '2006-01-14', 2, 2024, 3.05, 'lily.rogers@student.edutrack.edu'),
(30, 'Amara', 'Lewis', 'Female', '2002-02-04', 16, 2021, 3.87, 'amara.lewis@student.edutrack.edu'),
(31, 'Noah', 'Harris', 'Male', '2001-04-16', 12, 2022, 3.32, 'noah.harris@student.edutrack.edu'),
(32, 'Diego', 'Grant', 'Male', '2003-06-11', 1, 2024, 3.57, 'diego.grant@student.edutrack.edu'),
(33, 'Sanjay', 'Wright', 'Male', '2004-05-24', 30, 2022, 3.32, 'sanjay.wright@student.edutrack.edu'),
(34, 'Naomi', 'Campbell', 'Female', '2004-07-06', 27, 2023, 3.00, 'naomi.campbell@student.edutrack.edu'),
(35, 'Michael', 'Clark', 'Male', '2006-03-08', 8, 2024, 3.25, 'michael.clark@student.edutrack.edu'),
(36, 'Wanjiru', 'Ramirez', 'Female', '2003-04-02', 9, 2024, 3.11, 'wanjiru.ramirez@student.edutrack.edu'),
(37, 'Fatima', 'Liu', 'Female', '2004-11-27', 19, 2023, 3.53, 'fatima.liu@student.edutrack.edu'),
(38, 'Kavya', 'Bakare', 'Female', '2004-11-17', 19, 2023, 3.22, 'kavya.bakare@student.edutrack.edu'),
(39, 'Mason', 'Peterson', 'Male', '2002-06-14', 21, 2023, 3.06, 'mason.peterson@student.edutrack.edu'),
(40, 'Elijah', 'Petrova', 'Male', '2004-09-19', 20, 2022, 3.31, 'elijah.petrova@student.edutrack.edu'),
(41, 'Felix', 'Eze', 'Male', '2005-11-13', 1, 2024, 3.09, 'felix.eze@student.edutrack.edu'),
(42, 'Hannah', 'White', 'Female', '2004-03-10', 4, 2024, 3.31, 'hannah.white@student.edutrack.edu'),
(43, 'Aaliyah', 'Mitchell', 'Female', '2004-01-09', 8, 2022, 4.00, 'aaliyah.mitchell@student.edutrack.edu'),
(44, 'Laura', 'Richardson', 'Female', '2001-03-19', 3, 2022, 3.45, 'laura.richardson@student.edutrack.edu'),
(45, 'Isabella', 'Adebayo', 'Female', '2005-10-28', 1, 2023, 3.06, 'isabella.adebayo@student.edutrack.edu'),
(46, 'Isaac', 'Anderson', 'Male', '2005-09-04', 20, 2023, 3.54, 'isaac.anderson@student.edutrack.edu'),
(47, 'Joy', 'Parker', 'Female', '2001-02-04', 2, 2021, 3.54, 'joy.parker@student.edutrack.edu'),
(48, 'Amara', 'Ramos', 'Female', '2005-08-16', 23, 2023, 3.27, 'amara.ramos@student.edutrack.edu'),
(49, 'Benjamin', 'Roberts', 'Male', '2003-07-06', 8, 2022, 2.00, 'benjamin.roberts@student.edutrack.edu'),
(50, 'Laura', 'Liu', 'Female', '2003-07-24', 1, 2023, 3.20, 'laura.liu@student.edutrack.edu'),
(51, 'Rosa', 'Campbell', 'Female', '2002-01-28', 18, 2023, 4.00, 'rosa.campbell@student.edutrack.edu'),
(52, 'Tunde', 'Campbell', 'Male', '2002-05-23', 4, 2021, 3.18, 'tunde.campbell@student.edutrack.edu'),
(53, 'Selin', 'Phillips', 'Female', '2003-04-28', 5, 2024, 3.65, 'selin.phillips@student.edutrack.edu'),
(54, 'Emma', 'Harris', 'Female', '2006-11-01', 8, 2024, 2.95, 'emma.harris@student.edutrack.edu'),
(55, 'Oliver', 'Mensah', 'Male', '2002-07-09', 4, 2023, 3.85, 'oliver.mensah@student.edutrack.edu'),
(56, 'Ruth', 'Gray', 'Female', '2004-08-14', 14, 2022, 3.42, 'ruth.gray@student.edutrack.edu'),
(57, 'Priya', 'Wilson', 'Female', '2003-06-03', 25, 2024, 2.87, 'priya.wilson@student.edutrack.edu'),
(58, 'Kofi', 'Young', 'Male', '2006-05-16', 8, 2024, 3.82, 'kofi.young@student.edutrack.edu'),
(59, 'Mei', 'Edwards', 'Female', '2001-06-13', 9, 2022, 3.32, 'mei.edwards@student.edutrack.edu'),
(60, 'Yusuf', 'Mitchell', 'Male', '2004-02-03', 9, 2022, 3.24, 'yusuf.mitchell@student.edutrack.edu'),
(61, 'Ava', 'Nelson', 'Female', '2004-09-26', 17, 2024, 3.03, 'ava.nelson@student.edutrack.edu'),
(62, 'Emma', 'Jackson', 'Female', '2001-01-19', 18, 2021, 2.91, 'emma.jackson@student.edutrack.edu'),
(63, 'Laura', 'Grant', 'Female', '2004-12-14', 28, 2022, 2.26, 'laura.grant@student.edutrack.edu'),
(64, 'Andre', 'Scott', 'Male', '2003-08-14', 18, 2022, 3.34, 'andre.scott@student.edutrack.edu'),
(65, 'Rosa', 'Okonkwo', 'Female', '2000-02-15', 21, 2021, 3.48, 'rosa.okonkwo@student.edutrack.edu'),
(66, 'Priya', 'Tran', 'Female', '2002-12-13', 2, 2021, 3.24, 'priya.tran@student.edutrack.edu'),
(67, 'Amara', 'Morris', 'Female', '2005-06-12', 19, 2023, 2.82, 'amara.morris@student.edutrack.edu'),
(68, 'Kavya', 'Parker', 'Female', '2004-12-22', 16, 2022, 3.41, 'kavya.parker@student.edutrack.edu'),
(69, 'Adaeze', 'Allen', 'Female', '2001-12-23', 10, 2022, 2.74, 'adaeze.allen@student.edutrack.edu'),
(70, 'Oliver', 'Carter', 'Male', '2005-05-17', 2, 2023, 3.15, 'oliver.carter@student.edutrack.edu'),
(71, 'Lucas', 'Martin', 'Male', '2005-11-13', 28, 2023, 2.66, 'lucas.martin@student.edutrack.edu'),
(72, 'James', 'Martin', 'Male', '2002-08-26', 5, 2021, 2.91, 'james.martin@student.edutrack.edu'),
(73, 'Yuki', 'Torres', 'Female', '2003-08-14', 12, 2023, 3.46, 'yuki.torres@student.edutrack.edu'),
(74, 'Yusuf', 'Turner', 'Male', '2004-02-24', 8, 2024, 3.54, 'yusuf.turner@student.edutrack.edu'),
(75, 'Michael', 'Hill', 'Male', '2002-06-26', 3, 2022, 3.37, 'michael.hill@student.edutrack.edu'),
(76, 'Aaliyah', 'Eze', 'Female', '2003-11-24', 7, 2022, 3.93, 'aaliyah.eze@student.edutrack.edu'),
(77, 'Ingrid', 'Liu', 'Female', '2003-04-14', 30, 2022, 3.15, 'ingrid.liu@student.edutrack.edu'),
(78, 'Marcus', 'Reed', 'Male', '2003-12-01', 8, 2022, 3.32, 'marcus.reed@student.edutrack.edu'),
(79, 'Mateo', 'Ramos', 'Male', '2001-12-10', 3, 2021, 3.43, 'mateo.ramos@student.edutrack.edu'),
(80, 'Mateo', 'Adeyemi', 'Male', '2001-11-28', 17, 2022, 3.05, 'mateo.adeyemi@student.edutrack.edu'),
(81, 'Mia', 'Harris', 'Female', '2002-08-27', 2, 2022, 3.41, 'mia.harris@student.edutrack.edu'),
(82, 'Hiro', 'Walker', 'Male', '2005-03-17', 9, 2023, 2.77, 'hiro.walker@student.edutrack.edu'),
(83, 'Wanjiru', 'Adams', 'Female', '2004-04-05', 16, 2022, 3.10, 'wanjiru.adams@student.edutrack.edu'),
(84, 'Maria', 'Khan', 'Female', '2004-12-02', 11, 2024, 3.02, 'maria.khan@student.edutrack.edu'),
(85, 'Aisha', 'White', 'Female', '2004-12-24', 4, 2024, 3.29, 'aisha.white@student.edutrack.edu'),
(86, 'Mia', 'Watson', 'Female', '2006-05-28', 2, 2024, 2.57, 'mia.watson@student.edutrack.edu'),
(87, 'Zara', 'Anderson', 'Female', '2002-04-17', 10, 2023, 3.55, 'zara.anderson@student.edutrack.edu'),
(88, 'Elena', 'Walker', 'Female', '2001-05-22', 5, 2021, 3.45, 'elena.walker@student.edutrack.edu'),
(89, 'Isaac', 'Watson', 'Male', '2005-06-28', 4, 2023, 3.47, 'isaac.watson@student.edutrack.edu'),
(90, 'Jonas', 'Harris', 'Male', '2002-12-26', 9, 2023, 2.58, 'jonas.harris@student.edutrack.edu'),
(91, 'James', 'Howard', 'Male', '2005-08-28', 1, 2023, 3.16, 'james.howard@student.edutrack.edu'),
(92, 'Joy', 'Nelson', 'Female', '2005-09-06', 8, 2023, 3.66, 'joy.nelson@student.edutrack.edu'),
(93, 'Yusuf', 'Brown', 'Male', '2002-12-23', 16, 2023, 2.84, 'yusuf.brown@student.edutrack.edu'),
(94, 'Victor', 'Peterson', 'Male', '2004-06-09', 12, 2022, 2.14, 'victor.peterson@student.edutrack.edu'),
(95, 'Helen', 'Peterson', 'Female', '2003-11-12', 2, 2024, 2.53, 'helen.peterson@student.edutrack.edu'),
(96, 'Emma', 'Khan', 'Female', '2002-08-05', 23, 2022, 2.95, 'emma.khan@student.edutrack.edu'),
(97, 'Esther', 'Allen', 'Female', '2001-11-01', 20, 2022, 2.44, 'esther.allen@student.edutrack.edu'),
(98, 'Selin', 'Harris', 'Female', '2002-04-13', 16, 2021, 3.52, 'selin.harris@student.edutrack.edu'),
(99, 'Chidinma', 'Adebayo', 'Female', '2002-02-11', 16, 2022, 3.28, 'chidinma.adebayo@student.edutrack.edu'),
(100, 'Isaac', 'Adeyemi', 'Male', '2004-11-09', 4, 2024, 3.52, 'isaac.adeyemi@student.edutrack.edu');


INSERT INTO courses (course_id, course_name, department_id, instructor_id, credits) VALUES
(1, 'Introduction to Programming', 1, 1, 4),
(2, 'Database Systems', 1, 2, 2),
(3, 'Data Structures', 1, 3, 4),
(4, 'Calculus I', 2, 6, 2),
(5, 'Linear Algebra', 2, 7, 4),
(6, 'Principles of Management', 3, 8, 3),
(7, 'Business Ethics', 3, 9, 3),
(8, 'Operations Management', 3, 10, 3),
(9, 'Cell Biology', 4, 13, 4),
(10, 'Genetics', 4, 14, 4),
(11, 'Human Anatomy', 4, 15, 4),
(12, 'Creative Writing', 5, 18, 4),
(13, 'Modern Literature', 5, 19, 3),
(14, 'Classical Mechanics', 6, 20, 4),
(15, 'Electromagnetism', 6, 21, 4),
(16, 'General Chemistry', 7, 22, 4),
(17, 'Organic Chemistry', 7, 23, 3),
(18, 'Microeconomics', 8, 24, 4),
(19, 'Macroeconomics', 8, 25, 4),
(20, 'Introduction to Psychology', 9, 26, 4),
(21, 'Cognitive Psychology', 9, 27, 3),
(22, 'Social Theory', 10, 31, 3),
(23, 'World History', 11, 32, 3),
(24, 'Comparative Politics', 12, 33, 4),
(25, 'International Relations', 12, 34, 2),
(26, 'Structural Analysis', 13, 35, 4),
(27, 'Thermodynamics', 14, 36, 3),
(28, 'Circuit Analysis', 15, 37, 4),
(29, 'Digital Electronics', 15, 38, 4),
(30, 'Systems Analysis', 16, 39, 4),
(31, 'Web Development', 16, 40, 3),
(32, 'Financial Accounting', 17, 44, 4),
(33, 'Managerial Accounting', 17, 45, 3),
(34, 'Principles of Marketing', 18, 46, 3),
(35, 'Consumer Behavior', 18, 47, 4),
(36, 'Fundamentals of Nursing', 19, 48, 3),
(37, 'Epidemiology', 20, 49, 3),
(38, 'Educational Psychology', 21, 50, 3),
(39, 'Introduction to Ethics', 22, 51, 2),
(40, 'Drawing and Design', 23, 52, 3),
(41, 'Music Theory', 24, 53, 4),
(42, 'Ecology', 25, 54, 4),
(43, 'Human Geography', 26, 55, 4),
(44, 'Media and Society', 27, 56, 3),
(45, 'Criminal Law', 28, 57, 3),
(46, 'Soil Science', 29, 58, 3),
(47, 'Statistics', 30, 59, 3),
(48, 'Machine Learning', 30, 60, 2);

INSERT INTO enrollments (enrollment_id, student_id, course_id, semester, grade_point, enrollment_date) VALUES
(1, 3, 1, 'Fall 2023', 3.00, '2023-08-21'),
(2, 91, 2, 'Fall 2024', 3.70, '2024-08-20'),
(3, 45, 3, 'Fall 2023', 4.00, '2023-08-23'),
(4, 19, 4, 'Fall 2023', 3.30, '2023-08-21'),
(5, 70, 5, 'Fall 2023', 2.70, '2023-08-23'),
(6, 79, 6, 'Fall 2024', 3.00, '2024-08-23'),
(7, 79, 7, 'Spring 2024', 4.00, '2024-01-13'),
(8, 44, 8, 'Spring 2024', 3.30, '2024-01-10'),
(9, 14, 9, 'Fall 2024', 3.30, '2024-08-23'),
(10, 100, 10, 'Spring 2024', 3.70, '2024-01-11'),
(11, 100, 11, 'Fall 2024', 3.00, '2024-08-21'),
(12, 53, 12, 'Spring 2024', 3.70, '2024-01-13'),
(13, 54, 13, 'Spring 2024', 2.30, '2024-01-14'),
(14, 25, 14, 'Fall 2024', 3.30, '2024-08-20'),
(15, 62, 15, 'Spring 2024', 3.30, '2024-01-13'),
(16, 76, 16, 'Spring 2024', 3.30, '2024-01-13'),
(17, 13, 17, 'Fall 2023', 4.00, '2023-08-21'),
(18, 74, 18, 'Fall 2024', 3.00, '2024-08-23'),
(19, 79, 19, 'Fall 2023', 3.30, '2023-08-21'),
(20, 59, 20, 'Fall 2024', 3.00, '2024-08-20'),
(21, 13, 21, 'Fall 2023', 3.30, '2023-08-25'),
(22, 87, 22, 'Fall 2023', 4.00, '2023-08-22'),
(23, 84, 23, 'Fall 2024', 3.00, '2024-08-20'),
(24, 94, 24, 'Spring 2024', 1.70, '2024-01-11'),
(25, 29, 25, 'Fall 2024', 4.00, '2024-08-22'),
(26, 10, 26, 'Spring 2024', 4.00, '2024-01-14'),
(27, 56, 27, 'Fall 2024', 3.30, '2024-08-22'),
(28, 27, 28, 'Spring 2024', 3.30, '2024-01-14'),
(29, 2, 29, 'Spring 2024', 3.00, '2024-01-13'),
(30, 68, 30, 'Fall 2023', 3.30, '2023-08-21'),
(31, 83, 31, 'Fall 2023', 3.00, '2023-08-24'),
(32, 80, 32, 'Fall 2024', 2.70, '2024-08-19'),
(33, 91, 33, 'Fall 2024', 3.30, '2024-08-23'),
(34, 64, 34, 'Spring 2024', 3.30, '2024-01-10'),
(35, 64, 35, 'Fall 2024', 2.70, '2024-08-20'),
(36, 37, 36, 'Fall 2024', 3.70, '2024-08-19'),
(37, 46, 37, 'Spring 2024', 2.70, '2024-01-12'),
(38, 39, 38, 'Fall 2024', 3.30, '2024-08-19'),
(39, 94, 39, 'Spring 2024', 2.30, '2024-01-11'),
(40, 48, 40, 'Fall 2024', 3.30, '2024-08-21'),
(41, 79, 41, 'Spring 2024', 3.30, '2024-01-13'),
(42, 73, 42, 'Fall 2024', 3.00, '2024-08-19'),
(43, 30, 43, 'Spring 2024', 3.30, '2024-01-10'),
(44, 100, 44, 'Fall 2024', 3.70, '2024-08-23'),
(45, 63, 45, 'Spring 2024', 2.30, '2024-01-14'),
(46, 43, 46, 'Fall 2023', 3.70, '2023-08-24'),
(47, 33, 47, 'Fall 2024', 3.70, '2024-08-23'),
(48, 82, 48, 'Spring 2024', 2.70, '2024-01-12'),
(49, 3, 2, 'Fall 2023', 3.30, '2023-08-22'),
(50, 98, 30, 'Spring 2024', 3.70, '2024-01-12'),
(51, 21, 12, 'Fall 2024', 2.70, '2024-08-21'),
(52, 100, 10, 'Fall 2024', 4.00, '2024-08-22'),
(53, 51, 41, 'Fall 2024', 4.00, '2024-08-23'),
(54, 80, 26, 'Fall 2024', 3.00, '2024-08-21'),
(55, 61, 33, 'Fall 2024', 3.70, '2024-08-22'),
(56, 64, 6, 'Fall 2024', 3.30, '2024-08-21'),
(57, 79, 7, 'Fall 2024', 3.30, '2024-08-23'),
(58, 41, 3, 'Spring 2024', 3.70, '2024-01-13'),
(59, 56, 36, 'Spring 2024', 4.00, '2024-01-13'),
(60, 28, 47, 'Fall 2023', 3.30, '2023-08-22'),
(61, 48, 40, 'Spring 2024', 2.70, '2024-01-10'),
(62, 64, 35, 'Fall 2023', 3.70, '2023-08-21'),
(63, 42, 10, 'Fall 2024', 3.30, '2024-08-20'),
(64, 77, 48, 'Fall 2023', 4.00, '2023-08-21'),
(65, 16, 17, 'Fall 2024', 2.30, '2024-08-21'),
(66, 5, 40, 'Fall 2023', 3.30, '2023-08-23'),
(67, 55, 43, 'Fall 2023', 3.70, '2023-08-25'),
(68, 68, 5, 'Spring 2024', 3.30, '2024-01-13'),
(69, 90, 21, 'Spring 2024', 3.00, '2024-01-11'),
(70, 81, 7, 'Spring 2024', 4.00, '2024-01-12'),
(71, 56, 4, 'Fall 2024', 3.70, '2024-08-19'),
(72, 11, 45, 'Fall 2024', 2.70, '2024-08-23'),
(73, 20, 21, 'Fall 2023', 3.30, '2023-08-21'),
(74, 66, 4, 'Fall 2024', 4.00, '2024-08-22'),
(75, 89, 29, 'Fall 2024', 3.30, '2024-08-19'),
(76, 77, 41, 'Fall 2024', 2.70, '2024-08-20'),
(77, 9, 7, 'Fall 2024', 2.70, '2024-08-21'),
(78, 91, 1, 'Fall 2024', 3.00, '2024-08-23'),
(79, 18, 35, 'Spring 2024', 3.70, '2024-01-10'),
(80, 64, 34, 'Fall 2023', 3.00, '2023-08-22'),
(81, 38, 36, 'Spring 2024', 3.70, '2024-01-11'),
(82, 31, 13, 'Fall 2024', 4.00, '2024-08-21'),
(83, 71, 42, 'Fall 2024', 3.30, '2024-08-23'),
(84, 20, 26, 'Fall 2024', 2.30, '2024-08-19'),
(85, 23, 9, 'Fall 2024', 4.00, '2024-08-19'),
(86, 14, 11, 'Fall 2023', 3.70, '2023-08-21'),
(87, 23, 11, 'Fall 2023', 4.00, '2023-08-23'),
(88, 85, 11, 'Spring 2024', 3.00, '2024-01-10'),
(89, 67, 36, 'Fall 2024', 2.30, '2024-08-23'),
(90, 33, 44, 'Fall 2024', 3.30, '2024-08-20'),
(91, 80, 33, 'Fall 2024', 2.70, '2024-08-22'),
(92, 73, 25, 'Fall 2024', 4.00, '2024-08-22'),
(93, 44, 7, 'Spring 2024', 3.00, '2024-01-11'),
(94, 31, 18, 'Spring 2024', 2.70, '2024-01-13'),
(95, 87, 22, 'Fall 2024', 3.70, '2024-08-23'),
(96, 90, 20, 'Spring 2024', 2.30, '2024-01-13'),
(97, 57, 42, 'Spring 2024', 3.30, '2024-01-11'),
(98, 68, 32, 'Fall 2024', 3.70, '2024-08-21'),
(99, 18, 14, 'Fall 2024', 2.70, '2024-08-19'),
(100, 88, 13, 'Fall 2024', 4.00, '2024-08-22');


--- Questions Section -----

-- Question 1: Students who enrolled in 2022, sorted by last name
SELECT s.student_id,
       CONCAT(s.first_name, ' ', s.last_name) AS full_name,
       s.email,
       d.department_name AS major,
       s.enrollment_year,
       s.gpa
FROM students s
JOIN departments d ON d.department_id = s.department_id
WHERE s.enrollment_year = 2022
ORDER BY s.last_name;


-- Question 3: Average GPA per department
SELECT d.department_id,
       d.department_name,
       COUNT(s.student_id) AS student_count,
       ROUND(AVG(s.gpa), 2) AS avg_gpa
FROM departments d
JOIN students s ON s.department_id = d.department_id
GROUP BY d.department_id, d.department_name
ORDER BY avg_gpa DESC;

-- Question 4: Departments with more than 4 instructors
SELECT d.department_id,
       d.department_name,
       d.building,
       COUNT(i.instructor_id) AS instructor_count
FROM departments d
JOIN instructors i ON i.department_id = d.department_id
GROUP BY d.department_id, d.department_name, d.building
HAVING COUNT(i.instructor_id) > 4
ORDER BY instructor_count DESC;

-- Question 5: Student + course names for Fall 2024
SELECT s.student_id,
       CONCAT(s.first_name, ' ', s.last_name) AS student_name,
       c.course_id,
       c.course_name,
       e.semester,
       e.grade_point
FROM enrollments e
JOIN students s ON s.student_id = e.student_id
JOIN courses c ON c.course_id = e.course_id
WHERE e.semester = 'Fall 2024'
ORDER BY s.last_name;

-- Question 6: Per instructor, distinct courses taught and total students enrolled
SELECT i.instructor_id,
       CONCAT(i.first_name, ' ', i.last_name) AS instructor_name,
       d.department_name,
       COUNT(DISTINCT c.course_id) AS course_count,
       COUNT(e.enrollment_id) AS total_enrollment_count
FROM instructors i
JOIN departments d ON d.department_id = i.department_id
LEFT JOIN courses c ON c.instructor_id = i.instructor_id
LEFT JOIN enrollments e ON e.course_id = c.course_id
GROUP BY i.instructor_id, instructor_name, d.department_name
ORDER BY total_enrollment_count DESC;

-- Question 7: Students with GPA above the college-wide average
SELECT s.student_id,
       CONCAT(s.first_name, ' ', s.last_name) AS student_name,
       d.department_name,
       s.enrollment_year,
       s.gpa
FROM students s
JOIN departments d ON d.department_id = s.department_id
WHERE s.gpa > (SELECT AVG(gpa) FROM students)
ORDER BY s.gpa DESC;

-- Question 9: CTE — courses whose average grade_point is above 3.0
WITH course_avg AS (
    SELECT course_id, AVG(grade_point) AS avg_grade, COUNT(*) AS students_enrolled
    FROM enrollments
    GROUP BY course_id
)
SELECT c.course_id,
       c.course_name,
       d.department_name,
       CONCAT(i.first_name, ' ', i.last_name) AS instructor_name,
       ca.students_enrolled,
       ROUND(ca.avg_grade, 2) AS avg_grade_point
FROM course_avg ca
JOIN courses c ON c.course_id = ca.course_id
JOIN departments d ON d.department_id = c.department_id
JOIN instructors i ON i.instructor_id = c.instructor_id
WHERE ca.avg_grade > 3.0
ORDER BY avg_grade_point DESC;
