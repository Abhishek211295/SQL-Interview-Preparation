--Find the previous order date and previous order amount for each customer

--select * from orders

select 
order_id, 
customer_id, 
order_date, 
sales, 
lag(sales) over(partition by customer_id order by order_date) as Previous_order_amount, 
lag(order_date) over(partition by customer_id order by order_date) as previous_order_date
from orders

