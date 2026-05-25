create database myprac;
use myprac;

CREATE TABLE employees (
  id INT,
  name VARCHAR(20),
  department VARCHAR(20),
  salary INT
);

INSERT INTO employees VALUES
(1, 'A', 'IT', 5000),
(2, 'B', 'IT', 6000),
(3, 'C', 'HR', 4000),
(4, 'D', 'HR', 4500),
(5, 'E', 'IT', 7000);

-- practice window 
-- row number (basic ranking)

select name , department,salary,
ROW_NUMBER() OVER (PARTITION BY department  ORDER BY salary DESC) AS rn
from employees ; 

select name , salary ,
RANK() over (ORDER BY  salary asc) as rn 
from employees;

SELECT name, salary,
       DENSE_RANK() OVER (ORDER BY salary DESC) AS drnk
FROM employees;


select name , department,salary,
sum(salary) OVER (PARTITION BY department ) AS rn
from employees ; 

