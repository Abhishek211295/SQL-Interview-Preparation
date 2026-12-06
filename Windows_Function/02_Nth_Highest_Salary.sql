--Write a query to print 3rd highest salaried employee details for each department.(assuming distinct salary)

With Highest_Salary as 
(
select dept_id, emp_name, salary, 
dense_rank() over(partition by dept_id order by salary desc) as drnk 
from employee
) 
select *
from Highest_Salary
where drnk = 3