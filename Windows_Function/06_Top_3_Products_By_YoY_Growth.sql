--5- write a query to print top 3 products in each category by year over year sales growth in year 2020.

with cte as (
select category,Product_ID, FORMAT(order_date, 'yyyy') as 'Year' , sum(sales) as Total_sales
from Orders 
where order_date>='2019' and order_date<'2021'
group by category, FORMAT(order_date, 'yyyy'),Product_ID
), 
cte2 as 
(
select *, 
lag(total_sales) over(partition by category, product_id order by Year) AS prev_sales
from cte
),
cte3 as(
select  *, (Total_sales-prev_sales)/prev_sales as YOY_Growth
from cte2
where Year = '2020'
--order by YOY_Growth desc
),
cte4 as (
select *, ROW_NUMBER() over(partition by category order by YOY_Growth desc) as rn
from cte3
)
select * from cte4
where rn<=3
