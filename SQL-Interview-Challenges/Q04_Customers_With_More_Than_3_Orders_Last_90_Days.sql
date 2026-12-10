--Question -> Write a query to identify customers who have placed more than 3 orders in the last 90 days.

Select Customer_id, count(Order_id) as cnt
from Orders
Where order_date>=DATEADD(day, -90, GETDATE())
Group by Customer_id
Having count(Order_id)>3