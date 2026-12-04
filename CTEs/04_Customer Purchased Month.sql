/*
Question:
    Find customers who purchased in January but didn't make any purchases in February

Table:
    Orders

Concepts Used:
    CTE, Distinct, NOT IN, Month()
*/

-- Solution:


With Jan_Orders as (
Select distinct(customer_id), customer_name, order_date
from orders
where month(order_date) = 1
), 
Feb_Orders as (
Select Customer_id, Customer_Name
from Orders
where month(order_date) = 2
)
Select distinct(customer_id), customer_name, order_date
From Jan_Orders
Where customer_id not in (select customer_id from Feb_Orders)