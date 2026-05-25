use hr_db;

-- find max salary from each department 

select department_id , max(salary)
from employees 
group by department_id;

-- current date

SELECT now();
SELECT STR_TO_DATE('01/08/13', '%m/%d/%y') AS Result;

-- Step 1: WHAT data do you need?
-- Step 2: FROM which table?
-- Step 3: ANY conditions? (WHERE)
-- Step 4: ANY grouping needed? (GROUP BY)
-- Step 5: ANY sorting needed? (ORDER BY)


-- Fetch EVEN Numbered Records
SELECT * FROM employees 
WHERE rowid IN (
    SELECT DECODE(MOD(rownum,2), 0, rowid, null) 
    FROM employees
);

-- ──────────────────┬─────────────────────────────────────────┐
-- │ Concept          │ When to Use                             │
-- ├──────────────────┼─────────────────────────────────────────┤
-- │ ROW_NUMBER       │ Unique row numbers, pagination          │
-- │ RANK             │ Olympics-style ranking (with gaps)      │
-- │ DENSE_RANK       │ Continuous ranking (no gaps)            │
-- ├──────────────────┼─────────────────────────────────────────┤
-- │ PARTITION BY     │ Separate calculations per group         │
-- ├──────────────────┼─────────────────────────────────────────┤
-- │ SUM/COUNT OVER   │ Running totals, moving averages         │
-- ├──────────────────┼─────────────────────────────────────────┤
-- │ SELF JOIN        │ Compare rows in same table              │
-- ├──────────────────┼─────────────────────────────────────────┤
-- │ CROSS JOIN       │ All possible combinations               │
-- ├──────────────────┼─────────────────────────────────────────┤
-- │ HAVING           │ Filter groups after GROUP BY            │
-- ├──────────────────┼─────────────────────────────────────────┤
-- │ CASE WHEN        │ IF-ELSE logic, conditional values       │
-- ├──────────────────┼─────────────────────────────────────────┤
-- │ DATE_SUB/DIFF    │ Date calculations, find differences     │
-- ├──────────────────┼─────────────────────────────────────────┤
-- │ SUBQUERY         │ Query result needed in another query    │
-- ├──────────────────┼─────────────────────────────────────────┤
-- │ CTE              │ Complex queries, better readability     │
-- └──────────────────┴─────────────────────────────────────────┘

