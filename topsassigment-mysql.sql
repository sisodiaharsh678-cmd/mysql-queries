--  1. write a SQL query to find customers who are either from the city 'New York' or
-- who do not have a grade greater than 100. Return customer
-- id, cust_name, city, grade, and salesman_id.

use sales;

select * from customer
where city ='New York' or not (grade > 100);

-- 2. write a SQL query to find all the customers in ‘New York’ city who have a grade
-- value above 100. Return customer
-- id, custname, city, grade, and salesmanid.

select * from customer 
where city = "New York" and grade>100;

-- 3. Write a SQL query that displays order number, purchase amount, and the
-- achieved and unachieved percentage (%) for those orders that exceed 50% of the
-- target value of 6000.

select ord_no , purch_amt , 
(purch_amt/6000)*100 as achived_percentage , 
(100 - (purch_amt/6000)*100) as unachived_percentage
from orders 
where purch_amt>3000;

-- 4. write a SQL query to calculate the total purchase amount of all orders. Return
-- total purchase amount.

select ord_no , sum(purch_amt) from orders 
group by ord_no;

-- 5. write a SQL query to find the highest purchase amount ordered by each customer.
-- Return customer ID, maximum purchase amount

select customer_id , max(purch_amt) as maximum 
from orders
group by customer_id ;

-- 6.write a SQL query to calculate the average product price. Return average product
-- price.

select round(avg(pro_price),2) as average_pro_price 
from item_mast;

-- write a SQL query to find those employees whose department is located at
-- ‘Toronto’
-- . Return first name, last name, employee ID, job ID.
use hr_db;

select e.employee_id , e.job_id , e.first_name ,e.last_name , l.city
from employees e
join departments d
on e.department_id = d.department_id
join locations l
on l.location_id = l.location_id
where l.city = "toronto";  

-- 8. write a SQL query to find those employees whose salary is lower than that of
-- employees whose job title is "MK
-- MAN" Exclude employees of the Job title
-- ‘MK
-- MAN’ Return employee ID, first name, last name, job ID.

select e.employee_id , e.job_id , e.first_name ,e.last_name 
from employees e 
where e.salary <(SELECT MAX(salary)
FROM employees
JOIN jobs ON employees.job_id = jobs.job_id
WHERE job_title = 'MK_MAN'
)
AND job_id <> (
    SELECT job_id FROM jobs WHERE job_title = 'MK_MAN'
);

-- 9. write a SQL query to find all those employees who work in department ID 80 or
-- 40. Return first name, last name, department number and department name.

select e.first_name , e.last_name , e.department_id , d.department_name
from employees e
join departments d
on e.department_id = d.department_id
where d.department_id in (80,40);

-- 10. write a SQL query to calculate the average salary, the number of employees
-- receiving commissions in that department. Return department name, average
-- salary and number of employees. 

select d.department_name , round(avg(salary),2)as avarage_salary , count(employee_id) as number_of_employees
from employees e
join departments d
on e.department_id = d.department_id 
group by department_name;

-- 11. write a SQL query to find out which employees have the same designation as the
-- employee whose ID is 169. Return first name, last name, department ID and job
-- ID.

select first_name  , last_name , department_id , job_id 
from employees
where job_id = (
select job_id 
from employees 
where employee_id = 169);

-- 12. write a SQL query to find those employees who earn more than the average salary.
-- Return employee ID, first name, last name.

select employee_id , first_name , last_name ,salary 
from employees 
where salary >
(select avg(salary) from employees);

-- 13.write a SQL query to find all those employees who work in the Finance
-- department. Return department ID, name (first), job ID and department name.

SELECT 
    e.department_id, e.first_name, e.job_id, d.department_name
FROM
    employees e
        JOIN
    departments d ON e.department_id = d.department_id
WHERE
    department_name = 'finance';
    
--  14.From the following table, write a SQL query to find the employees who earn less
-- than the employee of ID 182. Return first name, last name and salary.   
select first_name , last_name , salary
from employees 
where salary <
(select salary 
from employees 
where employee_id = 182 );

-- 15. Create a stored procedure CountEmployeesByDept that returns the number of employees 
-- in each department

DELIMITER //

CREATE procedure CountEmployeesByDept()
begin 
    select departmnet_id , 
           count(*) as total_employees 
    from employees 
    group by department_id;
end //

DELIMITER ; 
    
-- 16. AddNewEmployee

  DELIMITER //

CREATE PROCEDURE AddNewEmployee(
    IN p_emp_id INT,
    IN p_first_name VARCHAR(50),
    IN p_last_name VARCHAR(50),
    IN p_email VARCHAR(100),
    IN p_salary DECIMAL(10,2),
    IN p_department_id INT,
    IN p_job_id VARCHAR(20)
)
BEGIN
    INSERT INTO employees (
        employee_id,
        first_name,
        last_name,
        email,
        salary,
        department_id,
        job_id
    )
    VALUES (
        p_emp_id,
        p_first_name,
        p_last_name,
        p_email,
        p_salary,
        p_department_id,
        p_job_id
    );
END //

DELIMITER ;


-- 17. DeleteEmployeesByDept
DELIMITER //

CREATE PROCEDURE DeleteEmployeesByDept(
    IN p_department_id INT
)
BEGIN
    DELETE FROM employees
    WHERE department_id = p_department_id;
END //

DELIMITER ;


-- 18. GetTopPaidEmployees
DELIMITER //

CREATE PROCEDURE GetTopPaidEmployees()
BEGIN
    SELECT e.department_id,
           e.employee_id,
           e.first_name,
           e.last_name,
           e.salary
    FROM employees e
    WHERE e.salary = (
        SELECT MAX(salary)
        FROM employees
        WHERE department_id = e.department_id
    );
END //

DELIMITER ;

-- 19. PromoteEmployee
DELIMITER //

CREATE PROCEDURE PromoteEmployee(
    IN p_employee_id INT,
    IN p_new_salary DECIMAL(10,2),
    IN p_new_job_id VARCHAR(20)
)
BEGIN
    UPDATE employees
    SET salary = p_new_salary,
        job_id = p_new_job_id
    WHERE employee_id = p_employee_id;
END //

DELIMITER ;


-- 20. AssignManagerToDepartment
DELIMITER //

CREATE PROCEDURE AssignManagerToDepartment(
    IN p_department_id INT,
    IN p_manager_id INT
)
BEGIN
    UPDATE employees
    SET manager_id = p_manager_id
    WHERE department_id = p_department_id;
END //

DELIMITER ;


