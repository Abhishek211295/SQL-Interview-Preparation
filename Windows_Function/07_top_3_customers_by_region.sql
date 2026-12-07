-- Write a SQL query to find the top 3 customers by total purchase amount in each region using window functions.

with cte as (
Select region, customer_id, sum(sales) as total_sales,
ROW_NUMBER() over(partition by region order by sum(sales) desc) as rn
from orders
group by region, customer_id
)
select * from cte
where rn <=3