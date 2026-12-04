/*
Question:
    Find the highest salaried employee in each department.
    Display employee name, salary and department ID.

Table:
    Employee

Columns Used:
    emp_name, salary, dept_id

Concepts Used:
    CTE, MAX(), INNER JOIN, GROUP BY     
*/

with cte as (
Select Dept_id, max(Salary) as highest_salary
From Employee 
Group by Dept_Id
)
select e.dept_id, E.emp_name, e.salary, c.highest_Salary
from employee e 
inner join cte c 
on e.dept_id = c.dept_id
where e.salary = c.highest_salary
--group by e.dept_id, E.emp_name, e.salary, c.highest_Salary