CREATE DATABASE EMPLOYEE;
USE EMPLOYEE;
CREATE TABLE departments (
                         department_id int,
                         department_name VARCHAR(100)
                         );

CREATE TABLE Location (
                         location_id int,
                         location_name VARCHAR(100)
                         );
CREATE TABLE Employees (
                         employee_id int,
                         employee_name VARCHAR(100),
                         gender ENUM('M','F'),
                         age INT,
                         hire_date DATE,
                         designation VARCHAR(100),
                          department_id int,
                          location_id int,
                          salary DECIMAL(10,2)
                          );
ALTER TABLE Employees ADD COLUMN email VARCHAR(100);
ALTER TABLE Employees MODIFY COLUMN designation LONGTEXT;
ALTER TABLE Employees DROP COLUMN age;
ALTER TABLE Employees RENAME COLUMN hire_date  TO date_of_joining;

DESCRIBE Employees;

RENAME TABLE departments TO Department_info;
DESCRIBE Department_info;

RENAME TABLE Location TO Location_info;

TRUNCATE TABLE Employees;
DROP TABLE Employees;
DROP DATABASE EMPLOYEE;

SHOW DATABASES;

-- Constaints
-- Database Recreation
CREATE DATABASE employee;
use employee;
CREATE TABLE departments (
                         department_id int PRIMARY KEY,
                         department_name VARCHAR(100) UNIQUE NOT NULL
                         );
                         
DESCRIBE departments;

CREATE TABLE Location (
                         location_id int AUTO_INCREMENT PRIMARY KEY ,
                         location_name VARCHAR(100) NOT NULL UNIQUE
                         );
                         SELECT curdate();
CREATE TABLE Employees (
                         employee_id int PRIMARY KEY ,
                         employee_name VARCHAR(100) NOT NULL,
                         gender ENUM('M','F'),
                         age INT CHECK (age>=18),
                         hire_date DATE DEFAULT (current_date()),
                         designation VARCHAR(100),
                         department_id INT,
                         FOREIGN KEY  (department_id ) REFERENCES departments(department_id) ,
                         location_id INT,
                         FOREIGN KEY( location_id ) REFERENCES Location(location_id) ,
                          salary DECIMAL(10,2)
                          );
						DESCRIBE Employees;
                        
INSERT INTO departments (department_id, department_name) VALUES
                       (1, 'Software Development'),
                       (2, 'Marketing'),
                       (3, 'Data Science'),
                       (4, 'Human Resources'),
					   (5, 'Product Management'),
					   (6, 'Content Creation'),
                       (7, 'Finance'),
                       (8, 'Design'),
                       (9, 'Research and Development'),
					   (10, 'Customer Support'),
                       (11, 'Business Development'),
                       (12, 'IT'),
					   (13, 'Operations');
	SELECT * FROM departments;
    INSERT INTO location (location_name) VALUES
                    ('Chennai'),
                    ('Bangalore'),
                    ('Hyderabad'),
                    ('Pune');
	SELECT * FROM location;
    INSERT INTO employees
    (employee_id, employee_name, gender, age, hire_date, designation, department_id, location_id, salary)
    VALUES
        (5001, 'Vihaan Singh', 'M', 27, '2015-01-20', 'Data Analyst', 3, 4, 60000),
		(5002, 'Reyansh Singh', 'M', 31, '2015-03-10', 'Network Engineer', 12, 1, 80000),
        (5003, 'Aaradhya Iyer', 'F', 26, '2015-05-20', 'Customer Support Executive', 10, 2, 45000),
        (5004, 'Kiara Malhotra', 'F', 29, '2015-07-05', NULL, 8, 3, 70000),
        (5005, 'Anvi Chaudhary', 'F', 25, '2015-09-11', 'Business Development Executive', 11, 1, 55000),
        (5006, 'Dhruv Shetty', 'M', 28, '2015-11-20', 'UI Developer', 8, 2, 65000),
        (5007, 'Anushka Singh', 'F', 32, '2016-01-15', 'Marketing Manager', 2, 3, 90000),
        (5008, 'Diya Jha', 'F', 27, '2016-03-05', 'Graphic Designer', 8, 4, 70000),
        (5009, 'Kiaan Desai', 'M', 30, '2016-05-20', 'Sales Executive', 11, 3, 55000),
        (5010, 'Atharv Yadav', 'M', 29, '2016-07-10', 'Systems Administrator', 12, 4, 80000),
		(5011, 'Saanvi Patel', 'F', 28, '2016-09-20', 'Marketing Analyst', 2, 1, 60000),
		(5012, 'Myra Verma', 'F', 26, '2016-11-05', 'Operations Manager', 13, 2, 95000),
        (5013, 'Arnav Rao', 'M', 33, '2017-01-20', 'Customer Success Manager', 10, 3, 75000),
        (5014, 'Vihaan Mohan', 'M', 30, '2017-03-10', 'Supply Chain Analyst', 10, 2, 60000),
        (5015, 'Ishaan Kumar', 'M', 27, '2017-05-20', 'Financial Analyst', 7, 1, 85000),
        (5016, 'Zoya Khan', 'F', 31, '2017-07-05', 'Legal Counsel', 4, 4, 100000),
        (5017, 'Kabir Nair', 'M', 28, '2017-09-11', 'IT Support Specialist', 12, 2, 80000),
        (5018, 'Ishan Mishra', 'M', 25, '2017-11-20', 'Research Scientist', 9, 3, 75000),
        (5019, 'Ishika Patel', 'F', 29, '2018-01-15', 'Talent Acquisition Specialist', 4, 4, 55000),
		(5020, 'Aarav Nair', 'M', 32, '2018-03-05', 'Software Engineer', 1, 1, 90000),
        (5021, 'Advik Kapoor', 'M', 26, '2018-05-20', 'Finance Analyst', 7, 3, 85000),
        (5022, 'Aadhya Iyengar', 'F', 28, '2018-07-10', 'HR Specialist', 4, 4, 60000),
        (5023, 'Anika Paul', 'F', 30, '2018-09-20', 'Public Relations Specialist', 2, 2, 70000),
        (5024, 'Aryan Shetty', 'M', 27, '2018-11-05', 'Product Manager', 5, 1, 95000),
		(5025, 'Avni Iyengar', 'F', 31, '2019-01-20', 'Data Scientist', 3, 4, 100000),
        (5026, 'Vivaan Singh', 'M', 29, '2019-03-10', 'Business Analyst', 3, 2, 75000),
        (5027, 'Ananya Paul', 'F', 32, '2019-05-20', 'Content Writer', 6, 3, 60000),
		(5028, 'Anaya Kapoor', 'F', 26, '2019-07-05', 'Event Coordinator', 6, 1, 60000),
       (5029, 'Arjun Kumar', 'M', 33, '2019-09-11', 'Quality Assurance Analyst', 12, 2, 80000),
       (5030, 'Sara Iyer', 'F', 28, '2019-11-20', 'Project Manager', 5, 1, 90000);
SELECT * FROM Employees;

/*1. Distinct Values: 
⦿  a query to retrieve distinct salaries from the Employees table. */

SELECT DISTINCT salary FROM employees;

/*2. Alias (AS): 

⦿  Provide aliases for the "age" and "salary" columns as "Employee_Age" and 
"Employee_Salary", respectively.*/

SELECT age AS Employee_age,salary as Employee_salary FROM employees;

/*3. Where Clause & Operators: 
⦿  Retrieve employees with a salary greater than ₹50000 and hired before 
2016-01-01. 
⦿  Find the employee whose designation is missing and fill it with "Data 
Scientist".*/

SELECT employee_name FROM employees where salary>50000 and hire_date<'2016-01-01';
set sql_safe_updates=0;
SELECT * from employees WHERE designation is NULL;
UPDATE employees SET designation ='Data scientist' WHERE designation IS NULL;

/*Sorting and Grouping Data: 
1. ORDER BY: 
⦿  Find employees sorted by department ID in ascending order and salary in 
descending order. */

SELECT * FROM employees ORDER BY department_id ASC,salary DESC;

-- Display the first 5 employees hired in the year 2018. 
SELECT * FROM employees WHERE year(hire_date) =2018 LIMIT 5;

/*3. Aggregate Functions: 
 Calculate the sum of all salaries in the Finance department. 
  Find the minimum age among all employees.*/
  
  SELECT sum(salary) FROM employees WHERE department_id=7;
  SELECT min(age) FROM employees ;
  
 /* 4. GROUP BY: 
 List the maximum salary for each location. 
 Calculate the average salary for each designation containing the word 
'Analyst'.*/
SELECT location_id, max(salary) as maximimum_Salary  FROM employees GROUP BY location_id;
SELECT avg(salary )AS Average_Salary ,designation from employees WHERE designation LIKE '%Analyst' GROUP BY designation;

/*5. HAVING: 
 Find departments with less than 3 employees. 
  Find locations with female employees whose average age is below 30.*/
  DESCRIBE employees;
SELECT department_id, COUNT(employee_id) AS employee_count
FROM Employees GROUP BY department_id HAVING COUNT(employee_id) < 3;

SELECT location_id, AVG(age) AS avg_female_age
FROM Employees WHERE gender = 'F' GROUP BY location_id
HAVING AVG(age) < 30;

/* inner join*/
SELECT 
    e.employee_name,
    e.designation,
    d.department_name
    FROM Employees e
    INNER JOIN departments d 
    ON e.department_id = d.department_id;
    /* left join*/
    SELECT 
    d.department_id,
    d.department_name,
    COUNT(e.employee_id) AS total_employees
    FROM departments d
    LEFT JOIN Employees e 
    ON d.department_id = e.department_id
    GROUP BY d.department_id, d.department_name;

/* right join */
    SELECT 
    l.location_name,
    e.employee_name
    FROM Employees e
    RIGHT JOIN Location l 
    ON e.location_id = l.location_id;
