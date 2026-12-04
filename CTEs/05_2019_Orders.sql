
with CTE1 as (
Select product_id, product_name, order_date 
From Orders 
where YEAR(order_date) = 2019
), 
CTE2 as (
Select product_id, product_name, order_date 
From Orders 
where YEAR(order_date) = 2020
)
select product_id, product_name, order_date
from CTE1
where product_id not in (select product_id from CTE2)







Select * from Orders