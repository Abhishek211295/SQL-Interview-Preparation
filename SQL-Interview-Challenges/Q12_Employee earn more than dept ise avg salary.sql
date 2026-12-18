--Q6. SQL: Write a query to identify employees who earn more than their department's average salary and display the salary difference.


With CTE as 
(
Select Dept_id, avg(salary) as average_salary 
from employee
group by dept_id 
)
select e.*, c.average_salary, (e.salary - c.average_salary) as diff
from employee e 
join cte c 
on e.dept_id = c.dept_id
where e.salary > c.average_salary