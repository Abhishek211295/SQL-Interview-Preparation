--Q6. SQL: Write a query to identify customers who purchased in one month but did not make any purchases in the following month.

with cte as (
select distinct customer_id, datefromparts(year(order_date), month(order_date), 1) as Prev_Month_Sales
from orders
), 
cte2 as (
select *, lead(Prev_Month_Sales) over(partition by customer_id order by Prev_Month_Sales) as current_sales
from cte
)
select* from cte2
where datediff(month, Prev_Month_Sales, current_sales)=1