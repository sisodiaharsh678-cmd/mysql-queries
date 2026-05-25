-- 1.Create a database named company.
create database company;
use company;

-- Q2. Create a table employees with id, name, department, salary, and hire_date.

create table employees (
id int primary key , 
name varchar(100),
department varchar (100),
salary decimal(10,2),
hire_date Date
);

-- Q3. Insert 3 records into the employees table.

insert into employees (id , name , department , salary , hire_date)
values 
(1, 'Rahul Sharma', 'IT', 55000.00, '2022-06-15'),
(2, 'Priya Singh', 'HR', 48000.00, '2023-01-10'),
(3, 'Amit Patel', 'Finance', 62000.00, '2021-09-20'),
;
insert into employees (id , name , department , salary , hire_date)
values 
(4, 'Rahul Patel', 'Engineering', 52000.00, '2021-06-20');
select * from employees ;

-- Q4. Retrieve all employees from the Engineering department.
select * from employees 
where department = 'engineering';

-- Q5. Find the top 3 highest-paid employees.

select *
from employees
order by salary desc
limit 3;

-- Q6. Get the total salary paid per department.

select department , sum(salary) as total_salary
from employees 
group by department ; 

-- Q7. Find departments where the average salary is greater than 60000.

select department , avg(salary) as avg_salary 
from employees 
group by department 
having avg(salary) > 60000;

-- Q8. Update the salary of 'Alice' to 60000.

update employees 
set salary = 60000
where name = 'alice' ;

-- 9. Delete all employees hired before 2021.
delete from employees 
where hire_date < '2021-01-01';

-- 10.Add a new column email to the employees table.

alter table employees 
add column email varchar(100);

-- 11.Retrieve employees whose name starts with the letter 'A'.
select * from 
employees 
where name like  '%a';

-- 12.Count the number of employees in each department.

select department , count(*) as total_employees 
from employees 
group by department;

-- Find the second highest salary in the employees table.

select max(salary) as second_highest_salary 
from employees
where salary 
< (select max(salary) from employees);

-- Q14. Create a VIEW to show only name and salary of employees earning above 70000.

create view  tep_view as
select name  , salary 
from employees 
where salary > 50000;

select * from tep_view;

-- Q15. Join employees with a departments table to get the department manager name.


CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50),
    manager_id INT
);

INSERT INTO departments (department_id, department_name, manager_id)
VALUES 
(1, 'IT', 1),
(2, 'HR', 2),
(3, 'Finance', 3),
(4, 'engineering', 4);


select e.name , d.department_name  , m.name
from employees e 
join departments d 
on e.department = d.department_name
join employees m 
on d.manager_id = m.id;

-- Q16. Find all employees hired in the year 2022.

select * from employees 
where year(hire_date) = 2022;

-- Q17. Fetch employees whose salary is between 50000 and 80000.

select * from employees 
where salary between 50000 and 80000 ; 


-- Q18. Get the name of each employee in uppercase.

SELECT UPPER(name) AS employee_name
FROM employees;

-- Q19. Create an index on the department column for faster searches.


-- 

-- Use a subquery to find employees who earn more than the average salary.

select id , name ,salary 
from employees
where salary <(select avg(salary) from employees) ;







