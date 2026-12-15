-- Calculate total revenue per product 

Select Product_id, sum(quantity * price) as total_revenue
from orders
group by Product_id