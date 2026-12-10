--Question -> Write a SQL query to find the top 2 highest-revenue products in each region using DENSE_RANK().

with cte as (
Select Product_id,region ,sum(sales) as total_sales, 
Dense_Rank() over(Partition by region order by sum(sales) desc) as drnk
from Orders
group by Product_id, region
)
Select * from CTE 
where drnk<=2;
