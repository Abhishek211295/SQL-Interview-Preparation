--Question: Find customers who placed orders on at least two consecutive days.

with cte as (
Select Customer_id, Order_Id , order_date,
lead(order_date) over (partition by customer_id order by order_date) as next_date
from orders
), cte2 as
(
select * , datediff(day, order_date, next_date) as day_difference
from cte
)
select distinct customer_id , day_difference from cte2
where day_difference =1