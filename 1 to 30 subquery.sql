use  hr_db;

-- 1.⁠ ⁠write a SQL query to find all those employees who work in the Finance department.
--  Return department ID, name (first), job ID and department name.

SELECT 
    e.department_id,
    e.first_name,
    e.job_id,
    d.department_name
FROM employees e
JOIN departments d
    ON e.department_id = d.department_id
WHERE d.department_name = 'Finance';


-- 2
SELECT *
FROM employees
WHERE salary = 3000
AND manager_id = 121;

-- 3.⁠write a SQL query to find those employees whose ID matches any of the numbers 134, 159 and 183. Return all the fields. 

SELECT * FROM employees 
where  employee_id IN (134 , 159 , 183);

-- 4.write a SQL query to find those employees whose salary is in the range of 1000, and 3000 (Begin and end values have included.).
--  Return all the fields.

SELECT * FROM employees 
where salary BETWEEN 1000 and 3000;

-- 5 
SELECT *
FROM employees
WHERE salary BETWEEN 
      (SELECT MIN(salary) FROM employees)
      AND 2500;

-- 6.write a SQL query to find those employees who do not work in the departments where managers’ IDs are 
-- between 100 and 200 (Begin and end values are included.). Return all the fields of the employeess.
SELECT * FROM employees
WHERE department_id 
NOT IN (SELECT department_id 
FROM departments
WHERE manager_id BETWEEN 100 AND 200);

-- 7.write a SQL query to find those employees who get second-highest salary. Return all the fields of the employees.

SELECT *
FROM employees
WHERE salary = (
    SELECT MAX(salary)
    FROM employees
    WHERE salary < (
        SELECT MAX(salary)
        FROM employees
    )
);

-- 8.⁠ ⁠write a SQL query to find those employees who work in the same department as ‘Clara’.
--  Exclude all those records where first name is ‘Clara’. Return first name, last name and hire date.

SELECT first_name , last_name , hire_date 
FROM employees 
WHERE department_id = 
(SELECT  department_id 
FROM  employees
WHERE first_name  = 'Clara')
AND first_name <> 'Clara';

-- 9. write a SQL query to find those employees who work in a department where the employee’s first name contains the letter 'T'.
--  Return employee ID, first name and last name.


SELECT employee_id , first_name , last_name  
FROM employees 
WHERE department_id IN 
(SELECT DISTINCT department_id 
FROM  employees
WHERE first_name like '%t%');

-- 10.⁠ ⁠write a SQL query to find those employees who earn more than the average salary and 
-- work in the same department as an employee whose first name contains the letter 'J'.

SELECT employee_id , first_name , last_name , salary
FROM employees 
where salary >
(SELECT AVG(salary) FROM employees)
AND 
department_id IN (
SELECT DISTINCT department_id 
FROM employees
WHERE first_name LIKE '%j%');

-- 11.⁠ ⁠write a SQL query to find those employees whose department is located at ‘Toronto’.
--  Return first name, last name, employee ID, job ID.

SELECT e.first_name, e.last_name, e.employee_id, e.job_id
FROM employees e
JOIN departments d 
    ON e.department_id = d.department_id
JOIN locations l 
    ON d.location_id = l.location_id
WHERE l.city = 'Toronto';




SELECT employee_id, first_name, last_name , job_id
FROM employees
WHERE salary < (
    SELECT salary
    FROM employees
    WHERE job_id = 'MK_MAN'
);


-- 14.write a SQL query to find those employees whose salary exceeds the salary of all
--  those employees whose job title is "PU_MAN". Exclude job title ‘PU_MAN’. 
--  Return employee ID, first name, last name, job ID.

SELECT employee_id, first_name, last_name, job_id,salary
FROM employees
WHERE salary > ALL (
    SELECT salary
    FROM employees
    WHERE job_id = 'PU_MAN'
)
AND job_id <> 'PU_MAN';

-- 15.write a SQL query to find those employees whose salaries are higher than the average 
-- for all departments. Return employee ID, first name, last name, job ID.

select employee_id , first_name , last_name , job_id 
from employees 
where salary >
(select avg(salary) from employees);

-- 16.⁠write a SQL query to check whether there are any employees with salaries exceeding 3700.
--  Return first name, last name and department ID.

SELECT first_name, last_name, department_id
FROM employees
WHERE salary > 3700;

-- 17.⁠ ⁠write a SQL query to calculate total salary of the departments where at least one employee works.
--  Return department ID, total salary.

SELECT department_id , sum(salary) as total_salary
from employees 
GROUP BY department_id ;

                           
-- 18.⁠Write a query to display the employee id, name ( first name and last name ) and the job id column w
-- ith a modified title SALESMAN for those employees whose job title is ST_MAN and DEVELOPER for whose job title is IT_PROG.

                           
	SELECT 
    e.employee_id,
    e.first_name,
    e.last_name,
    j.new_title AS job_title
FROM employees e
JOIN (
    SELECT 'ST_MAN' AS job_id, 'SALESMAN' AS new_title
    UNION
    SELECT 'IT_PROG', 'DEVELOPER'
) j
ON e.job_id = j.job_id;         


-- 19.⁠ ⁠Write a query to display the employee id, name ( first name and last name ), 
-- salary and the SalaryStatus column with a title HIGH and LOW respectively for those employees
--  whose salary is more than and less than the average salary of all employees.

SELECT 
employee_id,
    first_name,
    last_name,
    salary, 
    CASE 
    WHEN salary > (SELECT AVG(salary) from employees ) THEN 'HIGH'
    WHEN salary < (SELECT AVG(salary) from employees ) THEN 'LOW'
END AS salarystatus
FROM employees;

-- 21.⁠ ⁠write a SQL query to find all those departments where at least one employee is employed. 
-- Return department name.

select department_name 
from departments
where department_id 
  IN (
select department_id from employees );

-- 22.⁠ ⁠write a SQL query to find all the orders issued by the salesman 'Paul Adam'. 
-- Return ord_no, purch_amt, ord_date, customer_id and salesman_id.

-- no have database for this query  

-- 23.⁠ ⁠write a SQL query to find out which employees are earning more than the average salary and 
-- who work in any of the IT departments. Return last name.

SELECT * FROM 
Employees e 
JOIN departments d 
 ON e.department_id = d.department_id
where e.salary > (
select avg(salary) from employees )

AND department_name LIke "%IT%" ;

-- 24.⁠ ⁠write a SQL query to find all those employees who earn more than an 
-- employee whose last name is 'Ozer'. Sort the result in ascending order by last name. 
-- Return first name, last name and salary.
select first_name , last_name ,salary 
from employees 
where salary >
(select salary 
from employees 
where last_name = 'Ozer')

ORDER BY last_name ASC;

-- 25.⁠ ⁠write a SQL query find the employees who report to a manager based in the United States. 
-- Return first name, last name. , 

SELECT e.first_name, e.last_name , c.country_name
FROM employees e
JOIN employees m
    ON e.manager_id = m.employee_id
JOIN departments d
    ON m.department_id = d.department_id
JOIN locations l
    ON d.location_id = l.location_id
JOIN countries c
    ON l.country_id = c.country_id
WHERE c.country_name = 'United States';


-- 26.⁠ ⁠write a SQL query to find those employees whose salaries exceed 50% of their department's total salary bill. 
-- Return first name, last name,  salary
SELECT first_name, last_name, salary
FROM employees e
WHERE salary > 
(select 0.5 * sum(salary)
from employees 
where department_id = e.department_id );

-- 27.⁠ ⁠write a SQL query to find those employees who are managers. Return all the fields of employees table.

select DISTINCT e.* 
from employees e
JOIN employees m 
ON m.manager_id = e.employee_id;

-- 28.  write a SQL query to find those employees who manage a department.
--  Return all the fields of employees table.

SELECT e.*
FROM employees e
JOIN departments d
    ON e.employee_id = d.manager_id;
    
-- 29.⁠ ⁠write a SQL query to find those departments that are located in the city of London.
--  Return department ID, department name.

select d.department_id ,  d.department_name , l.city 
from departments d 
join locations l 
ON d.location_id = l.location_id
where city = "London";

-- 30.⁠ ⁠write a SQL query to find the employee whose salary is 3000 and reporting person’s ID is 121.
--  Return all fields

SELECT *
FROM employees
WHERE salary = 3000
AND manager_id = 121;



























































