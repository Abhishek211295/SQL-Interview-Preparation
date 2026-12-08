--Find the next order date and next order amount for each customer.

with cte as (Select
Order_id, Customer_id, SUM(Sales) as total_sales, Order_date
from orders
group by Order_id, Customer_id, Order_date
)
select *, 
LEAD(total_sales) over(partition by customer_id order by order_date) as next_order_amount, 
LEAD(order_date) over(partition by customer_id order by order_date) as next_order_date
from cte