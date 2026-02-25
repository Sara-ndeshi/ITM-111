-- W05 Assignment: Joining and Summarizing Data
-- Prepared for ITM 111: Introduction to Databases

-- **************************************
-- v_art Database Queries
-- **************************************
USE v_art;

-- Q1: Show Impressionism artwork
SELECT title, artfile
FROM artwork
WHERE period = 'Impressionism';

-- Question 2
-- Show artwork files for keyword 'flower' (matches 'flowers', etc.)
SELECT a.artfile
FROM artwork a
JOIN artwork_keyword ak ON a.artwork_id = ak.artwork_id
JOIN keyword k ON ak.keyword_id = k.keyword_id
WHERE k.keyword LIKE '%flower%';

-- Question 3
-- List all artists with their related artwork (first, last, title)
SELECT ar.fname AS first_name, ar.lname AS last_name, aw.title AS artwork_title
FROM artist ar
JOIN artwork aw ON ar.artist_id = aw.artist_id;

-- =========================
-- Magazine Database Queries
-- =========================
USE magazine;

-- Question 4
-- List all subscriptions with magazine name and subscriber info, sorted alphabetically by magazine name
SELECT m.magazineName AS magazine_name,
       s.subscriberLastName AS last_name,
       s.subscriberFirstName AS first_name
FROM subscription sub
JOIN magazine m ON sub.magazineKey = m.magazineKey
JOIN subscriber s ON sub.subscriberKey = s.subscriberKey
ORDER BY m.magazineName ASC;

-- Question 5
-- List all magazines that Samantha Sanders subscribes to
SELECT m.magazineName AS magazine_name
FROM subscription sub
JOIN magazine m ON sub.magazineKey = m.magazineKey
JOIN subscriber s ON sub.subscriberKey = s.subscriberKey
WHERE s.subscriberFirstName = 'Samantha'
  AND s.subscriberLastName = 'Sanders';

-- =========================
-- Employee Database Queries
-- =========================

USE employees;

-- Question 6
-- First five employees from Customer Service Department, alphabetical by last name
SELECT e.first_name, e.last_name
FROM employees e
JOIN dept_emp de ON e.emp_no = de.emp_no
JOIN departments d ON de.dept_no = d.dept_no
WHERE d.dept_name = 'Customer Service'
ORDER BY e.last_name ASC
LIMIT 5;

-- Question 7
-- Current salary and department of Berni Genin (most recent salary)
SELECT e.first_name,
       e.last_name,
       d.dept_name,
       s.salary,
       s.from_date
FROM employees e
JOIN dept_emp de ON e.emp_no = de.emp_no
JOIN departments d ON de.dept_no = d.dept_no
JOIN salaries s ON e.emp_no = s.emp_no
WHERE e.first_name = 'Berni' AND e.last_name = 'Genin'
ORDER BY s.from_date DESC
LIMIT 1;


-- =========================
-- Bike Database / Summary Queries
-- =========================

USE bike;

-- Question 8
-- Get the average quantity in all bike stocks, rounded to nearest whole number
SELECT ROUND(AVG(quantity)) AS `Stock Average`
FROM stock;

-- Question 9
-- Show each bike that needs to be reordered (quantity = 0), list unique products only
SELECT DISTINCT p.product_name
FROM stock s
JOIN product p ON s.product_id = p.product_id
WHERE s.quantity = 0
ORDER BY p.product_name ASC;

-- Question 10
-- How many of each category of bikes are in stock at Baldwin Bikes (store_id = 2)
SELECT c.category_name, SUM(s.quantity) AS instock
FROM stock s
JOIN product p ON s.product_id = p.product_id
JOIN category c ON p.category_id = c.category_id
WHERE s.store_id = 2
GROUP BY c.category_name
ORDER BY instock ASC;


-- =========================
-- Employee Summary Queries
-- =========================

USE employees;
-- Question 11
-- Count total employees
SELECT COUNT(*) AS `total employees`
FROM employees;


-- Question 12
-- Average salary per department, only departments with avg < 60000, formatted
SELECT d.dept_name,
       FORMAT(AVG(s.salary), 2) AS avg_salary
FROM employees e
JOIN dept_emp de ON e.emp_no = de.emp_no
JOIN departments d ON de.dept_no = d.dept_no
JOIN salaries s ON e.emp_no = s.emp_no
GROUP BY d.dept_name
HAVING AVG(s.salary) < 60000;

-- Question 13
-- Number of female employees per department, sorted by department name
SELECT d.dept_name, COUNT(*) AS `Number of Females`
FROM employees e
JOIN dept_emp de ON e.emp_no = de.emp_no
JOIN departments d ON de.dept_no = d.dept_no
WHERE e.gender = 'F'
GROUP BY d.dept_name
ORDER BY d.dept_name ASC;
