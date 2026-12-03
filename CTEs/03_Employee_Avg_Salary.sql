/*
Question: Find employees earning more than their department's average salary

Table:
    Employee

Concepts Used:
    CTE, INNER JOIN, MAX(), GROUP BY
*/

-- Solution:

Select * from Employee

with CTE as (
select dept_id, avg(salary) as Avg_Salary
from employee
group by dept_id
)
Select e.emp_id, e.emp_name, e.salary, c.avg_salary
from employee e 
inner join CTE c 
on e.dept_id = c.dept_id 
where e.salary > c.avg_salary