--Find customers who placed orders in at least two consecutive months.
with cte as 
(
	select customer_id, datefromparts(year(order_date), month(order_date), 1) as year_date
	from orders
	group by customer_id, datefromparts(year(order_date), month(order_date), 1)
), 
cte1 as (
select*, 
lag(year_date) over(partition by customer_id order by year_date) as prev
from cte
)
select *
from cte1
where datediff(month , prev , year_date) = 1 
