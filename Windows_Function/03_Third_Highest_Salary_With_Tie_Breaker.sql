/*Write a query to print 3rd highest salaried employee details for each department (give preferece to younger employee in case of a tie). 
In case a department has less than 3 employees then print the details of highest salaried employee in that department.*/

-- SubQuery
select * from (
Select *, row_number() over(partition by dept_id order by salary desc, emp_age asc) as rn, 
count(emp_id) over (partition by dept_id) as emp_count
from employee) a 
where (rn=3 and emp_count>=3) or (rn=1 and emp_count<3)

--ÇTE's
with cte as (
select * , row_number() over(partition by dept_id order by salary desc, emp_age asc) as rn, 
count(emp_id) over (partition by dept_id) as emp_count
from employee
)
select * from cte 
where (emp_count< 3 and rn=1) OR (emp_count>=3 and rn=3)


