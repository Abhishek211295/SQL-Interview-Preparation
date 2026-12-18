--Q2. SQL: Write a SQL query to find the top 3 highest-revenue products in each category using ROW_NUMBER() or DENSE_RANK().
--use ABhishekDB 


--Select top 1 * from orders

with cte as (
Select category, product_id, sum(sales) as total_revenue, 
Dense_rank() over(Partition by category order by sum(sales) desc) as drnk
from Orders
group by category, product_id
)
Select * from cte 
where drnk<=3

Select * from (Select category, Sales, 
DENSE_RANK() over (Partition by category order by sales desc) as drnk
from orders) a 
where drnk<=3;