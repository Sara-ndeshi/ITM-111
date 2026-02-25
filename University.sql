-- MySQL Workbench Forward Engineering
SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema university
-- -----------------------------------------------------
DROP SCHEMA IF EXISTS `university` ;
CREATE SCHEMA IF NOT EXISTS `university` DEFAULT CHARACTER SET utf8 ;
USE `university` ;

-- -----------------------------------------------------
-- Table `university`.`college`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `university`.`college` (
  `college_id` INT NOT NULL AUTO_INCREMENT,
  `college_name` VARCHAR(100) NOT NULL,
  PRIMARY KEY (`college_id`))
ENGINE = InnoDB;

-- -----------------------------------------------------
-- Table `university`.`department`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `university`.`department` (
  `department_id` INT NOT NULL AUTO_INCREMENT,
  `dept_name` VARCHAR(100) NOT NULL,
  `dept_code` VARCHAR(10) NOT NULL,
  `college_id` INT NOT NULL,
  PRIMARY KEY (`department_id`),
  CONSTRAINT `fk_dept_college` FOREIGN KEY (`college_id`) REFERENCES `university`.`college` (`college_id`))
ENGINE = InnoDB;

-- -----------------------------------------------------
-- Table `university`.`course`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `university`.`course` (
  `course_id` INT NOT NULL AUTO_INCREMENT,
  `course_num` VARCHAR(10) NOT NULL,
  `course_title` VARCHAR(100) NOT NULL,
  `credits` INT NOT NULL,
  `department_id` INT NOT NULL,
  PRIMARY KEY (`course_id`),
  CONSTRAINT `fk_course_dept` FOREIGN KEY (`department_id`) REFERENCES `university`.`department` (`department_id`))
ENGINE = InnoDB;

-- -----------------------------------------------------
-- Table `university`.`term`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `university`.`term` (
  `term_id` INT NOT NULL AUTO_INCREMENT,
  `term_name` VARCHAR(20) NOT NULL,
  `term_year` YEAR NOT NULL,
  PRIMARY KEY (`term_id`))
ENGINE = InnoDB;

-- -----------------------------------------------------
-- Table `university`.`faculty`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `university`.`faculty` (
  `faculty_id` INT NOT NULL AUTO_INCREMENT,
  `fname` VARCHAR(45) NOT NULL,
  `lname` VARCHAR(45) NOT NULL,
  `department_id` INT NOT NULL,
  PRIMARY KEY (`faculty_id`),
  CONSTRAINT `fk_faculty_dept` FOREIGN KEY (`department_id`) REFERENCES `university`.`department` (`department_id`))
ENGINE = InnoDB;

-- -----------------------------------------------------
-- Table `university`.`student`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `university`.`student` (
  `student_id` INT NOT NULL AUTO_INCREMENT,
  `fname` VARCHAR(45) NOT NULL,
  `lname` VARCHAR(45) NOT NULL,
  `gender` ENUM('F', 'M') NOT NULL,
  `city` VARCHAR(45) NOT NULL,
  `state` CHAR(2) NOT NULL,
  `dob` DATE NOT NULL,
  PRIMARY KEY (`student_id`))
ENGINE = InnoDB;

-- -----------------------------------------------------
-- Table `university`.`section`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `university`.`section` (
  `section_id` INT NOT NULL AUTO_INCREMENT,
  `section_num` INT NOT NULL,
  `capacity` INT NOT NULL,
  `course_id` INT NOT NULL,
  `term_id` INT NOT NULL,
  `faculty_id` INT NOT NULL,
  PRIMARY KEY (`section_id`),
  CONSTRAINT `fk_sec_course` FOREIGN KEY (`course_id`) REFERENCES `university`.`course` (`course_id`),
  CONSTRAINT `fk_sec_term` FOREIGN KEY (`term_id`) REFERENCES `university`.`term` (`term_id`),
  CONSTRAINT `fk_sec_faculty` FOREIGN KEY (`faculty_id`) REFERENCES `university`.`faculty` (`faculty_id`))
ENGINE = InnoDB;

-- -----------------------------------------------------
-- Table `university`.`enrollment`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `university`.`enrollment` (
  `student_id` INT NOT NULL,
  `section_id` INT NOT NULL,
  PRIMARY KEY (`student_id`, `section_id`),
  CONSTRAINT `fk_enrol_student` FOREIGN KEY (`student_id`) REFERENCES `university`.`student` (`student_id`),
  CONSTRAINT `fk_enrol_section` FOREIGN KEY (`section_id`) REFERENCES `university`.`section` (`section_id`))
ENGINE = InnoDB;

SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;


-- =====================================================
-- PART 2: LOAD DATA
-- =====================================================
USE university;

-- Clean start to avoid Duplicate Entry errors
SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE enrollment; TRUNCATE TABLE section; TRUNCATE TABLE student;
TRUNCATE TABLE faculty; TRUNCATE TABLE term; TRUNCATE TABLE course;
TRUNCATE TABLE department; TRUNCATE TABLE college;
SET FOREIGN_KEY_CHECKS = 1;

-- 1. Colleges
INSERT INTO college (college_name) VALUES 
('College of Physical Science and Engineering'),
('College of Business and Communication'),
('College of Language and Letters');

-- 2. Departments
INSERT INTO department (dept_name, dept_code, college_id) VALUES 
('Computer Information Technology', 'CIT', 1),
('Economics', 'ECON', 2),
('Humanities and Philosophy', 'HUM', 3);

-- 3. Courses
INSERT INTO course (course_num, course_title, credits, department_id) VALUES 
('111', 'Intro to Databases', 3, 1),
('388', 'Econometrics', 4, 2),
('150', 'Micro Economics', 3, 2),
('376', 'Classical Heritage', 2, 3);

-- 4. Terms
INSERT INTO term (term_name, term_year) VALUES 
('Fall', 2019), 
('Winter', 2018);

-- 5. Faculty
INSERT INTO faculty (fname, lname, department_id) VALUES 
('Marty', 'Morring', 1), 
('Nate', 'Norris', 2), 
('Ben', 'Barrus', 2), 
('John', 'Jensen', 3), 
('Bill', 'Barney', 1);

-- 6. Students
INSERT INTO student (fname, lname, gender, city, state, dob) VALUES 
('Paul', 'Miller', 'M', 'Dallas', 'TX', '1996-02-22'),
('Katie', 'Smith', 'F', 'Provo', 'UT', '1995-07-22'),
('Kelly', 'Jones', 'F', 'Provo', 'UT', '1998-06-22'),
('Devon', 'Merrill', 'M', 'Mesa', 'AZ', '2000-07-22'),
('Mandy', 'Murdock', 'F', 'Topeka', 'KS', '1996-11-22'),
('Alece', 'Adams', 'F', 'Rigby', 'ID', '1997-05-22'),
('Bryce', 'Carlson', 'M', 'Bozeman', 'MT', '1997-11-22'),
('Preston', 'Larsen', 'M', 'Decatur', 'TN', '1996-09-22'),
('Julia', 'Madsen', 'F', 'Rexburg', 'ID', '1998-09-22'),
('Susan', 'Sorensen', 'F', 'Mesa', 'AZ', '1998-08-09');

-- 7. Sections
INSERT INTO section (section_num, capacity, course_id, term_id, faculty_id) VALUES 
(1, 30, 1, 1, 1), (1, 50, 3, 1, 2), (2, 50, 3, 1, 2), (1, 35, 2, 1, 3), (1, 30, 4, 1, 4),
(2, 30, 1, 2, 1), (3, 35, 1, 2, 5), (1, 50, 3, 2, 2), (2, 50, 3, 2, 2), (1, 30, 4, 2, 4);

-- 8. Enrollments 
INSERT INTO enrollment (student_id, section_id) VALUES 
(1, 1), (1, 3), (2, 4), (3, 4), (4, 5), (5, 4), (5, 5), -- Fall 2019 (7 records)
(6, 7), (7, 6), (7, 8), (7, 10), (8, 9), (9, 9), (10, 6); -- Winter 2018 (7 records)

-- =====================================================
-- PART 3: QUERIES
-- =====================================================

-- Query 1: Students born in September
SELECT fname, lname, DATE_FORMAT(dob, '%M %d, %Y') AS 'Birthday'
FROM student WHERE MONTH(dob) = 9 ORDER BY lname;

-- Query 2: Age in Years and Days as of Jan 5, 2017
SELECT lname, fname, 
FLOOR(DATEDIFF('2017-01-05', dob)/365) AS Years, 
DATEDIFF('2017-01-05', dob)%365 AS Days,
CONCAT(FLOOR(DATEDIFF('2017-01-05', dob)/365), ' Yrs, ', DATEDIFF('2017-01-05', dob)%365, ' Days') AS 'Age'
FROM student ORDER BY Years DESC, Days DESC;

-- Query 3: Students taught by John Jensen
SELECT s.fname, s.lname FROM student s
JOIN enrollment e ON s.student_id = e.student_id
JOIN section sec ON e.section_id = sec.section_id
JOIN faculty f ON sec.faculty_id = f.faculty_id
WHERE f.fname = 'John' AND f.lname = 'Jensen' ORDER BY s.lname;

-- Query 4: Instructors Bryce will have in Winter 2018
SELECT f.fname, f.lname FROM faculty f
JOIN section sec ON f.faculty_id = sec.faculty_id
JOIN enrollment e ON sec.section_id = e.section_id
JOIN student s ON e.student_id = s.student_id
JOIN term t ON sec.term_id = t.term_id
WHERE s.fname = 'Bryce' AND t.term_name = 'Winter' AND t.term_year = 2018 ORDER BY f.lname;

-- Query 5: Students in Econometrics Fall 2019
SELECT s.fname, s.lname FROM student s
JOIN enrollment e ON s.student_id = e.student_id
JOIN section sec ON e.section_id = sec.section_id
JOIN course c ON sec.course_id = c.course_id
JOIN term t ON sec.term_id = t.term_id
WHERE c.course_title = 'Econometrics' AND t.term_name = 'Fall' AND t.term_year = 2019 ORDER BY s.lname;

-- Query 6: Bryce Carlson's courses for Winter 2018 (Added Department Join)
SELECT d.dept_code, c.course_num, c.course_title 
FROM course c
JOIN department d ON c.department_id = d.department_id
JOIN section sec ON c.course_id = sec.course_id
JOIN enrollment e ON sec.section_id = e.section_id
JOIN student s ON e.student_id = s.student_id
JOIN term t ON sec.term_id = t.term_id
WHERE s.fname = 'Bryce' AND s.lname = 'Carlson' AND t.term_name = 'Winter' AND t.term_year = 2018 
ORDER BY c.course_title;

-- Query 7: Number of enrollments for Fall 2019 (Should now show 7)
SELECT t.term_name AS 'Term', t.term_year AS 'Year', COUNT(*) AS 'Enrollment Count' 
FROM enrollment e
JOIN section sec ON e.section_id = sec.section_id
JOIN term t ON sec.term_id = t.term_id
WHERE t.term_name = 'Fall' AND t.term_year = 2019;

-- Query 8: Number of courses in each college
SELECT cl.college_name, COUNT(c.course_id) AS 'Courses' FROM college cl
JOIN department d ON cl.college_id = d.college_id
JOIN course c ON d.department_id = c.department_id
GROUP BY cl.college_name ORDER BY cl.college_name;

-- Query 9: Total capacity for each professor Winter 2018
SELECT f.fname, f.lname, SUM(sec.capacity) AS 'Teaching Capacity' FROM faculty f
JOIN section sec ON f.faculty_id = sec.faculty_id
JOIN term t ON sec.term_id = t.term_id
WHERE t.term_name = 'Winter' AND t.term_year = 2018
GROUP BY f.faculty_id ORDER BY `Teaching Capacity` ASC;

-- Query 10: Student credit load Fall 2019 (> 3 credits)
SELECT s.fname, s.lname, SUM(c.credits) AS 'Credit Load' FROM student s
JOIN enrollment e ON s.student_id = e.student_id
JOIN section sec ON e.section_id = sec.section_id
JOIN course c ON sec.course_id = c.course_id
JOIN term t ON sec.term_id = t.term_id
WHERE t.term_name = 'Fall' AND t.term_year = 2019
GROUP BY s.student_id HAVING `Credit Load` > 3 ORDER BY `Credit Load` DESC;
