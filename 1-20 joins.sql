use hr_db;

SELECT e.first_name, e.last_name ,
 d.department_id AS department_name ,
 d.department_name

FROM employees e
JOIN departments d
ON e.department_id = d.department_id;

-- From the following tables locations, departments and employees,
--  write a SQL query to find the first name, last name, department,
--  city, and state province for each employee.

SELECT 
    e.first_name,
    e.last_name,
    d.department_name AS department,
    l.city,
    l.state_province
FROM employees e
LEFT JOIN departments d
    ON e.department_id = d.department_id
LEFT JOIN locations l
    ON d.location_id = l.location_id;
    
-- From the following table job_grades and employees, 
-- write a SQL query to find the first name, last name, salary,
--  and job grade for all employees.  

use hr_db;
CREATE TABLE job_grades (
    grade_level CHAR(1),
    lowest_sal INT,
    highest_sal INT
);

INSERT INTO job_grades VALUES ('A', 10000, 20000);
INSERT INTO job_grades VALUES ('B', 5000, 9999);
INSERT INTO job_grades VALUES ('C', 2000, 4999);
INSERT INTO job_grades VALUES ('D', 1000, 1999);



 

SELECT 
e.first_name , 
e.last_name ,
e.salary  ,
jg.grade_level
 
FROM employees e
LEFT JOIN job_grades jg 
ON e.salary BETWEEN jg.lowest_sal AND jg.highest_sal;

-- From the following tables departments and employees, write a SQL query to find all
--  those employees who work in department ID 80 or 40. 
-- Return first name, last name, department number and department name.

SELECT e.first_name , e.last_name , d.department_id , d.department_name
FROM employees e 
JOIN departments d 
ON  e.department_id = d.department_id
WHERE e.department_id IN (80 , 40);

 -- ⁠From the following tables locations, departments and employees, write a SQL query to find those employees whose 
--  first name contains the letter ‘z’. Return first name, last name, department, city, and state province.

SELECT 
    e.first_name,
    e.last_name,
    d.department_name AS department,
    l.city,
    l.state_province
FROM employees e
LEFT JOIN departments d
    ON e.department_id = d.department_id
    LEFT JOIN locations l
    ON d.location_id = l.location_id
WHERE first_name LIKE 'Z%';


-- 6.⁠From the following tables departments and employees, write a SQL query to find all departments, 
-- including those without employees. Return first name, last name, department ID, department name.

 SELECT e.first_name , e.last_name , d.department_id , d.department_name
FROM departments d 
left JOIN employees e
ON  d.department_id = e.department_id;

-- 7.⁠From the following table employees, write a SQL query to find the employees who earn less than the employee of ID 182. 
-- Return first name, last name and salary.

SELECT e.first_name , e.last_name , e.salary
FROM employees e 
JOIN employees e182
    ON e.salary < e182.salary
WHERE e182.employee_id = 182;

-- 8.From the following table employees, write a SQL query to find the employees and their managers. 
-- Return the first name of the employee and manager.

SELECT e.first_name , m.manager_id
FROM employees e
LEFT JOIN employees m
ON e.manager_id = m.employee_id;

-- 9.From the following tables locations, departments, 
-- write a SQL query to display the department name, city, and state province for each department.


SELECT 
d.department_name,
l.city,
l.state_province
FROM departments d 
left join locations l 
ON d.location_id = l.location_id;

-- 10.⁠ ⁠From the following tables departments and employees,
--  write a SQL query to find out which employees have or do not have a department.
--  Return first name, last name, department ID, department name.

SELECT e.first_name , e.last_name , d.department_id , d.department_name
FROM employees e 
left JOIN departments d
ON  e.department_id = d.department_id;

-- 11.⁠From the following table employees, write a SQL query to find the employees and their managers. 
-- Those managers do not work under any manager also appear in the list. 
-- Return the first name of the employee and manager.


SELECT 
    e.first_name AS employee_name,
    m.first_name AS manager_name
FROM employees e
LEFT JOIN employees m
    ON e.manager_id = m.employee_id;
    
-- 12.From the following tables employees, 
-- write a SQL query to find the employees who work in the same department as the employee with the last name Taylor. 
-- Return first name, last name and department ID   

SELECT  e.first_name , e.last_name , e.department_id
FROM  employees e 
JOIN employees t
    ON e.department_id = t.department_id
WHERE t.last_name = 'Taylor';


-- 13.⁠ ⁠From the following tables job_history, jobs, departments and employees,
--  write a SQL query to find all employees who joined on or after 1st January 1993 and on or before 31 August 1997. 
-- Return job title, department name, employee name, and joining date of the job.

SELECT j.job_title , d.department_name , e.first_name ,e.last_name ,  jh.start_date

FROM  job_history jh
 join employees e 
ON  jh.employee_id = e.employee_id
 JOIN jobs j
    ON jh.job_id = j.job_id
 JOIN departments d
    ON jh.department_id = d.department_id
WHERE jh.start_date BETWEEN '1993-01-01' AND '1997-08-31';    
    


-- 14.From the following tables employees and jobs,
--  write a SQL query to calculate the difference between the maximum salary of the job and the employee's salary. 
-- Return job title, employee name, and salary difference 

SELECT j.job_title ,  e.first_name ,
e.last_name , 
(j.max_salary - e.salary) AS salary_difference
FROM employees e 
LEFT JOIN jobs j 
ON e.job_id = j.job_id;

-- 15.⁠ ⁠From the following table employees and departments, write a SQL query to calculate the average salary, 
-- the number of employees receiving commissions in that department. Return department name, average salary and number of employees.



SELECT 
    d.department_name,
    AVG(e.salary) AS avg_salary,
    COUNT(e.commission_pct) AS employees_with_commission
FROM departments d
INNER JOIN employees e
    ON d.department_id = e.department_id
GROUP BY d.department_name;

    
    
-- 16.⁠ From the following table countries, locations and departments.
--  write a SQL query to find the name of the country, city, and departments, which are running there.


SELECT country_name , city , department_name 
FROM countries c 
 join locations l
ON l.country_id = c.country_id
 join departments d 
ON l.location_id =  d.location_id;


-- 18.From the following tables departments and employees, 
-- write a SQL query to find the department name and the full name (first and last name) of the manager.

SELECT d.department_name , CONCAT(e.first_name, ' ', e.last_name) AS manager_name
FROM departments d
LEFT JOIN employees e
    ON d.manager_id = e.employee_id;
    
-- 19.⁠ ⁠From the following table employees and jobs, 
-- write a SQL query to calculate the average salary of employees for each job title.


SELECT 
    j.job_title,
    AVG(e.salary) AS avg_salary
FROM employees e
JOIN jobs j
    ON e.job_id = j.job_id
GROUP BY j.job_title;

-- 20.⁠ ⁠From the following table employees and job_history, write a SQL query to find the employees who earn $12000 or more. 
-- Return employee ID, starting date, end date, job ID and department ID.

SELECT e.employee_id , j.start_date , 
j.end_date , j.job_id , j.department_id 
FROM employees e
 JOIN job_history j
ON e.employee_id = j.employee_id
WHERE salary > 12000 ; 




