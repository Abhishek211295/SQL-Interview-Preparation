--Calculate the difference between the current and previous order amount for each customer.

with cte as 
(
select order_id, customer_id, order_date, sum(sales) as current_sales
from orders
group by order_id, customer_id,order_date
), 
cte1 as (
select *, 
lag(current_sales) over(partition by customer_id order by order_date) as previous_order_amount
from cte)
select *, Current_Sales - Previous_Order_Amount AS Difference
from cte1				