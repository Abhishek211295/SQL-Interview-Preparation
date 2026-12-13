--Find customers who placed orders in at least three consecutive months.

with cte as 
(
select customer_id, datefromparts(year(order_date), month(order_date), 1) as current_year_date
from orders
group by customer_id, datefromparts(year(order_date), month(order_date), 1)
), 
cte1 as 
(
select * , lag(current_year_date,2) over(partition by customer_id order by current_year_date) as prev_date
from cte
)
select distinct customer_id
from cte1
where datediff(month , prev_date, current_year_date) =2
