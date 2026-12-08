--Find the previous order date and previous order amount for each customer

--select * from orders

with cte as (Select
Order_id, Customer_id, SUM(Sales) as total_sales, Order_date
from orders
group by Order_id, Customer_id, Order_date
)
select *, 
LAG(total_sales) over(partition by customer_id order by order_date) as Previous_order_amount, 
LAG(order_date) over(partition by customer_id order by order_date) as Previous_order_date
from cte

