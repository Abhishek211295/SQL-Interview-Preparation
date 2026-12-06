--write a query to find top 3 and bottom 3 products by sales in each region.

--select * from Orders

with cte as (select Product_id, region, sum(sales) as total_sales, 
dense_rank() over(partition by region order by sum(sales) desc) as Top_Rank ,--- top 3 sales
dense_rank() over(partition by region order by sum(sales) asc) as Bottom_Rank --- bottom 3 sales
from Orders
Group by Product_id, region)
select * from cte 
where Top_Rank<=3 OR Bottom_Rank <=-3