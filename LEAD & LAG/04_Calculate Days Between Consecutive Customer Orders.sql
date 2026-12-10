--Write a SQL query to calculate the number of days between the current and previous order for each customer.

With cte as (
select order_id, customer_id, order_date, 
lag(order_date) over(partition by customer_id order by order_date asc) as Previous_Order_date
from orders
)
select*, DATEDIFF(day, Previous_Order_date, order_date) as Day_Difference
from cte