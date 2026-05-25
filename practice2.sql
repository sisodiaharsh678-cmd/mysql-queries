-- CTA 
-- 1.
use hr_db;
 
 WITH emp_cte AS (
 select * 
 from employees 
 )
 
 select * from emp_cte;
 
 -- 2. CTE with WHERE filter – Get only HR employees

with hr_employees AS (
select e.employee_id , e.first_name , e.last_name , d.department_name
from employees e
join departments d 
ON e.department_id = d.department_id
where d.department_name = 'Human Resources'
)
select * 
from hr_employees ; 

-- CTE with aggregate – Total salary per department

with salary_dep AS (
select 
e.department_id , 
sum(e.salary) AS total_salary
from employees e 
group by e.department_id 
)
select 
d.department_name ,
ds.total_salary 
from salary_dep ds
join departments d 
on ds.department_id = d.department_id ;

-- Q4. CTE with HAVING – Departments with more than 2 employees

with dept_count AS (
select 
  department_id ,
  count(*) AS emp_count
  from employees 
  group by department_id
  having count(*) >2 )
  
  select 
  d.department_name , dc.emp_count 
  from dept_count dc
  join departments d 
  on dc.department_id = d.department_id ;
  
  
-- Q5. CTE filtering from another CTE result – Employees above average salary

with avg_sal AS
(select avg(salary) as avg_salary 
from employees 
)

select e.* 
from employees e 
join avg_sal a 
where e.salary > a.avg_salary;

-- Q6. Multiple CTEs – Compare department salary vs company average


with company_avg AS
(select avg(salary) as avg_salary 
from employees 
),

dept_avg AS 
( select department_id ,
avg(salary) AS dept_avg_salary
from employees 
group by department_id
)

select 
d.department_name , da.dept_avg_salary , ca.avg_salary As company_avg_salary
from dept_avg da
cross join company_avg ca
join departments d 
on da.department_id = d.department_id ;


-- CTE for Ranking – Top 3 earners using CTE + ORDER BY

WITH ranked_employees AS (
    SELECT 
        employee_id,
        first_name,
        last_name,
        salary
    FROM employees
    ORDER BY salary DESC
)
SELECT *
FROM ranked_employees
LIMIT 3;

-- Recursive CTE – Generate number series from 1 to 10

WITH RECURSIVE number_series AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1
    FROM number_series
    WHERE n < 10
)
SELECT n
FROM number_series;

-- Window Functions

-- ROW_NUMBER – Assign a unique row number to each employee

select 
employee_id,
first_name,
last_name,
salary,
ROW_NUMBER() OVER (ORDER BY employee_id) 
AS row_num
from employees; 

--

select 
employee_id,
first_name,
last_name,
salary,
RANK () OVER (ORDER BY salary DESC) 
AS row_num
from employees; 

-- -- -- 

select 
employee_id,
first_name,
last_name,
salary,
DENSE_RANK() OVER (ORDER BY salary desc) 
AS row_num
from employees; 

-- -- select 

select 
employee_id,
first_name,
last_name,
salary,
department_id,
RANK() OVER ( partition by department_id order BY employee_id) 
AS rn
from employees; 

-- ROW_NUMBER with PARTITION – Top 1 earner per department
select *
from 
(select 
employee_id,
first_name,
last_name,
salary,
department_id,
ROW_NUMBER() OVER ( partition by department_id order BY salary desc) 
AS rn
from employees ) t
where rn <= 2;

-- LAG – Compare each employee's salary with the previous row

select 
employee_id,
first_name ,
salary , 
LAG(salary) OVER (order by employee_id) as prev_salary , 
salary - LAG(salary) OVER (order by employee_id)  as salary_diff
from employees ; 

select 
employee_id,
first_name ,
salary , 
department_id , 
LEAD(salary) OVER (partition by department_id order by employee_id) as prev_salary , 
salary - LEAD(salary) OVER ( partition by department_id order by employee_id)  as salary_diff
from employees ; 

-- SUM with OVER – Running total of salary ordered by hire date


select 
employee_id,
first_name,
last_name,
salary,
hire_date,
SUM(salary) OVER ( order BY hire_date desc) 
AS rn
from employees; 


SELECT 
    employee_id,
    first_name,
    department_id,
    salary,
    ROUND(AVG(salary) OVER (
        PARTITION BY department_id),2
    ) AS dept_avg_salary
FROM employees;


-- NTILE – Divide employees into 4 salary quartiles


SELECT 
    employee_id,
    first_name,
    salary,
    NTILE(4) OVER (
        ORDER BY salary DESC
    ) AS quartile
FROM employees;


-- CASE WHEN

-- Q1. Basic CASE – Label salary as High or Low

select 
employee_id , first_name , salary ,
CASE 
WHEN salary >=5000 THEN 'HIGH'
WHEN salary >=2000 THEN 'MEDIUM'
ELSE 'LOW'
END AS salary_category
from employees ;

-- Multiple conditions – Salary grade A / B / C / D

select 
employee_id , first_name , salary ,
CASE 
WHEN salary >=5000 THEN 'A'
WHEN salary >=2000 THEN 'B'
ELSE 'C'
END AS grade
from employees ;

-- CASE in WHERE equivalent – Filter using CASE in SELECT

select 
employee_id , first_name , salary
from employees 
where 
case 
     when salary > 12000 then 1 
     else 0 
END = 1 ;    


select * 
from (
select 
employee_id , first_name , salary , 
case 
    when salary > 12000 then 'high'
    else 'low'
    end as category
    from employees 

)t

where category = 'low';

-- CASE with COUNT – Count employees per salary band


select 

CASE 
WHEN salary >=5000 THEN 'HIGH'
WHEN salary >=2000 THEN 'MEDIUM'
ELSE 'LOW'
END AS salary_band,
COUNT(*) AS total_employees
from employees
group by 
CASE 
WHEN salary >=5000 THEN 'HIGH'
WHEN salary >=2000 THEN 'MEDIUM'
ELSE 'LOW'
END;

 -- CASE in ORDER BY – Custom sort order by department priority
 
 select
 employee_id , first_name , salary , department_id
 from employees 
 order by 
 case 
       when department_id = 10 then 1 
       when department_id = 20 then 2
       when department_id = 30 then 3
       else 4 
end ;        

-- CASE with NULL handling – Show 'Not Provided' for NULL email

 select 
 employee_id , 
 first_name,
 email,
 case 
 when email is null then "not provide"
 else email 
 end as email_status
 from employees ; 
 
 -- CASE in UPDATE – Give raise based on department

update employees 
set salary = case 
WHEN department_id = 10 THEN salary * 1.10
    WHEN department_id = 20 THEN salary * 1.15
    WHEN department_id = 30 THEN salary * 1.08
    ELSE salary * 1.05
END;
 
 -- CASE with GROUP BY – Bucket employees and count per bucket

 select 
 case 
 when salary > 12000 then 'high'
 when salary >5000 then 'medium'
 else 'low'
 end as salary_bucket,
 count(*) as total_employees 
 from employees 
 group by 
  case 
 when salary > 12000 then 'high'
 when salary >5000 then 'medium'
 else 'low'
 end;
 
 --  Nested CASE – Classify employees by experience and salary

select 
employee_id , 
first_name , 
hire_date , 
salary ,

CASE 
     when hire_date <= '1990-01-01' then 
     case 
     when salary >=10000 then 'experienced - high'
     when salary >=15000 then 'experienced - medium'
     else 'experienced-low'
     end
     
      when hire_date <= '1995-01-01' then 
     case 
     when salary >=10000 then 'mid - high'
     when salary >=15000 then 'mid - medium'
     else 'mid-low'
     end
     
      when hire_date <= '2000-08-01' then 
     case 
     when salary >=10000 then 'fresher - high'
     when salary >=15000 then 'fresher - medium'
     else 'frehser-low'
     end
     
 end as employee_catogory 
 from employees; 
     
 
 
 -- CASE with Window Function – Flag employees above/below dept median salary

   SELECT 
    employee_id,
    first_name,
    department_id,
    salary,
    round(avg(salary) over (partition by department_id ),2) AS dept_avg,
    
    case 
    when salary > avg(salary) over (partition by department_id ) then 'above'
    when salary < avg(salary) over (partition by department_id ) then 'below'
    else 'equal'
    end as status
    from employees;
    
 -- Date & String Functions
 
--  DATE basics – Get current date, time, and datetime

select curdate();
select curtime();
select now();
 
 -- YEAR / MONTH / DAY – Extract parts from hire_date

select 
employee_id , 
hire_date,
year(hire_date) As year,
month(hire_date) As month,
day(hire_date) As day
from employees ;

-- DATEDIFF & TIMESTAMPDIFF – Employee tenure in days and years

select 
employee_id , 
hire_date,
DATEDIFF(curdate(), hire_date) as days_worked 
from employees ;

select 
employee_id , 
hire_date,
TIMESTAMPDIFF(year, hire_date,curdate()) as days_worked 
from employees ;

-- DATE_ADD / DATE_SUB – Add 90 days probation end date & subtract 1 year

select 
employee_id , 
hire_date,
date_add(hire_date , interval 90 day) as add_days
from employees ;

select 
employee_id , 
hire_date,
date_sub(hire_date , interval 90 day) as sub_days
from employees ;

-- DATE_FORMAT – Format hire_date in readable format
 SELECT 
    employee_id,
    hire_date,
    DATE_FORMAT(hire_date, '%d-%m-%Y') AS formatted_date
FROM employees;

SELECT 
    employee_id,
    CONCAT(UPPER(first_name), ' ', LOWER(last_name)) AS formatted_name,
    LENGTH(last_name) AS name_length
FROM employees;


SELECT 
    employee_id,
    TRIM(first_name) AS clean_name,
    REPLACE(email, '@@', '@') AS clean_email
FROM employees;

-- 
SELECT 
    first_name,
    LEFT(first_name, INSTR(first_name, ' ') - 1) AS first_part
FROM employees;


--  STR_TO_DATE & CONVERT – Parse string to date and format it

SELECT STR_TO_DATE('23-04-2026', '%d-%m-%Y') AS real_date;

-- Find employees with anniversary this month & tenure badge

select 

employee_id ,
first_name , 
hire_date ,

case 
 when month(hire_date) = month(curdate())
 then 'anniversary this month'
 else 'no'
 end as anniversary_status ,
 CASE 
        WHEN TIMESTAMPDIFF(YEAR, hire_date, CURDATE()) < 3 THEN 'JUNIOR'
        WHEN TIMESTAMPDIFF(YEAR, hire_date, CURDATE()) BETWEEN 3 AND 7 THEN 'MID'
        ELSE 'SENIOR'
    END as tenure_badge

FROM employees;

-- Basic VIEW – Create a simple view for all employees

CREATE VIEW emp_view as 
select 
* from employees ;

select * from emp_view;
 
-- Filtered VIEW – Only active Engineering employees

create view active_view as 
select * 
from employees 
where department_id = "engineering"
AND status = 'active';

select * from active_view;

-- VIEW with calculated column – Show salary after 10% bonus

create view bonus_salary as
select 
employee_id ,
first_name,
salary ,
round(salary * 0.10,2) as salary_after_bonus 
from employees ;

select * from bonus_salary;

 -- VIEW with aggregate – Department-wise summary

create view dept_summary as
select 
department_id ,
count(*) as total_employees,
round(avg(salary),2) as avg_salary,
max(salary) as max_salary,
min(salary) as min_salary
from employees 
group by department_id ;

select * from dept_summary;


-- VIEW with JOIN – Employee with department manager info

create view emp_dep as 
select 
e.employee_id , 
e.first_name ,
d.department_id ,
m.manager_id ,
d.department_name,
m.first_name as manager_name
from employees e 
join departments d 
on e.department_id = d.department_id
join employees m 
ON e.manager_id = m.employee_id;

select * from emp_dep ;
 
-- Modify VIEW – Use CREATE OR REPLACE to update an existing view

CREATE VIEW tem_view AS
SELECT 
    employee_id,
    first_name,
    salary
FROM employees;

CREATE OR REPLACE VIEW tem_view AS
SELECT 
    e.employee_id,
    e.first_name,
    e.salary,
    e.department_id,
    d.department_name
FROM employees e
JOIN departments d
    ON e.department_id = d.department_id
WHERE e.salary > 10000;

select * from tem_view;

 -- VIEW for security – Expose only non-sensitive columns to a role

CREATE VIEW emp_public AS
SELECT 
    employee_id,
    first_name,
    department_id
FROM employees;

grant select on emp_public to '185';


-- VIEW with CASE WHEN – Salary grade view

create view salary_grade as
select 
employee_id , 
first_name , 
salary ,

case 
when salary > 12000 then 'A'
when salary > 5000 then 'B'
else 'C' 
end as salary_grade

from employees ;

select * from salary_grade;

-- Check & drop a VIEW – Inspect view definition and delete it

drop view salary_grade;

-- Top earner per department using CTE + Window Function

create view top_earners as

with ranked_emp as (
select 
employee_id,
        first_name,
        department_id,
        salary,
        row_number() over (partition by department_id order by salary desc ) as rn 
        from employees )
        
select 
  * from ranked_emp 
  where rn = 1 ;
  
  select * from top_earners ;




   
 




  
  
  







 