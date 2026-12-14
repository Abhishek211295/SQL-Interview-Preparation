--4. Find the 3rd highest salary from an Employee table.


with cte as 
(
Select *, 
Dense_Rank() over(order by salary desc) as drnk
from employee
) 
select distinct salary, emp_name from cte
where drnk =3